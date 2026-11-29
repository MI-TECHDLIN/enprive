import '../../l10n/app_localizations.dart';
import '../../l10n/enprive_languages.dart';
import '../../services/platform/hybrid_ai_bridge.dart';
import '../../widgets/enprive_provenance_chip.dart';
import '../companion/companion_policy_resolver.dart';
import '../evidence/evidence_validator.dart';
import '../permissions/permission_comparator.dart';
import '../privacy/pii_redactor.dart';
import '../voice/deni_voice_summary.dart';
import 'app_policy_association.dart';
import 'developer_letter_builder.dart';
import 'deterministic_clause_scanner.dart';
import 'policy_sufficiency.dart';
import 'review_models.dart';

class ReviewExecutionResult {
  final PolicyReviewReceipt? receipt;
  final bool needsCloudConsentOrManual;
  final String? errorReason;
  final String? redactedPreview;

  const ReviewExecutionResult._({
    this.receipt,
    required this.needsCloudConsentOrManual,
    this.errorReason,
    this.redactedPreview,
  });

  factory ReviewExecutionResult.completed(PolicyReviewReceipt receipt) {
    return ReviewExecutionResult._(
      receipt: receipt,
      needsCloudConsentOrManual: false,
    );
  }

  factory ReviewExecutionResult.requiresConsentChoice({
    String? reason,
    String? redactedPreview,
  }) {
    return ReviewExecutionResult._(
      needsCloudConsentOrManual: true,
      errorReason: reason,
      redactedPreview: redactedPreview,
    );
  }
}

/// Coordinates privacy policy analysis across HybridAiBridge (Gemini Nano 4
/// on-device & consented Gemini 3.8 Flash cloud) and EvidenceValidator.
class ReviewCoordinator {
  static const String calibratedDefaultDisclaimer =
      'No concern identified in the reviewed evidence. This is not a safety certification.';

  final HybridAiBridge _bridge;
  HybridAiBridge get bridge => _bridge;
  Stream<AnalysisStreamEvent> get analysisEvents => _bridge.analysisEvents;

  ReviewCoordinator({HybridAiBridge? bridge})
    : _bridge = bridge ?? HybridAiBridge();

  void _recordAndEmitStep({
    required String requestId,
    required List<String> steps,
    required String stage,
    required String label,
    String? detail,
    String? thoughtSummary,
    String? thoughtSignature,
    String? inferenceSource,
    bool isCompleted = false,
  }) {
    if (!steps.contains(label)) {
      steps.add(label);
    }
    _bridge.emitProcessEvent(
      AnalysisStreamEvent(
        requestId: requestId,
        stage: stage,
        label: label,
        detail: detail,
        thoughtSummary: thoughtSummary,
        thoughtSignature: thoughtSignature,
        inferenceSource: inferenceSource,
        isCompleted: isCompleted,
      ),
    );
  }

  static String _localizedDisclaimerFor(String languageCode) {
    final normalized = enpriveLanguageByCode(languageCode);
    if (normalized.code == 'en') return calibratedDefaultDisclaimer;
    return lookupAppLocalizations(normalized.locale).stateNoConcernSubtitle;
  }

  /// Produces the canonical PII-redacted string used identically for both the
  /// [CloudConsentSheet] preview and the App Check protected cloud bridge payload.
  static String canonicalCloudPayload(String policyText) =>
      PiiRedactor.redact(policyText.trim()).redactedText;

  Future<ReviewExecutionResult> runPolicyReview({
    required String subjectTitle,
    required String sourceLabel,
    required String policyText,
    AppPermissionSnapshot? appPermissions,
    bool cloudConsent = false,
    bool forceLocalManualScan = false,
    String languageCode = 'en',
    PolicySourceSnapshot? sourceSnapshot,
    String? canonicalRedactedPayload,
    String? requestId,
  }) async {
    final trimmed = policyText.trim();
    final resolvedSnapshot =
        sourceSnapshot ??
        PolicySourceSnapshot(
          snapshotId: 'snap_${DateTime.now().millisecondsSinceEpoch}',
          sourceType: PolicySourceType.pastedText,
          retrievedAt: DateTime.now().toUtc(),
          retrievalStatus: PolicyRetrievalStatus.localProvided,
          appIdentityMatchStatus: appPermissions != null
              ? AppIdentityMatchStatus.unverifiedUserSupplied
              : AppIdentityMatchStatus.notApplicable,
          sourceSha256Hash: trimmed.isEmpty
              ? ''
              : EvidenceValidator.computeSha256SourceHash(trimmed),
        );

    final sufficiency = PolicySufficiencyValidator.assess(trimmed);
    if (!sufficiency.isSufficient) {
      final insufficient = _buildInsufficientReceipt(
        subjectTitle: subjectTitle,
        sourceLabel: sourceLabel,
        snapshotText: trimmed,
        reason: sufficiency.explanation,
        diagnosticKind: ReviewDiagnosticKind.insufficientPolicyMaterial,
        languageCode: languageCode,
        sourceSnapshot: resolvedSnapshot,
      );
      return ReviewExecutionResult.completed(
        _attachPermissionComparison(insufficient, appPermissions),
      );
    }

    final reqId = (requestId != null && requestId.trim().isNotEmpty)
        ? requestId.trim()
        : 'rev_${DateTime.now().millisecondsSinceEpoch}';
    final processSteps = <String>[];
    String? streamedThought;
    String? streamedSignature;

    final sub = _bridge.analysisEvents.listen((event) {
      if (event.requestId != reqId && event.requestId != '${reqId}_appcheck') {
        return;
      }
      if (event.thoughtSummary != null && event.thoughtSummary!.isNotEmpty) {
        streamedThought = event.thoughtSummary;
      }
      if (event.thoughtSignature != null &&
          event.thoughtSignature!.isNotEmpty) {
        streamedSignature = event.thoughtSignature;
      }
    });

    try {
      if (forceLocalManualScan) {
        return _completeDeterministicPolicyScan(
          requestId: reqId,
          steps: processSteps,
          stage: 'local_clause_scan',
          label: 'Running offline local clause scan',
          subjectTitle: subjectTitle,
          sourceLabel: sourceLabel,
          policyText: trimmed,
          appPermissions: appPermissions,
          thoughtSummary: streamedThought,
          thoughtSignature: streamedSignature,
          languageCode: languageCode,
          sourceSnapshot: resolvedSnapshot,
        );
      }

      // Privacy Guardrail: Installed app lists and Android OS permission observations
      // stay strictly on this phone and NEVER enter AI prompts.
      final isComprehensive = PiiRedactor.isComprehensivePolicy(trimmed);

      // 1. Strict Privacy Boundary: without explicit cloudConsent, only ONLY_ON_DEVICE
      // is permitted for concise text. Any failure or comprehensive length pauses for
      // explicit user consent — never silently escalating to cloud.
      if (!cloudConsent) {
        if (isComprehensive) {
          _recordAndEmitStep(
            requestId: reqId,
            steps: processSteps,
            stage: 'on_device_consent_required',
            label: 'Policy exceeds on-device limit — waiting for your choice',
          );
          final preview = canonicalCloudPayload(trimmed);
          return ReviewExecutionResult.requiresConsentChoice(
            reason:
                'This policy is too detailed for on-device AI processing.',
            redactedPreview: preview,
          );
        }

        _recordAndEmitStep(
          requestId: reqId,
          steps: processSteps,
          stage: 'checking_on_device',
          label: 'Reading policy text on this phone',
          inferenceSource: 'ON_DEVICE',
        );
        final HybridAnalysisResult localResult;
        try {
          localResult = await _bridge.analyseText(
            requestId: reqId,
            task: 'summarise_concerns',
            text: trimmed,
            cloudConsent: false,
            requestedMode: 'ONLY_ON_DEVICE',
            languageCode: languageCode,
          );
        } on HybridOperationCancelledException catch (e) {
          // User cancellation propagates immediately. An on-device timeout
          // pauses cleanly for user choice without silently calling the cloud.
          if (!e.isTimeout) rethrow;
          _recordAndEmitStep(
            requestId: reqId,
            steps: processSteps,
            stage: 'on_device_timeout',
            label: 'On-device AI timed out, waiting for your choice',
          );
          final preview = canonicalCloudPayload(trimmed);
          return ReviewExecutionResult.requiresConsentChoice(
            reason: e.message.isNotEmpty
                ? e.message
                : 'On-device AI timed out before completing.',
            redactedPreview: preview,
          );
        }

        if (localResult.status == HybridStatus.success) {
          return _completeBridgePolicyReceipt(
            requestId: reqId,
            steps: processSteps,
            subjectTitle: subjectTitle,
            sourceLabel: sourceLabel,
            snapshotText: trimmed,
            bridgeResult: localResult,
            appPermissions: appPermissions,
            streamedThought: streamedThought,
            streamedSignature: streamedSignature,
            languageCode: languageCode,
            sourceSnapshot: resolvedSnapshot,
          );
        }

        _recordAndEmitStep(
          requestId: reqId,
          steps: processSteps,
          stage: 'on_device_unavailable',
          label: 'On-device AI unavailable, waiting for your choice',
        );
        final preview = canonicalCloudPayload(trimmed);
        return ReviewExecutionResult.requiresConsentChoice(
          reason: localResult.message ??
              'On-device AI is unavailable on this phone right now.',
          redactedPreview: preview,
        );
      }

      // 2. Explicit cloudConsent granted for this check: scrub PII strictly for
      // data minimization, then invoke App Check protected ONLY_IN_CLOUD inference.
      final redaction = PiiRedactor.redact(trimmed);
      final textForCloud = canonicalRedactedPayload ?? redaction.redactedText;
      _recordAndEmitStep(
        requestId: reqId,
        steps: processSteps,
        stage: 'redacting_pii',
        label: redaction.hadPersonalDetails
            ? 'Masked ${redaction.replacementCount} personal ${redaction.replacementCount == 1 ? 'detail' : 'details'} with placeholders'
            : 'Verified no personal details before sending',
      );
      _recordAndEmitStep(
        requestId: '${reqId}_appcheck',
        steps: processSteps,
        stage: 'sending_appcheck',
        label: 'Checking policy in the cloud',
        inferenceSource: 'IN_CLOUD',
      );

      final HybridAnalysisResult cloudResult;
      try {
        cloudResult = await _bridge.analyseText(
          requestId: '${reqId}_appcheck',
          task: 'summarise_concerns',
          text: textForCloud,
          cloudConsent: true,
          requestedMode: 'ONLY_IN_CLOUD',
          languageCode: languageCode,
        );
      } on HybridOperationCancelledException catch (e) {
        // A user cancel still propagates. A timeout is a failed cloud check:
        // keep the policy text and return the on-device result, never a
        // silent cloud retry.
        if (!e.isTimeout) rethrow;
        return _completeDeterministicPolicyScan(
          requestId: reqId,
          steps: processSteps,
          stage: 'offline_fallback',
          label: 'Cloud analysis timed out: running local deterministic scanner',
          subjectTitle: subjectTitle,
          sourceLabel: sourceLabel,
          policyText: trimmed,
          appPermissions: appPermissions,
          thoughtSummary: streamedThought,
          thoughtSignature: streamedSignature,
          languageCode: languageCode,
          fallbackDiagnosticKind:
              ReviewDiagnosticKind.cloudUnavailableLocalFallback,
          failureDetail: e.message,
          sourceSnapshot: resolvedSnapshot,
        );
      }

      if (cloudResult.status == HybridStatus.success) {
        return _completeBridgePolicyReceipt(
          requestId: '${reqId}_appcheck',
          steps: processSteps,
          subjectTitle: subjectTitle,
          sourceLabel: sourceLabel,
          snapshotText: trimmed,
          redactedSnapshotText: textForCloud,
          bridgeResult: cloudResult,
          appPermissions: appPermissions,
          streamedThought: streamedThought,
          streamedSignature: streamedSignature,
          languageCode: languageCode,
          thoughtStepLabel: 'Streamed model thoughts',
          signatureStepLabel: 'Verified thought signature',
          sourceSnapshot: resolvedSnapshot,
        );
      }

      // 3. Offline / network failure safety net after explicit cloud consent:
      // run deterministic local clause scan and record OFFLINE_DETERMINISTIC,
      // while distinguishing unavailable cloud inference from failed model inference.
      final isUnavailable = _isUnavailableCloudFailure(cloudResult);
      final fallbackDiagKind = isUnavailable
          ? ReviewDiagnosticKind.cloudUnavailableLocalFallback
          : ReviewDiagnosticKind.failedModelInference;
      return _completeDeterministicPolicyScan(
        requestId: reqId,
        steps: processSteps,
        stage: 'offline_fallback',
        label: isUnavailable
            ? 'Cloud analysis unavailable — running local deterministic scanner'
            : 'Model inference failed — running local deterministic scanner',
        subjectTitle: subjectTitle,
        sourceLabel: sourceLabel,
        policyText: trimmed,
        appPermissions: appPermissions,
        thoughtSummary: streamedThought,
        thoughtSignature: streamedSignature,
        languageCode: languageCode,
        fallbackDiagnosticKind: fallbackDiagKind,
        failureDetail: cloudResult.message,
        sourceSnapshot: resolvedSnapshot,
      );
    } finally {
      await sub.cancel();
    }
  }

  /// Creates an honest, local-only Android Device Permission Inspection receipt
  /// without synthesizing or inventing privacy-policy disclosures.
  PolicyReviewReceipt buildDevicePermissionInspectionReceipt({
    required String subjectTitle,
    required String sourceLabel,
    required AppPermissionSnapshot appPermissions,
    String languageCode = 'en',
  }) {
    final report = PermissionComparator.inspectPermissionsOnly(
      snapshot: appPermissions,
    );
    final requestedCount = appPermissions.requestedPermissions.length;
    final grantedCount = appPermissions.grantedPermissions.length;

    return PolicyReviewReceipt(
      id: 'perm_${DateTime.now().millisecondsSinceEpoch}',
      subjectTitle: subjectTitle,
      sourceLabel: sourceLabel,
      snapshotText: '',
      snapshotDigest: '',
      createdAt: DateTime.now(),
      overallState: ReviewOverallState.insufficientEvidence,
      inferenceSource: InferenceSource.offlineDeterministic,
      summary:
          'Phone permissions checked for ${appPermissions.appName} '
          '(App ID: ${appPermissions.packageName}): $requestedCount Android '
          '${requestedCount == 1 ? 'permission' : 'permissions'} listed by this app '
          '($grantedCount allowed). No privacy policy was provided or '
          'compared yet.',
      calibratedDisclaimer:
          'Phone permissions only — no privacy policy has been reviewed. '
          '${_localizedDisclaimerFor(languageCode)}',
      findings: const [],
      permissionReport: report,
      processSteps: const [
        'Checked app permissions on this phone',
        'Skipped AI and cloud checks because no privacy policy was provided',
      ],
      diagnosticKind: ReviewDiagnosticKind.devicePermissionInspection,
      sourceSnapshot: PolicySourceSnapshot(
        snapshotId: 'perm_${DateTime.now().millisecondsSinceEpoch}',
        sourceType: PolicySourceType.devicePermissions,
        retrievedAt: DateTime.now().toUtc(),
        retrievalStatus: PolicyRetrievalStatus.localProvided,
        appIdentityMatchStatus: AppIdentityMatchStatus.notApplicable,
        sourceSha256Hash: '',
        limitationNote:
            'Checked app permissions on this phone only; no privacy policy was provided.',
      ),
      languageCode: languageCode,
    );
  }

  static bool _isUnavailableCloudFailure(HybridAnalysisResult result) {
    final code = (result.errorCode ?? '').toLowerCase();
    final msg = (result.message ?? '').toLowerCase();
    final combined = '$code $msg';
    return combined.contains('quota') ||
        combined.contains('429') ||
        combined.contains('offline') ||
        combined.contains('unable to resolve host') ||
        combined.contains('network') ||
        combined.contains('socket') ||
        combined.contains('timeout') ||
        combined.contains('timed out') ||
        combined.contains('serverexception') ||
        combined.contains('unknownexception') ||
        combined.contains('unknownhost') ||
        combined.contains('server error') ||
        combined.contains('high demand') ||
        combined.contains('overloaded') ||
        combined.contains('handshake') ||
        combined.contains('app check') ||
        combined.contains('appcheck') ||
        combined.contains('unavailable');
  }

  ReviewExecutionResult _completeBridgePolicyReceipt({
    required String requestId,
    required List<String> steps,
    required String subjectTitle,
    required String sourceLabel,
    required String snapshotText,
    String? redactedSnapshotText,
    required HybridAnalysisResult bridgeResult,
    required AppPermissionSnapshot? appPermissions,
    required String? streamedThought,
    required String? streamedSignature,
    required String languageCode,
    String thoughtStepLabel = 'Captured policy reasoning',
    String signatureStepLabel = 'Captured thought signature',
    PolicySourceSnapshot? sourceSnapshot,
  }) {
    final thought = bridgeResult.thoughtSummary ?? streamedThought;
    final signature = bridgeResult.thoughtSignature ?? streamedSignature;
    if (thought != null) {
      steps.add(thoughtStepLabel);
    }
    if (signature != null) {
      steps.add(signatureStepLabel);
    }
    _recordAndEmitStep(
      requestId: requestId,
      steps: steps,
      stage: 'verifying_evidence',
      label: appPermissions != null
          ? 'Matching verbatim quotes & phone permissions'
          : 'Matching verbatim quotes in policy',
      thoughtSummary: thought,
      thoughtSignature: signature,
      inferenceSource: bridgeResult.inferenceSource,
      isCompleted: true,
    );
    final receipt = _parseAndValidateBridgeOutput(
      subjectTitle: subjectTitle,
      sourceLabel: sourceLabel,
      snapshotText: snapshotText,
      redactedSnapshotText: redactedSnapshotText,
      bridgeResult: bridgeResult,
      processSteps: List<String>.unmodifiable(steps),
      thoughtSummary: thought,
      thoughtSignature: signature,
      languageCode: languageCode,
      sourceSnapshot: sourceSnapshot,
    );
    return ReviewExecutionResult.completed(
      _attachPermissionComparison(receipt, appPermissions),
    );
  }

  ReviewExecutionResult _completeDeterministicPolicyScan({
    required String requestId,
    required List<String> steps,
    required String stage,
    required String label,
    required String subjectTitle,
    required String sourceLabel,
    required String policyText,
    required AppPermissionSnapshot? appPermissions,
    String? thoughtSummary,
    String? thoughtSignature,
    required String languageCode,
    ReviewDiagnosticKind? fallbackDiagnosticKind,
    String? failureDetail,
    PolicySourceSnapshot? sourceSnapshot,
  }) {
    _recordAndEmitStep(
      requestId: requestId,
      steps: steps,
      stage: stage,
      label: label,
      inferenceSource: 'OFFLINE_DETERMINISTIC',
    );
    _recordAndEmitStep(
      requestId: requestId,
      steps: steps,
      stage: 'verifying_evidence',
      label: appPermissions != null
          ? 'Matching verbatim quotes & phone permissions'
          : 'Matching verbatim quotes in policy',
      inferenceSource: 'OFFLINE_DETERMINISTIC',
      isCompleted: true,
    );
    final receipt = buildDeterministicLocalReceipt(
      subjectTitle: subjectTitle,
      sourceLabel: sourceLabel,
      policyText: policyText,
      source: InferenceSource.offlineDeterministic,
      processSteps: List<String>.unmodifiable(steps),
      thoughtSummary: thoughtSummary,
      thoughtSignature: thoughtSignature,
      languageCode: languageCode,
      fallbackDiagnosticKind: fallbackDiagnosticKind,
      failureDetail: failureDetail,
      sourceSnapshot: sourceSnapshot,
    );
    return ReviewExecutionResult.completed(
      _attachPermissionComparison(receipt, appPermissions),
    );
  }

  static final RegExp _permissionSummarySuffixPattern = RegExp(
    r' Local Android inspection also spotted \d+ undisclosed permission requests?\.$',
  );

  static const String _linkedComparisonProcessStep =
      'Compared policy with permissions on this phone';

  static String _stripPermissionSummarySuffix(String summary) =>
      summary.replaceFirst(_permissionSummarySuffixPattern, '').trimRight();

  /// Deterministically links an installed Android app to an open policy review
  /// strictly on-device without invoking generative AI, cloud endpoints, or
  /// receipt persistence.
  ///
  /// Reuses [AppPolicyAssociationEvaluator] (`provesDeveloperOwnership == false`)
  /// and [PermissionComparator] so policy-first and app-first paths produce the
  /// exact same calibrated comparison and evidence separation.
  AppPolicyLinkResult linkInstalledAppToReceipt({
    required PolicyReviewReceipt receipt,
    required AppPermissionSnapshot appPermissions,
    List<AppIdentityCandidate> peerCandidates = const <AppIdentityCandidate>[],
    String? draftId,
    DateTime? createdAt,
    String? supersedesReceiptId,
    DateTime? evaluatedAt,
  }) {
    final cleanPkg = appPermissions.packageName.trim();
    if (cleanPkg.isEmpty) {
      throw ArgumentError.value(
        appPermissions.packageName,
        'appPermissions',
        'Linking an installed app requires a non-empty Android package name.',
      );
    }

    final policyUrl =
        receipt.sourceSnapshot?.canonicalUrl?.trim().isNotEmpty == true
        ? receipt.sourceSnapshot!.canonicalUrl!.trim()
        : (receipt.sourceSnapshot?.requestedUrl?.trim().isNotEmpty == true
              ? receipt.sourceSnapshot!.requestedUrl!.trim()
              : null);

    final associationReport = AppPolicyAssociationEvaluator.evaluate(
      AppPolicyAssociationInput(
        packageName: cleanPkg,
        appName: appPermissions.appName,
        policyText: receipt.snapshotText,
        policyUrl: policyUrl,
        candidateApps: peerCandidates,
        evaluatedAt: (evaluatedAt ?? DateTime.now()).toUtc(),
      ),
    );

    // First strip any previous linked-app device observations so switching
    // from App A -> App B is clean, deterministic, and idempotent.
    final baseUnlinked = _stripLinkedAppFromReceipt(receipt);
    final updatedSnapshot = baseUnlinked.sourceSnapshot?.copyWith(
      appIdentityMatchStatus: AppIdentityMatchStatus.unverifiedUserSupplied,
    );
    final updatedSteps = <String>[
      ...baseUnlinked.processSteps,
      if (!baseUnlinked.processSteps.contains(_linkedComparisonProcessStep))
        _linkedComparisonProcessStep,
    ];
    final cleanBase = baseUnlinked.copyWith(
      id: draftId ?? baseUnlinked.id,
      createdAt: createdAt ?? baseUnlinked.createdAt,
      sourceSnapshot: updatedSnapshot,
      processSteps: List<String>.unmodifiable(updatedSteps),
      supersedesReceiptId: supersedesReceiptId,
    );

    final linked = _attachPermissionComparison(cleanBase, appPermissions);
    return AppPolicyLinkResult(
      receipt: linked,
      associationReport: associationReport,
    );
  }

  /// Deterministically unlinks an installed Android app from an open policy
  /// review strictly on-device, removing device-observed permission findings
  /// while preserving all captured policy quotes, provenance, and SHA-256 hash.
  AppPolicyLinkResult unlinkInstalledAppFromReceipt({
    required PolicyReviewReceipt receipt,
    String? draftId,
    DateTime? createdAt,
    String? supersedesReceiptId,
    DateTime? evaluatedAt,
  }) {
    final stripped = _stripLinkedAppFromReceipt(receipt);
    final updatedSnapshot = stripped.sourceSnapshot?.copyWith(
      appIdentityMatchStatus: AppIdentityMatchStatus.notApplicable,
    );
    final unlinkedReceipt = stripped.copyWith(
      id: draftId ?? stripped.id,
      createdAt: createdAt ?? stripped.createdAt,
      sourceSnapshot: updatedSnapshot,
      supersedesReceiptId: supersedesReceiptId,
      clearPermissionReport: true,
    );

    final policyUrl =
        unlinkedReceipt.sourceSnapshot?.canonicalUrl?.trim().isNotEmpty == true
        ? unlinkedReceipt.sourceSnapshot!.canonicalUrl!.trim()
        : (unlinkedReceipt.sourceSnapshot?.requestedUrl?.trim().isNotEmpty ==
                  true
              ? unlinkedReceipt.sourceSnapshot!.requestedUrl!.trim()
              : null);
    final associationReport = AppPolicyAssociationEvaluator.evaluate(
      AppPolicyAssociationInput(
        policyText: unlinkedReceipt.snapshotText,
        policyUrl: policyUrl,
        evaluatedAt: (evaluatedAt ?? DateTime.now()).toUtc(),
      ),
    );
    return AppPolicyLinkResult(
      receipt: unlinkedReceipt,
      associationReport: associationReport,
    );
  }

  PolicyReviewReceipt _stripLinkedAppFromReceipt(PolicyReviewReceipt receipt) {
    final policyFindings = PermissionComparator.stripDeviceReportFromFindings(
      receipt.findings,
    );
    final cleanSummary = _stripPermissionSummarySuffix(receipt.summary);
    final cleanSteps = receipt.processSteps
        .where((step) => step != _linkedComparisonProcessStep)
        .toList(growable: false);

    final ReviewOverallState recalculatedState;
    if (receipt.overallState == ReviewOverallState.insufficientEvidence ||
        receipt.diagnosticKind ==
            ReviewDiagnosticKind.insufficientPolicyMaterial ||
        receipt.diagnosticKind == ReviewDiagnosticKind.failedModelInference) {
      recalculatedState = ReviewOverallState.insufficientEvidence;
    } else if (policyFindings.any((f) => f.isSourceMatched)) {
      recalculatedState = ReviewOverallState.reviewRecommended;
    } else if (receipt.diagnosticKind ==
        ReviewDiagnosticKind.cloudUnavailableLocalFallback) {
      recalculatedState = ReviewOverallState.insufficientEvidence;
    } else {
      recalculatedState = ReviewOverallState.noConcern;
    }

    return PolicyReviewReceipt(
      id: receipt.id,
      subjectTitle: receipt.subjectTitle,
      sourceLabel: receipt.sourceLabel,
      snapshotText: receipt.snapshotText,
      snapshotDigest: receipt.snapshotDigest,
      createdAt: receipt.createdAt,
      overallState: recalculatedState,
      inferenceSource: receipt.inferenceSource,
      summary: cleanSummary,
      calibratedDisclaimer: receipt.calibratedDisclaimer,
      findings: policyFindings,
      permissionReport: null,
      processSteps: cleanSteps,
      thoughtSummary: receipt.thoughtSummary,
      thoughtSignature: receipt.thoughtSignature,
      diagnosticKind: receipt.diagnosticKind,
      sourceSnapshot: receipt.sourceSnapshot,
      languageCode: receipt.languageCode,
      supersedesReceiptId: receipt.supersedesReceiptId,
    );
  }

  PolicyReviewReceipt _attachPermissionComparison(
    PolicyReviewReceipt baseReceipt,
    AppPermissionSnapshot? appPermissions,
  ) {
    if (appPermissions == null) return baseReceipt;

    final report = PermissionComparator.compare(
      snapshot: appPermissions,
      policyText: baseReceipt.snapshotText,
    );
    final enrichedFindings =
        PermissionComparator.enrichFindingsWithDeviceReport(
          policyFindings: baseReceipt.findings,
          report: report,
        );

    // Explicit verdict-state precedence:
    // Local Android permission observations can promote a validated clean check
    // (NO_CONCERN) to reviewRecommended when undisclosed permissions exist, OR
    // preserve an already-validated reviewRecommended finding. They MUST NEVER
    // promote an insufficient, failed-inference, or unavailable-cloud receipt
    // into a valid reviewRecommended or noConcern outcome, and MUST preserve
    // diagnosticKind, inferenceSource, and sourceSnapshot provenance.
    final ReviewOverallState updatedState;
    if (baseReceipt.overallState == ReviewOverallState.insufficientEvidence) {
      updatedState = ReviewOverallState.insufficientEvidence;
    } else if (baseReceipt.overallState ==
        ReviewOverallState.reviewRecommended) {
      updatedState = ReviewOverallState.reviewRecommended;
    } else {
      final hasConcerns =
          enrichedFindings.any((f) => f.isVerified) || report.mismatchCount > 0;
      updatedState = hasConcerns
          ? ReviewOverallState.reviewRecommended
          : baseReceipt.overallState;
    }

    final permissionNote = report.mismatchCount > 0
        ? ' Local Android inspection also spotted ${report.mismatchCount} undisclosed permission ${report.mismatchCount == 1 ? 'request' : 'requests'}.'
        : '';

    return PolicyReviewReceipt(
      id: baseReceipt.id,
      subjectTitle: baseReceipt.subjectTitle,
      sourceLabel: baseReceipt.sourceLabel,
      snapshotText: baseReceipt.snapshotText,
      snapshotDigest: baseReceipt.snapshotDigest,
      createdAt: baseReceipt.createdAt,
      overallState: updatedState,
      inferenceSource: baseReceipt.inferenceSource,
      summary: '${baseReceipt.summary}$permissionNote',
      calibratedDisclaimer: baseReceipt.calibratedDisclaimer,
      findings: enrichedFindings,
      permissionReport: report,
      processSteps: baseReceipt.processSteps,
      thoughtSummary: baseReceipt.thoughtSummary,
      thoughtSignature: baseReceipt.thoughtSignature,
      diagnosticKind: baseReceipt.diagnosticKind,
      sourceSnapshot: baseReceipt.sourceSnapshot,
      languageCode: baseReceipt.languageCode,
      supersedesReceiptId: baseReceipt.supersedesReceiptId,
    );
  }

  /// Generates a plain-language, evidence-grounded summary of the current review
  /// for Deni to display alongside spoken playback.
  ///
  /// Privacy & Fallback Contract:
  /// 1. Only `sourceMatched` policy findings enter AI prompts — installed app
  ///    lists, package names, and Android OS permissions stay strictly on-device.
  /// 2. Without explicit [cloudConsent], attempts `ONLY_ON_DEVICE` inference first;
  ///    when unavailable or too long, returns an immediately usable deterministic
  ///    plain-language template paired with `requiresCloudConsent = true` and the
  ///    exact canonical redacted cloud payload for optional CloudConsentSheet opt-in.
  /// 3. With explicit [cloudConsent], sends the exact [canonicalRedactedPayload]
  ///    once (`ONLY_IN_CLOUD`, App Check protected, 0 retries) and falls back
  ///    deterministically on failure or timeout without inventing claims.
  Future<DeniVoiceSummary> generateDeniVoiceSummary({
    required PolicyReviewReceipt receipt,
    AppPolicyAssociationReport? associationReport,
    bool cloudConsent = false,
    bool forceDeterministicTemplate = false,
    String languageCode = 'en',
    String? canonicalRedactedPayload,
    String? requestId,
  }) async {
    final promptPayload = DeniVoiceSummaryBuilder.buildPromptPayload(receipt);

    // No verified policy clauses to simplify (e.g., permission-only, no-concern,
    // or insufficient evidence) -> return honest deterministic summary locally.
    if (forceDeterministicTemplate || promptPayload.isEmpty) {
      return DeniVoiceSummaryBuilder.buildDeterministic(
        receipt: receipt,
        associationReport: associationReport,
        languageCode: languageCode,
      );
    }

    final reqId = (requestId != null && requestId.trim().isNotEmpty)
        ? requestId.trim()
        : 'vsum_${DateTime.now().millisecondsSinceEpoch}';

    if (!cloudConsent) {
      if (PiiRedactor.isComprehensivePolicy(promptPayload)) {
        return DeniVoiceSummaryBuilder.buildDeterministic(
          receipt: receipt,
          associationReport: associationReport,
          languageCode: languageCode,
          requiresCloudConsent: true,
          consentReason:
              'These verified findings exceed on-device summary limits. You can use the offline summary now or send the redacted findings to Cloud AI once.',
          redactedCloudPayload: canonicalCloudPayload(promptPayload),
        );
      }

      try {
        final localResult = await _bridge.analyseText(
          requestId: reqId,
          task: 'summarize_voice',
          text: promptPayload,
          cloudConsent: false,
          requestedMode: 'ONLY_ON_DEVICE',
          languageCode: languageCode,
        );
        if (localResult.status == HybridStatus.success &&
            localResult.structuredOutput != null) {
          return DeniVoiceSummaryBuilder.validateAndMergeModelOutput(
            structuredOutput: localResult.structuredOutput!,
            receipt: receipt,
            associationReport: associationReport,
            inferenceSource: parseInferenceSource(localResult.inferenceSource),
            languageCode: languageCode,
          );
        }
        return DeniVoiceSummaryBuilder.buildDeterministic(
          receipt: receipt,
          associationReport: associationReport,
          languageCode: languageCode,
          requiresCloudConsent: true,
          consentReason:
              localResult.message ??
              'On-device AI is unavailable on this phone right now. Showing Enprive’s offline plain-language summary.',
          redactedCloudPayload: canonicalCloudPayload(promptPayload),
        );
      } on HybridOperationCancelledException catch (e) {
        if (!e.isTimeout) rethrow;
        return DeniVoiceSummaryBuilder.buildDeterministic(
          receipt: receipt,
          associationReport: associationReport,
          languageCode: languageCode,
          requiresCloudConsent: true,
          consentReason:
              'On-device summary timed out. Showing Enprive’s offline plain-language summary.',
          redactedCloudPayload: canonicalCloudPayload(promptPayload),
        );
      }
    }

    // Explicit per-operation cloud consent granted: send exact redacted payload once.
    final textForCloud =
        canonicalRedactedPayload ?? canonicalCloudPayload(promptPayload);
    try {
      final cloudResult = await _bridge.analyseText(
        requestId: '${reqId}_appcheck',
        task: 'summarize_voice',
        text: textForCloud,
        cloudConsent: true,
        requestedMode: 'ONLY_IN_CLOUD',
        languageCode: languageCode,
      );
      if (cloudResult.status == HybridStatus.success &&
          cloudResult.structuredOutput != null) {
        return DeniVoiceSummaryBuilder.validateAndMergeModelOutput(
          structuredOutput: cloudResult.structuredOutput!,
          receipt: receipt,
          associationReport: associationReport,
          inferenceSource: parseInferenceSource(cloudResult.inferenceSource),
          languageCode: languageCode,
        );
      }
      return DeniVoiceSummaryBuilder.buildDeterministic(
        receipt: receipt,
        associationReport: associationReport,
        languageCode: languageCode,
        requiresCloudConsent: true,
        redactedCloudPayload: textForCloud,
        fallbackNote:
            'Cloud AI summary was unavailable. Showing Enprive’s offline plain-language summary.',
      );
    } on HybridOperationCancelledException catch (e) {
      if (!e.isTimeout) rethrow;
      return DeniVoiceSummaryBuilder.buildDeterministic(
        receipt: receipt,
        associationReport: associationReport,
        languageCode: languageCode,
        requiresCloudConsent: true,
        redactedCloudPayload: textForCloud,
        fallbackNote:
            'Cloud AI timed out before responding. Showing Enprive’s offline plain-language summary.',
      );
    }
  }

  /// Generates a polite, quote-locked "Ask the app maker" inquiry draft using
  /// Enprive's hybrid privacy boundary:
  /// 1. Only `sourceMatched` policy findings enter AI prompts. Contact emails,
  ///    installed app lists, package IDs, and Android permissions stay strictly
  ///    on this phone.
  /// 2. Without explicit [cloudConsent], attempts `ONLY_ON_DEVICE` Gemini Nano
  ///    first; when unavailable or too long, returns the complete deterministic
  ///    offline draft with `canPolishWithCloud = true` and the canonical
  ///    `PiiRedactor`-scrubbed cloud payload for optional `CloudConsentSheet`.
  /// 3. With explicit [cloudConsent], sends the exact redacted payload once
  ///    (`ONLY_IN_CLOUD`, App Check protected, 0 retries) and stitches validated
  ///    questions back onto the immutable verbatim quotes in Dart.
  Future<DeveloperInquiryDraft> generateDeveloperLetter({
    required PolicyReviewReceipt receipt,
    VerifiedFinding? focusFinding,
    bool cloudConsent = false,
    bool forceDeterministicTemplate = false,
    String languageCode = 'en',
    String? canonicalRedactedPayload,
    String? requestId,
  }) async {
    final promptPayload = DeveloperLetterBuilder.buildPromptPayload(
      receipt,
      focusFinding: focusFinding,
    );

    if (forceDeterministicTemplate || promptPayload.isEmpty) {
      return DeveloperLetterBuilder.buildDeterministic(
        receipt: receipt,
        focusFinding: focusFinding,
        languageCode: languageCode,
      );
    }

    final reqId = (requestId != null && requestId.trim().isNotEmpty)
        ? requestId.trim()
        : 'ask_${DateTime.now().millisecondsSinceEpoch}';

    if (!cloudConsent) {
      if (PiiRedactor.isComprehensivePolicy(promptPayload)) {
        return DeveloperLetterBuilder.buildDeterministic(
          receipt: receipt,
          focusFinding: focusFinding,
          languageCode: languageCode,
          canPolishWithCloud: true,
          consentReason:
              'These verified findings exceed on-device summary limits. You can use the offline summary now or send the redacted findings to Cloud AI once.',
          redactedCloudPayload: canonicalCloudPayload(promptPayload),
        );
      }

      try {
        final localResult = await _bridge.analyseText(
          requestId: reqId,
          task: 'draft_developer_questions',
          text: promptPayload,
          cloudConsent: false,
          requestedMode: 'ONLY_ON_DEVICE',
          languageCode: languageCode,
        );
        if (localResult.status == HybridStatus.success &&
            localResult.structuredOutput != null) {
          return DeveloperLetterBuilder.validateAndMergeModelOutput(
            structuredOutput: localResult.structuredOutput!,
            receipt: receipt,
            focusFinding: focusFinding,
            inferenceSource: parseInferenceSource(localResult.inferenceSource),
            languageCode: languageCode,
          );
        }
        return DeveloperLetterBuilder.buildDeterministic(
          receipt: receipt,
          focusFinding: focusFinding,
          languageCode: languageCode,
          canPolishWithCloud: true,
          consentReason:
              localResult.message ??
              'On-device AI is unavailable on this phone right now.',
          redactedCloudPayload: canonicalCloudPayload(promptPayload),
        );
      } on HybridOperationCancelledException catch (e) {
        if (!e.isTimeout) rethrow;
        return DeveloperLetterBuilder.buildDeterministic(
          receipt: receipt,
          focusFinding: focusFinding,
          languageCode: languageCode,
          canPolishWithCloud: true,
          consentReason:
              'On-device AI is unavailable on this phone right now.',
          redactedCloudPayload: canonicalCloudPayload(promptPayload),
        );
      }
    }

    // Explicit per-request cloud consent granted: send exact redacted payload once.
    final textForCloud =
        canonicalRedactedPayload ?? canonicalCloudPayload(promptPayload);
    final l10n = lookupAppLocalizations(
      enpriveLanguageByCode(languageCode).locale,
    );
    try {
      final cloudResult = await _bridge.analyseText(
        requestId: '${reqId}_appcheck',
        task: 'draft_developer_questions',
        text: textForCloud,
        cloudConsent: true,
        requestedMode: 'ONLY_IN_CLOUD',
        languageCode: languageCode,
      );
      if (cloudResult.status == HybridStatus.success &&
          cloudResult.structuredOutput != null) {
        return DeveloperLetterBuilder.validateAndMergeModelOutput(
          structuredOutput: cloudResult.structuredOutput!,
          receipt: receipt,
          focusFinding: focusFinding,
          inferenceSource: parseInferenceSource(cloudResult.inferenceSource),
          languageCode: languageCode,
        );
      }
      return DeveloperLetterBuilder.buildDeterministic(
        receipt: receipt,
        focusFinding: focusFinding,
        languageCode: languageCode,
        canPolishWithCloud: true,
        redactedCloudPayload: textForCloud,
        fallbackNote: l10n.askMakerCloudFallbackSnack,
      );
    } on HybridOperationCancelledException catch (e) {
      if (!e.isTimeout) rethrow;
      return DeveloperLetterBuilder.buildDeterministic(
        receipt: receipt,
        focusFinding: focusFinding,
        languageCode: languageCode,
        canPolishWithCloud: true,
        redactedCloudPayload: textForCloud,
        fallbackNote: l10n.askMakerCloudFallbackSnack,
      );
    }
  }

  /// 1-turn grounded explanation from Deni for the "Why this finding?" sheet.
  Future<DeniExplanation> askDeniAboutFinding({
    required VerifiedFinding finding,
    required String question,
    required String snapshotText,
    bool cloudConsent = false,
    bool forceLocalManualFallback = false,
    String languageCode = 'en',
    String? intentHint,
    String? requestId,
  }) async {
    final reqId = (requestId != null && requestId.trim().isNotEmpty)
        ? requestId.trim()
        : 'deni_${DateTime.now().millisecondsSinceEpoch}';
    final trimmedExcerpt = finding.exactExcerpt.trim();
    final hasMatchedPolicyQuote =
        finding.isSourceMatched && trimmedExcerpt.isNotEmpty;
    final compositeInput = hasMatchedPolicyQuote
        ? 'Question: ${question.trim()}\nQuoted Clause: "$trimmedExcerpt"\n\n${snapshotText.trim()}'
        : 'Question: ${question.trim()}\nMatched Policy Excerpt: None (no clause in the captured snapshot explicitly mentions this topic).\n\n${snapshotText.trim()}';
    final processSteps = <String>[];
    String? streamedThought;
    String? streamedSignature;

    final sub = _bridge.analysisEvents.listen((event) {
      if (event.requestId != reqId && event.requestId != '${reqId}_appcheck') {
        return;
      }
      if (event.thoughtSummary != null && event.thoughtSummary!.isNotEmpty) {
        streamedThought = event.thoughtSummary;
      }
      if (event.thoughtSignature != null &&
          event.thoughtSignature!.isNotEmpty) {
        streamedSignature = event.thoughtSignature;
      }
    });

    try {
      if (forceLocalManualFallback) {
        return _buildDeterministicDeniExplanation(
          requestId: reqId,
          steps: processSteps,
          finding: finding,
          question: question,
          intentHint: intentHint,
          thoughtSummary: streamedThought,
          thoughtSignature: streamedSignature,
        );
      }

      final defaultUnknown = finding.unknowns.isNotEmpty
          ? finding.unknowns.first
          : 'The policy text does not state how often this occurs in practice.';

      HybridAnalysisResult? res;
      if (!cloudConsent) {
        if (PiiRedactor.isComprehensivePolicy(compositeInput)) {
          _recordAndEmitStep(
            requestId: reqId,
            steps: processSteps,
            stage: 'on_device_consent_required',
            label: 'Policy excerpt exceeds on-device limit — waiting for your choice',
          );
          final scrubbed = PiiRedactor.redact(compositeInput);
          return DeniExplanation.requiresConsentChoice(
            question: question,
            whatPolicySays: finding.whatPolicySays,
            unknownBoundary: defaultUnknown,
            consentReason:
                'This finding excerpt is too detailed for on-device AI processing.',
            redactedPreview: scrubbed.redactedText,
            processSteps: List<String>.unmodifiable(processSteps),
          );
        }

        _recordAndEmitStep(
          requestId: reqId,
          steps: processSteps,
          stage: 'checking_on_device',
          label: 'Reading cited clause on this phone',
          inferenceSource: 'ON_DEVICE',
        );
        final HybridAnalysisResult localRes;
        try {
          localRes = await _bridge.analyseText(
            requestId: reqId,
            task: 'explain_finding',
            text: compositeInput,
            cloudConsent: false,
            requestedMode: 'ONLY_ON_DEVICE',
            languageCode: languageCode,
          );
        } on HybridOperationCancelledException catch (e) {
          if (!e.isTimeout) rethrow;
          _recordAndEmitStep(
            requestId: reqId,
            steps: processSteps,
            stage: 'on_device_timeout',
            label: 'On-device AI timed out, waiting for your choice',
          );
          final scrubbed = PiiRedactor.redact(compositeInput);
          return DeniExplanation.requiresConsentChoice(
            question: question,
            whatPolicySays: finding.whatPolicySays,
            unknownBoundary: defaultUnknown,
            consentReason: e.message.isNotEmpty
                ? e.message
                : 'On-device AI timed out before completing.',
            redactedPreview: scrubbed.redactedText,
            processSteps: List<String>.unmodifiable(processSteps),
          );
        }
        final localAnswer =
            (localRes.structuredOutput?['answer'] as String?)?.trim();
        if (localRes.status == HybridStatus.success &&
            localRes.structuredOutput != null &&
            localAnswer != null &&
            localAnswer.isNotEmpty) {
          res = localRes;
        } else {
          _recordAndEmitStep(
            requestId: reqId,
            steps: processSteps,
            stage: 'on_device_unavailable',
            label: 'On-device AI unavailable, waiting for your choice',
          );
          final scrubbed = PiiRedactor.redact(compositeInput);
          return DeniExplanation.requiresConsentChoice(
            question: question,
            whatPolicySays: finding.whatPolicySays,
            unknownBoundary: defaultUnknown,
            consentReason: localRes.message ??
                'On-device AI could not answer from this device right now.',
            redactedPreview: scrubbed.redactedText,
            processSteps: List<String>.unmodifiable(processSteps),
          );
        }
      } else {
        final scrubbed = PiiRedactor.redact(compositeInput);
        _recordAndEmitStep(
          requestId: reqId,
          steps: processSteps,
          stage: 'redacting_pii',
          label: scrubbed.hadPersonalDetails
              ? 'Masked ${scrubbed.replacementCount} personal ${scrubbed.replacementCount == 1 ? 'detail' : 'details'} with placeholders'
              : 'Verified no personal details before sending',
        );
        _recordAndEmitStep(
          requestId: '${reqId}_appcheck',
          steps: processSteps,
          stage: 'sending_appcheck',
          label: 'Getting explanation from the cloud',
          inferenceSource: 'IN_CLOUD',
        );
        res = await _bridge.analyseText(
          requestId: '${reqId}_appcheck',
          task: 'explain_finding',
          text: scrubbed.redactedText,
          cloudConsent: true,
          requestedMode: 'ONLY_IN_CLOUD',
          languageCode: languageCode,
        );
      }

      if (res.status == HybridStatus.success && res.structuredOutput != null) {
        final thought = res.thoughtSummary ?? streamedThought;
        final signature = res.thoughtSignature ?? streamedSignature;
        if (thought != null) {
          processSteps.add('Streamed model thoughts');
        }
        if (signature != null) {
          processSteps.add('Verified thought signature');
        }
        _recordAndEmitStep(
          requestId: res.requestId.isNotEmpty ? res.requestId : reqId,
          steps: processSteps,
          stage: 'completed',
          label: 'Grounded answer verified against policy quote',
          thoughtSummary: thought,
          thoughtSignature: signature,
          inferenceSource: res.inferenceSource,
          isCompleted: true,
        );

        final out = res.structuredOutput!;
        final answer = (out['answer'] as String?)?.trim();
        if (answer != null && answer.isNotEmpty) {
          return DeniExplanation(
            question: question,
            answer: answer,
            whatPolicySays:
                (out['whatPolicySays'] as String?)?.trim() ??
                finding.whatPolicySays,
            unknownBoundary:
                (out['unknownBoundary'] as String?)?.trim() ?? defaultUnknown,
            inferenceSource: parseInferenceSource(res.inferenceSource),
            processSteps: List<String>.unmodifiable(processSteps),
            thoughtSummary: thought,
            thoughtSignature: signature,
          );
        }
      }

      return _buildDeterministicDeniExplanation(
        requestId: reqId,
        steps: processSteps,
        finding: finding,
        question: question,
        intentHint: intentHint,
        thoughtSummary: streamedThought,
        thoughtSignature: streamedSignature,
      );
    } finally {
      await sub.cancel();
    }
  }

  DeniExplanation _buildDeterministicDeniExplanation({
    required String requestId,
    required List<String> steps,
    required VerifiedFinding finding,
    required String question,
    String? intentHint,
    String? thoughtSummary,
    String? thoughtSignature,
  }) {
    final trimmedExcerpt = finding.exactExcerpt.trim();
    final hasMatchedPolicyQuote =
        finding.isSourceMatched && trimmedExcerpt.isNotEmpty;
    _recordAndEmitStep(
      requestId: requestId,
      steps: steps,
      stage: 'offline_fallback',
      label: hasMatchedPolicyQuote
          ? 'Answering directly from verified quote'
          : (finding.isDeviceObserved
                ? 'Answering from on-device inspection (no matching policy quote)'
                : 'Answering locally (no matching policy disclosure found)'),
      inferenceSource: 'OFFLINE_DETERMINISTIC',
      isCompleted: true,
    );
    final qLower = question.toLowerCase();
    final isOptOutQuestion =
        intentHint == 'opt_out' ||
        qLower.contains('turn this off') ||
        qLower.contains('opt out') ||
        qLower.contains('without granting') ||
        qLower.contains('deny');
    final isUnknownQuestion =
        intentHint == 'unknown' || qLower.contains('unknown');
    final String groundedAnswer;
    if (!hasMatchedPolicyQuote) {
      if (isOptOutQuestion) {
        groundedAnswer =
            'No matching disclosure was found in the reviewed policy snapshot, so there is no verified opt-out quote to cite. Check the app’s in-app settings or Android App Permissions to control or deny this access directly.';
      } else if (isUnknownQuestion) {
        groundedAnswer = finding.unknowns.isNotEmpty
            ? finding.unknowns.first
            : 'No matching clause was found in the reviewed policy snapshot, so whether the developer uses or shares this data remains unspecified.';
      } else {
        groundedAnswer = finding.explanation;
      }
    } else if (isOptOutQuestion) {
      groundedAnswer =
          'Look for a toggle in the app’s settings or Android App Permissions, '
          'and check whether a parent or school admin must request deletion. '
          'The quoted line does not show a one-tap opt-out.';
    } else if (isUnknownQuestion) {
      groundedAnswer = finding.unknowns.isNotEmpty
          ? finding.unknowns.first
          : 'This policy text does not prove how often data leaves the phone in practice.';
    } else {
      groundedAnswer = finding.explanation;
    }

    return DeniExplanation(
      question: question,
      answer: groundedAnswer,
      whatPolicySays: hasMatchedPolicyQuote
          ? 'Policy quote: “$trimmedExcerpt”'
          : finding.whatPolicySays,
      unknownBoundary: finding.unknowns.isNotEmpty
          ? finding.unknowns.first
          : 'The policy text alone cannot show whether the app transmits this data right now.',
      inferenceSource: InferenceSource.offlineDeterministic,
      processSteps: List<String>.unmodifiable(steps),
      thoughtSummary: thoughtSummary,
      thoughtSignature: thoughtSignature,
    );
  }

  /// Explains a selected Android permission context for the Quick Settings
  /// Companion using [askDeniAboutFinding] when verified policy text exists,
  /// or strictly local Android permission guidance when no policy is verified.
  ///
  /// Privacy Guardrail: Never transmits Android package names or installed-app
  /// permission inventories to cloud endpoints.
  Future<DeniExplanation> askDeniAboutPermission({
    required CompanionPermissionExplanation explanation,
    required String question,
    String? userFeatureContext,
    String? confirmedPackageName,
    bool cloudConsent = false,
    bool forceLocalManualFallback = false,
    String languageCode = 'en',
    String? requestId,
  }) async {
    final trimmedQ = question.trim();
    final trimmedCtx = userFeatureContext?.trim() ?? '';
    final verifiedReceipt = explanation.matchedReceipt;

    // Without verified developer policy text, answer deterministically from
    // Android permission definitions + user feature context without cloud calls.
    if (!explanation.hasVerifiedPolicy ||
        verifiedReceipt == null ||
        verifiedReceipt.snapshotText.trim().isEmpty) {
      return _buildUnverifiedPermissionDeniExplanation(
        explanation: explanation,
        question: trimmedQ,
        userFeatureContext: trimmedCtx,
      );
    }

    final snapshotText = verifiedReceipt.snapshotText;
    final matchedQuote = explanation.verbatimExcerpts.isNotEmpty
        ? explanation.verbatimExcerpts.first.trim()
        : '';
    final hasMatchedExcerpt = matchedQuote.isNotEmpty;

    final scrubbedFeature = trimmedCtx.isNotEmpty
        ? _stripPackageIdentifier(
            PiiRedactor.redact(trimmedCtx).redactedText,
            confirmedPackageName,
          )
        : '';
    final scrubbedQ = _stripPackageIdentifier(
      PiiRedactor.redact(trimmedQ).redactedText,
      confirmedPackageName,
    );
    final disclosureNote = switch (explanation.disclosureStatus) {
      CompanionDisclosureStatus.missingDisclosure =>
        'Disclosure status: Missing in reviewed policy (no verified clause matches this capability).',
      CompanionDisclosureStatus.ambiguousDisclosure =>
        'Disclosure status: Ambiguous or conditional mention in reviewed policy.',
      CompanionDisclosureStatus.verifiedDisclosure =>
        'Disclosure status: Explicitly matched in reviewed policy.',
      CompanionDisclosureStatus.unverifiedPolicy =>
        'Disclosure status: No verified policy attached.',
    };
    final sanitizedCompositeQ = [
      'Permission topic: ${explanation.title}.',
      disclosureNote,
      if (scrubbedFeature.isNotEmpty)
        'User feature context: $scrubbedFeature.',
      'Question: $scrubbedQ',
    ].join(' ');

    final findingCategory = switch (explanation.categoryId) {
      'location' => FindingCategory.tracking,
      'advertising_id' || 'contacts' => FindingCategory.sharing,
      'microphone' => FindingCategory.retention,
      _ => FindingCategory.dataCollection,
    };

    final groundedFinding = VerifiedFinding(
      id: 'companion_${explanation.categoryId}',
      title: '${explanation.title} access',
      category: findingCategory,
      severity: FindingSeverity.medium,
      exactExcerpt: matchedQuote,
      explanation: explanation.whatPolicySays,
      whatPolicySays: explanation.whatPolicySays,
      whatAndroidReports: 'Selected in local companion UI (${explanation.title}).',
      unknowns: explanation.unknowns,
      status: hasMatchedExcerpt
          ? EvidenceStatus.sourceMatched
          : EvidenceStatus.unverified,
    );

    final aiResult = await askDeniAboutFinding(
      finding: groundedFinding,
      question: sanitizedCompositeQ,
      snapshotText: snapshotText,
      cloudConsent: cloudConsent,
      forceLocalManualFallback: forceLocalManualFallback,
      languageCode: languageCode,
      intentHint: _companionIntentHint(trimmedQ),
      requestId: requestId,
    );

    // Keep user-facing question clean & never substitute policy claims on undisclosed gaps.
    return DeniExplanation(
      question: trimmedQ,
      answer: aiResult.answer,
      whatPolicySays: aiResult.whatPolicySays,
      unknownBoundary: aiResult.unknownBoundary,
      inferenceSource: aiResult.inferenceSource,
      requiresCloudConsent: aiResult.requiresCloudConsent,
      consentReason: aiResult.consentReason,
      redactedPreview: aiResult.redactedPreview,
      processSteps: aiResult.processSteps,
      thoughtSummary: aiResult.thoughtSummary,
      thoughtSignature: aiResult.thoughtSignature,
    );
  }

  DeniExplanation _buildUnverifiedPermissionDeniExplanation({
    required CompanionPermissionExplanation explanation,
    required String question,
    required String userFeatureContext,
  }) {
    final qLower = question.toLowerCase();
    final hasFeature = userFeatureContext.isNotEmpty;
    final needsFeaturePrompt =
        !hasFeature &&
        (qLower.contains('feature') ||
            qLower.contains('need') ||
            qLower.contains('why'));

    final String answer;
    if (qLower.contains('deny') || qLower.contains('without granting')) {
      answer =
          'If you deny ${explanation.title}, Android keeps this access blocked and blocks only app features that directly depend on it. Many apps remain usable, though any action tied specifically to ${explanation.title.toLowerCase()} (and only that workflow) may ask again or stay unavailable until allowed in Android App Settings. ${CompanionPolicyResolver.unverifiedPolicyHeadline}';
    } else if (qLower.contains('policy') || qLower.contains('shared')) {
      answer =
          '${CompanionPolicyResolver.unverifiedPolicyHeadline} Because no developer policy has been verified for this app yet, Enprive cannot say whether the developer states this information is shared or retained. Add the developer\'s privacy policy link or text above to check quoted disclosures.';
    } else if (needsFeaturePrompt) {
      answer =
          '${explanation.whatPermissionMeans} Because Enprive cannot read which screen you were using and we could not verify a privacy policy for this app yet, tell me what you were trying to do right before seeing the prompt so I can explain if it aligns with typical Android usage.';
    } else if (hasFeature) {
      answer =
          'For "$userFeatureContext": ${explanation.whatPermissionMeans} Check whether that task genuinely requires ${explanation.title.toLowerCase()} access right now. Because no developer privacy policy has been verified yet, only the immediate on-device purpose you can see applies.';
    } else {
      answer =
          '${explanation.whatPermissionMeans} ${explanation.grantStatusSummary}. ${CompanionPolicyResolver.unverifiedPolicyHeadline}';
    }

    return DeniExplanation(
      question: question,
      answer: answer,
      whatPolicySays: CompanionPolicyResolver.unverifiedPolicyHeadline,
      unknownBoundary: explanation.unknowns.isNotEmpty
          ? explanation.unknowns.first
          : 'No verified developer privacy policy is attached yet.',
      inferenceSource: InferenceSource.offlineDeterministic,
      processSteps: const [
        'Answered locally from Android permission semantics (no verified policy attached)',
      ],
    );
  }

  static String _companionIntentHint(String question) {
    final qLower = question.toLowerCase();
    if (qLower.contains('deny') ||
        qLower.contains('without') ||
        qLower.contains('turn off')) {
      return 'opt_out';
    }
    if (qLower.contains('unknown') || qLower.contains('feature')) {
      return 'unknown';
    }
    return 'meaning';
  }

  static String _stripPackageIdentifier(String input, String? packageName) {
    final pkg = packageName?.trim();
    if (pkg == null || pkg.isEmpty) return input;
    return input.replaceAll(pkg, '[APP_ID]');
  }

  PolicyReviewReceipt _parseAndValidateBridgeOutput({
    required String subjectTitle,
    required String sourceLabel,
    required String snapshotText,
    String? redactedSnapshotText,
    required HybridAnalysisResult bridgeResult,
    List<String> processSteps = const [],
    String? thoughtSummary,
    String? thoughtSignature,
    String languageCode = 'en',
    PolicySourceSnapshot? sourceSnapshot,
  }) {
    final map = bridgeResult.structuredOutput ?? const <String, dynamic>{};
    final rawConcernsValue = map['concerns'];
    final rawConcerns = rawConcernsValue is List ? rawConcernsValue : const [];
    final rawSummary = (map['summary'] as String?)?.trim() ?? '';
    final rawState = (map['overall_state'] as String?)?.trim().toUpperCase() ?? '';
    final isRawTextFallback =
        map.containsKey('rawText') &&
        (rawState.isEmpty || rawConcernsValue is! List || rawSummary.isEmpty);
    final hasRecognizedState =
        rawState == 'REVIEW_RECOMMENDED' ||
        rawState == 'NO_CONCERN' ||
        rawState == 'INSUFFICIENT_EVIDENCE';
    final hasValidStructure =
        !isRawTextFallback &&
        hasRecognizedState &&
        rawConcernsValue is List &&
        rawSummary.isNotEmpty;

    final findings = <VerifiedFinding>[];

    for (var i = 0; i < rawConcerns.length; i++) {
      final item = rawConcerns[i];
      if (item is! Map) continue;
      final rawMap = item.cast<String, dynamic>();
      final quote =
          (rawMap['quote'] as String?) ??
          (rawMap['exact_excerpt'] as String?) ??
          '';

      var validated = EvidenceValidator.validateFinding(
        rawFinding: {...rawMap, 'exact_excerpt': quote},
        snapshotText: snapshotText,
        validEvidenceIds: {'finding_${i + 1}'},
      );
      var contextSourceText = snapshotText;
      if (validated['status'] != 'SOURCE_MATCHED' &&
          redactedSnapshotText != null) {
        final redactedValidation = EvidenceValidator.validateFinding(
          rawFinding: {...rawMap, 'exact_excerpt': quote},
          snapshotText: redactedSnapshotText,
          validEvidenceIds: {'finding_${i + 1}'},
        );
        if (redactedValidation['status'] == 'SOURCE_MATCHED') {
          validated = redactedValidation;
          contextSourceText = redactedSnapshotText;
        }
      }

      final isSourceMatched = validated['status'] == 'SOURCE_MATCHED';
      final contextWin = isSourceMatched
          ? EvidenceValidator.extractContextWindow(
              quote: quote,
              snapshotText: contextSourceText,
            )
          : null;

      final rawUnknowns =
          (validated['unknowns'] as List?)?.map((e) => e.toString()).toList() ??
          <String>[];
      if (rawUnknowns.isEmpty) {
        rawUnknowns.add(
          'Policy text alone does not prove runtime network transmission frequency.',
        );
      }

      final categoryStr =
          (rawMap['category'] as String?)?.toUpperCase() ?? 'DATA_COLLECTION';
      final severityStr =
          (rawMap['severity'] as String?)?.toUpperCase() ?? 'MEDIUM';

      findings.add(
        VerifiedFinding(
          id: (rawMap['id'] as String?) ?? 'finding_${i + 1}',
          title:
              (rawMap['title'] as String?) ??
              _defaultTitleForCategory(categoryStr),
          category: _parseCategory(categoryStr),
          severity: _parseSeverity(severityStr),
          exactExcerpt: quote.isEmpty
              ? 'No verbatim quote supplied by model.'
              : EvidenceValidator.normalize(quote),
          explanation: (rawMap['explanation'] as String?) ?? 'This clause describes data handling that warrants parent or teacher review.',
          whatPolicySays: isSourceMatched
              ? 'Verbatim match confirmed in captured snapshot (${EvidenceValidator.normalize(quote).length} chars).'
              : 'Model cited a passage that could not be matched verbatim in the captured snapshot.',
          whatAndroidReports: PermissionComparator.standaloneAndroidReportText,
          unknowns: rawUnknowns,
          status: isSourceMatched
              ? EvidenceStatus.sourceMatched
              : EvidenceStatus.unverified,
          contextWindow: contextWin,
        ),
      );
    }

    final hasVerifiedConcerns = findings.any(
      (f) => f.status == EvidenceStatus.sourceMatched,
    );
    final sufficiency = PolicySufficiencyValidator.assess(snapshotText);

    final ReviewOverallState overallState;
    final ReviewDiagnosticKind diagnosticKind;
    final String resolvedSummary;

    if (!sufficiency.isSufficient) {
      overallState = ReviewOverallState.insufficientEvidence;
      diagnosticKind = ReviewDiagnosticKind.insufficientPolicyMaterial;
      resolvedSummary = sufficiency.explanation;
    } else if (!hasValidStructure) {
      overallState = ReviewOverallState.insufficientEvidence;
      diagnosticKind = ReviewDiagnosticKind.failedModelInference;
      resolvedSummary =
          'Model inference returned incomplete or unparseable analysis output, so a reliable review could not be completed.';
    } else if (rawState == 'INSUFFICIENT_EVIDENCE') {
      overallState = ReviewOverallState.insufficientEvidence;
      diagnosticKind = ReviewDiagnosticKind.insufficientPolicyMaterial;
      resolvedSummary = rawSummary;
    } else if (hasVerifiedConcerns &&
        (rawState == 'REVIEW_RECOMMENDED' || findings.isNotEmpty)) {
      overallState = ReviewOverallState.reviewRecommended;
      diagnosticKind = ReviewDiagnosticKind.validated;
      resolvedSummary = rawSummary;
    } else if (rawState == 'NO_CONCERN' &&
        rawConcerns.isEmpty &&
        findings.isEmpty) {
      overallState = ReviewOverallState.noConcern;
      diagnosticKind = ReviewDiagnosticKind.validated;
      resolvedSummary = rawSummary;
    } else {
      overallState = ReviewOverallState.insufficientEvidence;
      diagnosticKind = ReviewDiagnosticKind.failedModelInference;
      resolvedSummary =
          'Model output could not be verified against exact quotes in this snapshot (${findings.length} unverified).';
    }

    final sourceChip = parseInferenceSource(bridgeResult.inferenceSource);

    return PolicyReviewReceipt(
      id: bridgeResult.requestId,
      subjectTitle: subjectTitle,
      sourceLabel: sourceLabel,
      snapshotText: snapshotText,
      snapshotDigest: EvidenceValidator.computeSnapshotDigest(snapshotText),
      createdAt: DateTime.now(),
      overallState: overallState,
      inferenceSource: sourceChip,
      summary: resolvedSummary,
      // Security & trust integrity: never accept untrusted disclaimers from
      // model JSON output; always resolve localized calibrated non-certification copy.
      calibratedDisclaimer: _localizedDisclaimerFor(languageCode),
      findings: findings,
      processSteps: processSteps,
      thoughtSummary: thoughtSummary ?? bridgeResult.thoughtSummary,
      thoughtSignature: thoughtSignature ?? bridgeResult.thoughtSignature,
      diagnosticKind: diagnosticKind,
      sourceSnapshot: sourceSnapshot,
      languageCode: languageCode,
    );
  }

  /// Deterministic on-device clause scanner that extracts verbatim sentences
  /// matching high-signal privacy patterns and validates them through
  /// [EvidenceValidator]. Used for manual local review or offline environments.
  PolicyReviewReceipt buildDeterministicLocalReceipt({
    required String subjectTitle,
    required String sourceLabel,
    required String policyText,
    required InferenceSource source,
    List<String> processSteps = const [],
    String? thoughtSummary,
    String? thoughtSignature,
    String languageCode = 'en',
    ReviewDiagnosticKind? fallbackDiagnosticKind,
    String? failureDetail,
    PolicySourceSnapshot? sourceSnapshot,
  }) {
    final sufficiency = PolicySufficiencyValidator.assess(policyText);
    if (!sufficiency.isSufficient) {
      return PolicyReviewReceipt(
        id: 'local_${DateTime.now().millisecondsSinceEpoch}',
        subjectTitle: subjectTitle,
        sourceLabel: sourceLabel,
        snapshotText: policyText,
        snapshotDigest: EvidenceValidator.computeSnapshotDigest(policyText),
        createdAt: DateTime.now(),
        overallState: ReviewOverallState.insufficientEvidence,
        inferenceSource: source,
        summary: sufficiency.explanation,
        calibratedDisclaimer: _localizedDisclaimerFor(languageCode),
        findings: const [],
        processSteps: processSteps,
        thoughtSummary: thoughtSummary,
        thoughtSignature: thoughtSignature,
        diagnosticKind: ReviewDiagnosticKind.insufficientPolicyMaterial,
        sourceSnapshot: sourceSnapshot,
        languageCode: languageCode,
      );
    }

    final findings = DeterministicClauseScanner.scan(policyText);

    final ReviewOverallState overallState;
    final ReviewDiagnosticKind diagnosticKind;
    if (findings.isNotEmpty) {
      overallState = ReviewOverallState.reviewRecommended;
      diagnosticKind =
          fallbackDiagnosticKind ?? ReviewDiagnosticKind.validated;
    } else if (fallbackDiagnosticKind ==
        ReviewDiagnosticKind.failedModelInference) {
      overallState = ReviewOverallState.insufficientEvidence;
      diagnosticKind = ReviewDiagnosticKind.failedModelInference;
    } else if (fallbackDiagnosticKind ==
        ReviewDiagnosticKind.cloudUnavailableLocalFallback) {
      overallState = ReviewOverallState.insufficientEvidence;
      diagnosticKind = ReviewDiagnosticKind.cloudUnavailableLocalFallback;
    } else {
      overallState = ReviewOverallState.noConcern;
      diagnosticKind = ReviewDiagnosticKind.validated;
    }

    final summaryText = formatDeterministicSummary(
      overallState: overallState,
      findingCount: findings.length,
      fallbackDiagnosticKind: fallbackDiagnosticKind,
      failureDetail: failureDetail,
    );

    return PolicyReviewReceipt(
      id: 'local_${DateTime.now().millisecondsSinceEpoch}',
      subjectTitle: subjectTitle,
      sourceLabel: sourceLabel,
      snapshotText: policyText,
      snapshotDigest: EvidenceValidator.computeSnapshotDigest(policyText),
      createdAt: DateTime.now(),
      overallState: overallState,
      inferenceSource: source,
      summary: summaryText,
      calibratedDisclaimer: _localizedDisclaimerFor(languageCode),
      findings: findings,
      processSteps: processSteps,
      thoughtSummary: thoughtSummary,
      thoughtSignature: thoughtSignature,
      diagnosticKind: diagnosticKind,
      sourceSnapshot: sourceSnapshot,
      languageCode: languageCode,
    );
  }

  PolicyReviewReceipt _buildInsufficientReceipt({
    required String subjectTitle,
    required String sourceLabel,
    required String snapshotText,
    required String reason,
    ReviewDiagnosticKind diagnosticKind =
        ReviewDiagnosticKind.insufficientPolicyMaterial,
    String languageCode = 'en',
    PolicySourceSnapshot? sourceSnapshot,
  }) {
    return PolicyReviewReceipt(
      id: 'insuf_${DateTime.now().millisecondsSinceEpoch}',
      subjectTitle: subjectTitle,
      sourceLabel: sourceLabel,
      snapshotText: snapshotText,
      snapshotDigest: EvidenceValidator.computeSnapshotDigest(snapshotText),
      createdAt: DateTime.now(),
      overallState: ReviewOverallState.insufficientEvidence,
      inferenceSource: InferenceSource.unknown,
      summary: reason,
      calibratedDisclaimer: _localizedDisclaimerFor(languageCode),
      findings: const [],
      diagnosticKind: diagnosticKind,
      sourceSnapshot: sourceSnapshot,
      languageCode: languageCode,
    );
  }

  static String _defaultTitleForCategory(String category) {
    return switch (category) {
      'SHARING' => 'Third-Party Data Sharing Clause',
      'TRACKING' => 'Location or Identifier Tracking Clause',
      'RETENTION' => 'Data Retention & Storage Clause',
      'PARENTAL_CONSENT' => 'Parental Consent & Controls Clause',
      _ => 'Data Collection Clause',
    };
  }

  static FindingCategory _parseCategory(String raw) {
    return switch (raw) {
      'SHARING' => FindingCategory.sharing,
      'TRACKING' => FindingCategory.tracking,
      'RETENTION' => FindingCategory.retention,
      'PARENTAL_CONSENT' => FindingCategory.parentalConsent,
      _ => FindingCategory.dataCollection,
    };
  }

  static FindingSeverity _parseSeverity(String raw) {
    return switch (raw) {
      'HIGH' => FindingSeverity.high,
      'LOW' => FindingSeverity.low,
      _ => FindingSeverity.medium,
    };
  }
}
