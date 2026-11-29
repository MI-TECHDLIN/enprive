import '../../l10n/app_localizations.dart';
import '../../l10n/enprive_languages.dart';
import '../../widgets/enprive_provenance_chip.dart';
import '../permissions/permission_comparator.dart';
import '../voice/deni_voice_summary.dart';
import 'review_models.dart';

/// Extracts developer privacy/support contact emails strictly on-device from
/// the local policy snapshot text.
///
/// Privacy Guardrail: `PiiRedactor` masks emails to `[EMAIL]` before any cloud
/// preview or request, so contact email detection runs locally on
/// `receipt.snapshotText` and is never sent to any AI prompt or cloud service.
class DeveloperContactExtractor {
  static final RegExp _emailPattern = RegExp(
    r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}\b',
  );

  static const Set<String> _rfc2606ExactDomains = {
    'example.com',
    'example.org',
    'example.net',
    'example.edu',
  };

  static const List<String> _rfc2606Suffixes = [
    '.example.com',
    '.example.org',
    '.example.net',
    '.example.edu',
    '.example',
    '.invalid',
    '.test',
    '.localhost',
  ];

  static const List<String> _preferredLocalPrefixes = [
    'privacy',
    'dpo',
    'dataprotection',
    'data-protection',
    'data.protection',
    'gdpr',
    'coppa',
    'children',
    'kids',
    'safety',
    'legal',
    'support',
    'contact',
    'help',
    'info',
    'hello',
  ];

  /// Returns `true` if [domain] belongs to an RFC 2606 reserved example/test
  /// domain that should not be prefilled as a real developer contact.
  static bool isExampleOrReservedDomain(String domain) {
    final normalized = domain.trim().toLowerCase();
    if (normalized.isEmpty) return true;
    if (_rfc2606ExactDomains.contains(normalized)) return true;
    for (final suffix in _rfc2606Suffixes) {
      if (normalized.endsWith(suffix)) return true;
    }
    return false;
  }

  /// Extracts all non-example candidate emails from [policyText], ranked with
  /// privacy/DPO/support addresses first while preserving order on ties.
  static List<String> extractCandidateEmails(String policyText) {
    if (policyText.trim().isEmpty) return const [];

    final seenLower = <String>{};
    final indexed = <({String email, int rank, int order})>[];
    var order = 0;

    for (final match in _emailPattern.allMatches(policyText)) {
      final candidate = match.group(0)?.trim() ?? '';
      if (candidate.isEmpty) continue;
      final atIndex = candidate.indexOf('@');
      if (atIndex <= 0 || atIndex >= candidate.length - 1) continue;

      final localPart = candidate.substring(0, atIndex).toLowerCase();
      final domainPart = candidate.substring(atIndex + 1).toLowerCase();
      if (isExampleOrReservedDomain(domainPart)) continue;

      final canonical = candidate.toLowerCase();
      if (!seenLower.add(canonical)) continue;

      indexed.add((
        email: candidate,
        rank: _rankLocalPart(localPart),
        order: order++,
      ));
    }

    indexed.sort((a, b) {
      final rankCmp = a.rank.compareTo(b.rank);
      return rankCmp != 0 ? rankCmp : a.order.compareTo(b.order);
    });
    return indexed.map((e) => e.email).toList(growable: false);
  }

  /// Returns the highest-priority developer contact email found locally in
  /// [policyText], or `null` when none is present.
  static String? extractBestEmail(String policyText) {
    final candidates = extractCandidateEmails(policyText);
    return candidates.isEmpty ? null : candidates.first;
  }

  static int _rankLocalPart(String localPart) {
    for (var i = 0; i < _preferredLocalPrefixes.length; i++) {
      final prefix = _preferredLocalPrefixes[i];
      if (localPart == prefix || localPart.startsWith('$prefix.') || localPart.startsWith('$prefix-') || localPart.startsWith('${prefix}_')) {
        return i;
      }
    }
    for (var i = 0; i < _preferredLocalPrefixes.length; i++) {
      if (localPart.contains(_preferredLocalPrefixes[i])) {
        return _preferredLocalPrefixes.length + i;
      }
    }
    return _preferredLocalPrefixes.length * 2;
  }
}

/// One quote-locked question entry inside a [DeveloperInquiryDraft].
///
/// [verbatimQuote] is always taken verbatim from a verified
/// [EvidenceStatus.sourceMatched] [VerifiedFinding] and is never replaced or
/// paraphrased by generative AI output.
class DeveloperInquiryQuestion {
  final String findingId;
  final FindingCategory category;
  final String categoryLabel;
  final String verbatimQuote;
  final String question;

  const DeveloperInquiryQuestion({
    required this.findingId,
    required this.category,
    required this.categoryLabel,
    required this.verbatimQuote,
    required this.question,
  });
}

/// Ephemeral (non-persisted) developer inquiry draft for the "Ask the app
/// maker" sheet. Never mutates the receipt or saves anything automatically.
class DeveloperInquiryDraft {
  final String subject;
  final String? detectedEmail;
  final String body;
  final List<DeveloperInquiryQuestion> questions;
  final List<String> undisclosedPhonePermissions;
  final InferenceSource inferenceSource;
  final String languageCode;
  final bool canPolishWithCloud;
  final String? redactedCloudPayload;
  final String? consentReason;
  final String? fallbackNote;

  const DeveloperInquiryDraft({
    required this.subject,
    this.detectedEmail,
    required this.body,
    required this.questions,
    this.undisclosedPhonePermissions = const [],
    required this.inferenceSource,
    this.languageCode = 'en',
    this.canPolishWithCloud = false,
    this.redactedCloudPayload,
    this.consentReason,
    this.fallbackNote,
  });

  int get verifiedQuoteCount => questions.length;
  bool get hasDetectedEmail =>
      detectedEmail != null && detectedEmail!.trim().isNotEmpty;
  bool get hasPhonePermissionNote => undisclosedPhonePermissions.isNotEmpty;
}

/// Pure, deterministic builder and safety validator for [DeveloperInquiryDraft].
///
/// Enforces Enprive's evidence and hybrid-AI contracts:
/// 1. Only [EvidenceStatus.sourceMatched] findings are ever cited as policy
///    quotes (`"..."`); unverified or device-observed findings are never quoted
///    as policy text.
/// 2. Undisclosed Android permissions (when an installed app is linked) are
///    appended locally in a clearly separated phone-permission note and are
///    strictly excluded from every AI prompt and cloud payload.
/// 3. Developer contact email extraction runs locally on `receipt.snapshotText`
///    and is never sent to cloud AI.
/// 4. Model output (`draft_developer_questions`) may only supply the question
///    sentence for a verified `finding_id`; Dart stitches the final letter and
///    inserts `finding.exactExcerpt` verbatim so quotes cannot be hallucinated.
class DeveloperLetterBuilder {
  static const int maxQuestions = 4;

  /// Selects up to [maxQuestions] verified [EvidenceStatus.sourceMatched]
  /// findings sorted by severity (`high` -> `medium` -> `low`), or solely
  /// [focusFinding] when provided and source-matched.
  static List<VerifiedFinding> selectSourceMatchedFindings(
    PolicyReviewReceipt receipt, {
    VerifiedFinding? focusFinding,
  }) {
    if (focusFinding != null) {
      if (focusFinding.isSourceMatched &&
          focusFinding.exactExcerpt.trim().isNotEmpty) {
        return [focusFinding];
      }
      return const [];
    }

    final matched = receipt.findings
        .where((f) => f.isSourceMatched && f.exactExcerpt.trim().isNotEmpty)
        .toList(growable: false);
    if (matched.isEmpty) return const [];

    int rank(FindingSeverity severity) => switch (severity) {
      FindingSeverity.high => 0,
      FindingSeverity.medium => 1,
      FindingSeverity.low => 2,
    };

    final sorted = List<VerifiedFinding>.from(matched)
      ..sort((a, b) => rank(a.severity).compareTo(rank(b.severity)));
    return sorted.take(maxQuestions).toList(growable: false);
  }

  /// Extracts friendly names of locally observed Android permissions that were
  /// not explained in the reviewed policy text. Strictly local; never enters AI
  /// prompts.
  static List<String> undisclosedPhonePermissions(PolicyReviewReceipt receipt) {
    final report = receipt.permissionReport;
    if (report == null) return const [];
    final seen = <String>{};
    final result = <String>[];
    for (final item in report.items) {
      if (item.alignmentState != PermissionAlignmentState.undisclosedInPolicy) {
        continue;
      }
      final name = item.friendlyName.trim();
      if (name.isNotEmpty && seen.add(name.toLowerCase())) {
        result.add(name);
      }
    }
    return List<String>.unmodifiable(result);
  }

  /// Builds the policy-only prompt payload for `draft_developer_questions`.
  ///
  /// Privacy Guardrail: Contains ONLY selected `sourceMatched` findings. Never
  /// includes developer contact emails, installed app lists, `packageName`,
  /// `AppPermissionSnapshot`, or `deviceObserved` / undisclosed permissions.
  static String buildPromptPayload(
    PolicyReviewReceipt receipt, {
    VerifiedFinding? focusFinding,
  }) {
    final matched = selectSourceMatchedFindings(
      receipt,
      focusFinding: focusFinding,
    );
    if (matched.isEmpty) return '';

    final pkg = receipt.permissionReport?.snapshot.packageName.trim();
    String stripPackage(String input) {
      if (pkg == null || pkg.isEmpty) return input;
      return input.replaceAll(pkg, '[APP_ID]');
    }

    final buffer = StringBuffer();
    buffer.writeln(
      'App or policy name: ${stripPackage(_cleanAppName(receipt))}',
    );
    buffer.writeln('Verified policy findings (${matched.length}):');
    for (final finding in matched) {
      final unknown = finding.unknowns.isNotEmpty
          ? finding.unknowns.first.trim()
          : 'The policy text does not specify full details or opt-out controls.';
      buffer.writeln('---');
      buffer.writeln('finding_id: ${finding.id}');
      buffer.writeln('category: ${finding.category.name}');
      buffer.writeln('severity: ${finding.severity.name}');
      buffer.writeln('title: ${stripPackage(finding.title.trim())}');
      buffer.writeln(
        'verbatim_quote: "${stripPackage(finding.exactExcerpt.trim())}"',
      );
      buffer.writeln('unknown: ${stripPackage(unknown)}');
    }
    return buffer.toString().trim();
  }

  /// Builds a complete, polite, offline-ready letter strictly on-device from
  /// the verified `sourceMatched` findings (plus any local undisclosed phone
  /// permission note when an installed app is linked).
  static DeveloperInquiryDraft buildDeterministic({
    required PolicyReviewReceipt receipt,
    VerifiedFinding? focusFinding,
    String languageCode = 'en',
    bool canPolishWithCloud = false,
    String? redactedCloudPayload,
    String? consentReason,
    String? fallbackNote,
  }) {
    final l10n = _l10nFor(languageCode);
    final selected = selectSourceMatchedFindings(
      receipt,
      focusFinding: focusFinding,
    );
    final questions = selected
        .map(
          (finding) => DeveloperInquiryQuestion(
            findingId: finding.id,
            category: finding.category,
            categoryLabel: _categoryLabel(finding.category, l10n),
            verbatimQuote: finding.exactExcerpt.trim(),
            question: _deterministicQuestionFor(finding, l10n),
          ),
        )
        .toList(growable: false);

    final undisclosedPerms = focusFinding == null
        ? undisclosedPhonePermissions(receipt)
        : const <String>[];

    return _assembleDraft(
      receipt: receipt,
      questions: questions,
      undisclosedPhonePermissions: undisclosedPerms,
      inferenceSource: InferenceSource.offlineDeterministic,
      languageCode: languageCode,
      l10n: l10n,
      canPolishWithCloud: canPolishWithCloud,
      redactedCloudPayload: redactedCloudPayload,
      consentReason: consentReason,
      fallbackNote: fallbackNote,
    );
  }

  /// Validates structured JSON returned by on-device Gemini Nano or consented
  /// cloud Gemini (`task == "draft_developer_questions"`), keeping every policy
  /// quote verbatim from the verified [VerifiedFinding] and appending local
  /// phone permission questions strictly on-device.
  static DeveloperInquiryDraft validateAndMergeModelOutput({
    required Map<String, dynamic> structuredOutput,
    required PolicyReviewReceipt receipt,
    VerifiedFinding? focusFinding,
    required InferenceSource inferenceSource,
    String languageCode = 'en',
  }) {
    final l10n = _l10nFor(languageCode);
    final selected = selectSourceMatchedFindings(
      receipt,
      focusFinding: focusFinding,
    );
    if (selected.isEmpty) {
      return buildDeterministic(
        receipt: receipt,
        focusFinding: focusFinding,
        languageCode: languageCode,
      );
    }

    final byId = <String, VerifiedFinding>{
      for (final f in selected) f.id: f,
    };
    final acceptedById = <String, String>{};
    final rawList = structuredOutput['questions'];

    if (rawList is List) {
      for (final entry in rawList) {
        if (entry is! Map) continue;
        final map = entry.cast<String, dynamic>();
        final findingId =
            (map['finding_id'] as String? ?? map['findingId'] as String? ?? '')
                .trim();
        final rawQuestion =
            (map['question'] as String? ?? '')
                .replaceAll('\u2014', ', ')
                .replaceAll(RegExp(r'\s+'), ' ')
                .trim();
        if (findingId.isEmpty ||
            rawQuestion.isEmpty ||
            acceptedById.containsKey(findingId)) {
          continue;
        }
        if (!byId.containsKey(findingId)) {
          // Reject invented IDs, unverified findings, or deviceObserved items.
          continue;
        }
        if (DeniVoiceSummaryBuilder.containsProhibitedCertificationClaim(
          rawQuestion,
        )) {
          continue;
        }
        acceptedById[findingId] = rawQuestion;
      }
    }

    if (acceptedById.isEmpty) {
      return buildDeterministic(
        receipt: receipt,
        focusFinding: focusFinding,
        languageCode: languageCode,
        fallbackNote: l10n.askMakerCloudFallbackSnack,
      );
    }

    // Preserve deterministic severity ordering and immutable verbatim quotes.
    final mergedQuestions = selected
        .map(
          (finding) => DeveloperInquiryQuestion(
            findingId: finding.id,
            category: finding.category,
            categoryLabel: _categoryLabel(finding.category, l10n),
            verbatimQuote: finding.exactExcerpt.trim(),
            question:
                acceptedById[finding.id] ??
                _deterministicQuestionFor(finding, l10n),
          ),
        )
        .toList(growable: false);

    final undisclosedPerms = focusFinding == null
        ? undisclosedPhonePermissions(receipt)
        : const <String>[];

    return _assembleDraft(
      receipt: receipt,
      questions: mergedQuestions,
      undisclosedPhonePermissions: undisclosedPerms,
      inferenceSource: inferenceSource,
      languageCode: languageCode,
      l10n: l10n,
    );
  }

  static DeveloperInquiryDraft _assembleDraft({
    required PolicyReviewReceipt receipt,
    required List<DeveloperInquiryQuestion> questions,
    required List<String> undisclosedPhonePermissions,
    required InferenceSource inferenceSource,
    required String languageCode,
    required AppLocalizations l10n,
    bool canPolishWithCloud = false,
    String? redactedCloudPayload,
    String? consentReason,
    String? fallbackNote,
  }) {
    final appName = _cleanAppName(receipt);
    final subject = l10n.askMakerDefaultSubject(appName);
    final detectedEmail = DeveloperContactExtractor.extractBestEmail(
      receipt.snapshotText,
    );

    final buffer = StringBuffer();
    buffer.writeln(l10n.askMakerTemplateGreeting(appName));
    buffer.writeln();
    buffer.writeln(l10n.askMakerTemplateIntro);

    for (var i = 0; i < questions.length; i++) {
      final item = questions[i];
      buffer.writeln();
      buffer.writeln('${i + 1}. ${item.categoryLabel}');
      buffer.writeln(
        '${l10n.askMakerTemplateQuotePrefix} "${item.verbatimQuote}"',
      );
      buffer.writeln('${l10n.askMakerTemplateQuestionPrefix} ${item.question}');
    }

    if (undisclosedPhonePermissions.isNotEmpty) {
      buffer.writeln();
      buffer.writeln(l10n.askMakerPhonePermSectionTitle);
      buffer.writeln(
        l10n.askMakerPhonePermQuestion(undisclosedPhonePermissions.join(', ')),
      );
    }

    buffer.writeln();
    buffer.write(l10n.askMakerTemplateClosing);

    return DeveloperInquiryDraft(
      subject: subject,
      detectedEmail: detectedEmail,
      body: buffer.toString(),
      questions: List<DeveloperInquiryQuestion>.unmodifiable(questions),
      undisclosedPhonePermissions: undisclosedPhonePermissions,
      inferenceSource: inferenceSource,
      languageCode: languageCode,
      canPolishWithCloud: canPolishWithCloud,
      redactedCloudPayload: redactedCloudPayload,
      consentReason: consentReason,
      fallbackNote: fallbackNote,
    );
  }

  static AppLocalizations _l10nFor(String languageCode) {
    final option = enpriveLanguageByCode(languageCode);
    return lookupAppLocalizations(option.locale);
  }

  static String _cleanAppName(PolicyReviewReceipt receipt) {
    final linkedAppName = receipt.permissionReport?.snapshot.appName.trim();
    if (linkedAppName != null && linkedAppName.isNotEmpty) {
      return linkedAppName;
    }
    final title = receipt.subjectTitle.trim();
    if (title.isNotEmpty) return title;
    return 'this app';
  }

  static String _categoryLabel(
    FindingCategory category,
    AppLocalizations l10n,
  ) {
    return switch (category) {
      FindingCategory.dataCollection => l10n.categoryDataCollection,
      FindingCategory.sharing => l10n.categorySharing,
      FindingCategory.tracking => l10n.categoryTracking,
      FindingCategory.retention => l10n.categoryRetention,
      FindingCategory.parentalConsent => l10n.categoryParentalControls,
    };
  }

  static String _deterministicQuestionFor(
    VerifiedFinding finding,
    AppLocalizations l10n,
  ) {
    final titleLower = finding.title.toLowerCase();
    final quoteLower = finding.exactExcerpt.toLowerCase();
    if (finding.category == FindingCategory.sharing ||
        titleLower.contains('advertising') ||
        titleLower.contains('sell') ||
        titleLower.contains('broker') ||
        quoteLower.contains('third-party')) {
      return l10n.askMakerQuestionSharing;
    }
    if (finding.category == FindingCategory.tracking ||
        titleLower.contains('location') ||
        titleLower.contains('gps')) {
      return l10n.askMakerQuestionTracking;
    }
    if (finding.category == FindingCategory.retention ||
        titleLower.contains('retain') ||
        quoteLower.contains('train') ||
        quoteLower.contains('indefinitely')) {
      return l10n.askMakerQuestionRetention;
    }
    if (finding.category == FindingCategory.parentalConsent) {
      return l10n.askMakerQuestionParentalConsent;
    }
    return l10n.askMakerQuestionDataCollection;
  }
}
