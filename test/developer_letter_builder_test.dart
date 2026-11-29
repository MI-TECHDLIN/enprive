import 'package:enprive/domain/permissions/permission_comparator.dart';
import 'package:enprive/domain/review/developer_letter_builder.dart';
import 'package:enprive/domain/review/review_coordinator.dart';
import 'package:enprive/domain/review/review_models.dart';
import 'package:enprive/services/platform/hybrid_ai_bridge.dart';
import 'package:enprive/widgets/enprive_provenance_chip.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeHybridAiBridge extends HybridAiBridge {
  final Future<HybridAnalysisResult> Function({
    required String requestId,
    required String task,
    required String text,
    required bool cloudConsent,
    String? requestedMode,
    String languageCode,
  }) onAnalyse;

  int callCount = 0;
  String? lastTask;
  String? lastText;
  bool? lastCloudConsent;
  String? lastRequestedMode;

  _FakeHybridAiBridge(this.onAnalyse);

  @override
  Future<HybridAnalysisResult> analyseText({
    required String requestId,
    required String task,
    required String text,
    required bool cloudConsent,
    String? requestedMode,
    String? sourceSnapshotId,
    String languageCode = 'en',
  }) {
    callCount++;
    lastTask = task;
    lastText = text;
    lastCloudConsent = cloudConsent;
    lastRequestedMode = requestedMode;
    return onAnalyse(
      requestId: requestId,
      task: task,
      text: text,
      cloudConsent: cloudConsent,
      requestedMode: requestedMode,
      languageCode: languageCode,
    );
  }
}

PolicyReviewReceipt _buildSampleReceipt({
  bool includePermissionReport = true,
  String? snapshotTextOverride,
}) {
  final snapshot = snapshotTextOverride ??
      'KidsLearn Privacy Policy. Contact hello@kidslearn.app or '
          'privacy@kidslearn.app for deletion requests. Example: '
          'test@example.com. '
          'We share advertising identifiers with third-party advertising '
          'partners to personalize promotions. '
          'Our app collects precise GPS location coordinates even in the '
          'background. '
          'Voice audio recordings are retained indefinitely to train speech '
          'models.';

  final permReport = includePermissionReport
      ? PermissionComparator.compare(
          snapshot: const AppPermissionSnapshot(
            packageName: 'com.kidslearn.studyapp',
            appName: 'KidsLearn',
            requestedPermissions: [
              'android.permission.ACCESS_FINE_LOCATION',
              'android.permission.CAMERA',
              'com.google.android.gms.permission.AD_ID',
            ],
            grantedPermissions: [
              'android.permission.ACCESS_FINE_LOCATION',
              'android.permission.CAMERA',
            ],
          ),
          policyText: snapshot,
        )
      : null;

  return PolicyReviewReceipt(
    id: 'rcpt_ask_1',
    subjectTitle: 'KidsLearn',
    sourceLabel: 'Pasted policy text',
    snapshotText: snapshot,
    snapshotDigest: 'abc12345',
    createdAt: DateTime(2026, 11, 28),
    overallState: ReviewOverallState.reviewRecommended,
    inferenceSource: InferenceSource.offlineDeterministic,
    summary: 'Three verified policy clauses need review.',
    calibratedDisclaimer: ReviewCoordinator.calibratedDefaultDisclaimer,
    findings: const [
      VerifiedFinding(
        id: 'f_low',
        title: 'General device details',
        category: FindingCategory.dataCollection,
        severity: FindingSeverity.low,
        exactExcerpt: 'Contact hello@kidslearn.app or privacy@kidslearn.app',
        explanation: 'Low severity note.',
        whatPolicySays: 'Policy lists contact emails.',
        whatAndroidReports: '',
        unknowns: ['Response times are not listed.'],
        status: EvidenceStatus.sourceMatched,
      ),
      VerifiedFinding(
        id: 'f_sharing',
        title: 'Third-party advertising sharing',
        category: FindingCategory.sharing,
        severity: FindingSeverity.high,
        exactExcerpt:
            'We share advertising identifiers with third-party advertising partners to personalize promotions.',
        explanation: 'Shares ad IDs with outside partners.',
        whatPolicySays: 'Shares ad IDs with partners.',
        whatAndroidReports: '',
        unknowns: ['Partner names are not listed.'],
        status: EvidenceStatus.sourceMatched,
      ),
      VerifiedFinding(
        id: 'f_location',
        title: 'Background GPS location tracking',
        category: FindingCategory.tracking,
        severity: FindingSeverity.high,
        exactExcerpt:
            'Our app collects precise GPS location coordinates even in the background.',
        explanation: 'Collects background GPS.',
        whatPolicySays: 'Collects background GPS.',
        whatAndroidReports: '',
        unknowns: ['Retention period is not specified.'],
        status: EvidenceStatus.sourceMatched,
      ),
      VerifiedFinding(
        id: 'f_voice',
        title: 'Retains voice recordings indefinitely',
        category: FindingCategory.retention,
        severity: FindingSeverity.medium,
        exactExcerpt:
            'Voice audio recordings are retained indefinitely to train speech models.',
        explanation: 'Keeps voice audio for model training.',
        whatPolicySays: 'Keeps voice recordings.',
        whatAndroidReports: '',
        unknowns: ['Parent deletion flow is not specified.'],
        status: EvidenceStatus.sourceMatched,
      ),
      VerifiedFinding(
        id: 'f_unverified',
        title: 'Hallucinated claim',
        category: FindingCategory.sharing,
        severity: FindingSeverity.high,
        exactExcerpt: 'INVENTED QUOTE THAT NEVER MATCHED THE POLICY',
        explanation: 'Should never be quoted.',
        whatPolicySays: 'Not verified.',
        whatAndroidReports: '',
        unknowns: [],
        status: EvidenceStatus.unverified,
      ),
      VerifiedFinding(
        id: 'f_device_only',
        title: 'Undisclosed camera permission',
        category: FindingCategory.dataCollection,
        severity: FindingSeverity.high,
        exactExcerpt:
            'Android reports Camera permission requested on this phone.',
        explanation: 'Observed on device only.',
        whatPolicySays: 'Not found in policy.',
        whatAndroidReports: 'Camera is granted.',
        unknowns: [],
        status: EvidenceStatus.deviceObserved,
      ),
    ],
    permissionReport: permReport,
  );
}

void main() {
  group('DeveloperContactExtractor', () {
    test('ranks privacy/DPO emails above generic contacts and ignores RFC 2606 examples', () {
      const text = '''
      Demo: privacy@example.com, dpo@sub.example.org, info@foo.invalid.
      General inquiries: hello@acme-kids.io.
      Support: support@acme-kids.io.
      Data requests: privacy@acme-kids.io.
      ''';

      final candidates = DeveloperContactExtractor.extractCandidateEmails(text);
      expect(candidates, [
        'privacy@acme-kids.io',
        'support@acme-kids.io',
        'hello@acme-kids.io',
      ]);
      expect(
        DeveloperContactExtractor.extractBestEmail(text),
        'privacy@acme-kids.io',
      );
    });

    test('returns null when only RFC 2606 example emails or no emails exist', () {
      expect(
        DeveloperContactExtractor.extractBestEmail(
          'Contact privacy@example.com or legal@example.org or help@example.edu.',
        ),
        isNull,
      );
      expect(
        DeveloperContactExtractor.extractBestEmail('No email listed here.'),
        isNull,
      );
    });
  });

  group('DeveloperLetterBuilder', () {
    test('builds offline draft using ONLY verified sourceMatched quotes and separates local phone permission question', () {
      final receipt = _buildSampleReceipt(includePermissionReport: true);
      final draft = DeveloperLetterBuilder.buildDeterministic(receipt: receipt);

      expect(draft.inferenceSource, InferenceSource.offlineDeterministic);
      expect(draft.detectedEmail, 'privacy@kidslearn.app');
      expect(draft.subject, 'Privacy questions about KidsLearn');
      expect(draft.verifiedQuoteCount, 4);

      // High severity findings come first.
      expect(draft.questions[0].findingId, 'f_sharing');
      expect(draft.questions[1].findingId, 'f_location');
      expect(draft.questions[2].findingId, 'f_voice');
      expect(draft.questions[3].findingId, 'f_low');

      // Exact verbatim quotes are included; unverified & deviceObserved quotes are NOT quoted as policy text.
      expect(
        draft.body,
        contains(
          'Your policy says: "We share advertising identifiers with third-party advertising partners to personalize promotions."',
        ),
      );
      expect(
        draft.body,
        contains(
          'Your policy says: "Our app collects precise GPS location coordinates even in the background."',
        ),
      );
      expect(
        draft.body,
        isNot(contains('INVENTED QUOTE THAT NEVER MATCHED THE POLICY')),
      );
      expect(
        draft.body,
        isNot(
          contains(
            'Your policy says: "Android reports Camera permission requested on this phone."',
          ),
        ),
      );

      // Local phone permission question is clearly labelled separately.
      expect(draft.hasPhonePermissionNote, isTrue);
      expect(
        draft.body,
        contains(
          'Phone permission question (seen on this phone, not in the policy text)',
        ),
      );
      expect(draft.body, contains('Camera'));
      expect(draft.body, isNot(contains('\u2014')));
    });

    test('focusFinding scopes draft to 1 verified finding and rejects unverified or deviceObserved findings', () {
      final receipt = _buildSampleReceipt(includePermissionReport: true);
      final verified = receipt.findings.firstWhere((f) => f.id == 'f_voice');
      final unverified = receipt.findings.firstWhere(
        (f) => f.id == 'f_unverified',
      );
      final deviceOnly = receipt.findings.firstWhere(
        (f) => f.id == 'f_device_only',
      );

      final singleDraft = DeveloperLetterBuilder.buildDeterministic(
        receipt: receipt,
        focusFinding: verified,
      );
      expect(singleDraft.verifiedQuoteCount, 1);
      expect(singleDraft.questions.single.findingId, 'f_voice');
      expect(singleDraft.hasPhonePermissionNote, isFalse);

      expect(
        DeveloperLetterBuilder.selectSourceMatchedFindings(
          receipt,
          focusFinding: unverified,
        ),
        isEmpty,
      );
      expect(
        DeveloperLetterBuilder.selectSourceMatchedFindings(
          receipt,
          focusFinding: deviceOnly,
        ),
        isEmpty,
      );
    });

    test('prompt payload strictly excludes packageName, Android permissions, and unverified findings', () {
      final receipt = _buildSampleReceipt(includePermissionReport: true);
      final payload = DeveloperLetterBuilder.buildPromptPayload(receipt);

      expect(payload, contains('finding_id: f_sharing'));
      expect(payload, contains('finding_id: f_location'));
      expect(payload, isNot(contains('f_unverified')));
      expect(payload, isNot(contains('f_device_only')));
      expect(payload, isNot(contains('com.kidslearn.studyapp')));
      expect(payload, isNot(contains('ACCESS_FINE_LOCATION')));
      expect(payload, isNot(contains('CAMERA')));
    });

    test('validateAndMergeModelOutput locks verbatim quotes in Dart, drops invented IDs and certification claims', () {
      final receipt = _buildSampleReceipt(includePermissionReport: true);
      final merged = DeveloperLetterBuilder.validateAndMergeModelOutput(
        structuredOutput: {
          'questions': [
            {
              'finding_id': 'f_sharing',
              'question':
                  'Which advertising partners get these IDs, and can we disable ads for children?',
              'verbatim_quote': 'MODEL TRIED TO ALTER THIS QUOTE',
            },
            {
              'finding_id': 'f_location',
              'question': 'This app is certified safe for children — right?',
            },
            {
              'finding_id': 'invented_id_99',
              'question': 'Should be dropped completely.',
            },
          ],
        },
        receipt: receipt,
        inferenceSource: InferenceSource.onDevice,
      );

      expect(merged.inferenceSource, InferenceSource.onDevice);
      expect(merged.verifiedQuoteCount, 4);
      // Accepted polished question for f_sharing
      expect(
        merged.questions[0].question,
        'Which advertising partners get these IDs, and can we disable ads for children?',
      );
      // Verbatim quote stayed 100% immutable from VerifiedFinding!
      expect(
        merged.questions[0].verbatimQuote,
        'We share advertising identifiers with third-party advertising partners to personalize promotions.',
      );
      expect(merged.body, isNot(contains('MODEL TRIED TO ALTER THIS QUOTE')));
      expect(merged.body, isNot(contains('certified safe')));
      expect(merged.body, isNot(contains('Should be dropped completely')));
      // f_location fell back to deterministic question
      expect(
        merged.questions[1].question,
        contains('location access is turned off'),
      );
      // Local phone permission note still appended on-device
      expect(merged.hasPhonePermissionNote, isTrue);
    });
  });

  group('ReviewCoordinator.generateDeveloperLetter hybrid contract', () {
    test('uses ONLY_ON_DEVICE when Gemini Nano succeeds without cloud consent', () async {
      final receipt = _buildSampleReceipt(includePermissionReport: true);
      final bridge = _FakeHybridAiBridge(({
        required requestId,
        required task,
        required text,
        required cloudConsent,
        requestedMode,
        languageCode = 'en',
      }) async {
        expect(task, 'draft_developer_questions');
        expect(cloudConsent, isFalse);
        expect(requestedMode, 'ONLY_ON_DEVICE');
        expect(text, isNot(contains('com.kidslearn.studyapp')));
        return HybridAnalysisResult(
          schemaVersion: 1,
          requestId: requestId,
          status: HybridStatus.success,
          inferenceSource: 'ON_DEVICE',
          structuredOutput: const {
            'questions': [
              {
                'finding_id': 'f_sharing',
                'question': 'Which third-party ad partners receive data, and can parents opt out?',
              },
            ],
          },
        );
      });

      final coordinator = ReviewCoordinator(bridge: bridge);
      final draft = await coordinator.generateDeveloperLetter(
        receipt: receipt,
        cloudConsent: false,
      );

      expect(bridge.callCount, 1);
      expect(draft.inferenceSource, InferenceSource.onDevice);
      expect(
        draft.body,
        contains('Which third-party ad partners receive data, and can parents opt out?'),
      );
      expect(draft.canPolishWithCloud, isFalse);
    });

    test('falls back cleanly offline when on-device AI is unavailable and redacts PII from optional cloud payload', () async {
      final receipt = _buildSampleReceipt(includePermissionReport: true);
      final bridge = _FakeHybridAiBridge(({
        required requestId,
        required task,
        required text,
        required cloudConsent,
        requestedMode,
        languageCode = 'en',
      }) async {
        return HybridAnalysisResult(
          schemaVersion: 1,
          requestId: requestId,
          status: HybridStatus.unavailable,
          inferenceSource: 'UNKNOWN',
          message: 'On-device AI is unavailable on this phone right now.',
        );
      });

      final coordinator = ReviewCoordinator(bridge: bridge);
      final draft = await coordinator.generateDeveloperLetter(
        receipt: receipt,
        cloudConsent: false,
      );

      expect(bridge.callCount, 1);
      expect(bridge.lastCloudConsent, isFalse);
      expect(bridge.lastRequestedMode, 'ONLY_ON_DEVICE');
      expect(draft.inferenceSource, InferenceSource.offlineDeterministic);
      expect(draft.canPolishWithCloud, isTrue);
      // Redacted cloud payload masks emails and excludes package/permissions.
      expect(draft.redactedCloudPayload, isNotNull);
      expect(draft.redactedCloudPayload, isNot(contains('privacy@kidslearn.app')));
      expect(draft.redactedCloudPayload, contains('[EMAIL]'));
      expect(draft.redactedCloudPayload, isNot(contains('com.kidslearn.studyapp')));
      expect(draft.redactedCloudPayload, isNot(contains('CAMERA')));
      // Local email extraction still works on-device!
      expect(draft.detectedEmail, 'privacy@kidslearn.app');
    });

    test('sends exact redacted payload once on consented cloud polish and falls back without retry on error', () async {
      final receipt = _buildSampleReceipt(includePermissionReport: true);
      final bridge = _FakeHybridAiBridge(({
        required requestId,
        required task,
        required text,
        required cloudConsent,
        requestedMode,
        languageCode = 'en',
      }) async {
        expect(task, 'draft_developer_questions');
        expect(cloudConsent, isTrue);
        expect(requestedMode, 'ONLY_IN_CLOUD');
        expect(text, isNot(contains('privacy@kidslearn.app')));
        return HybridAnalysisResult(
          schemaVersion: 1,
          requestId: requestId,
          status: HybridStatus.failed,
          inferenceSource: 'UNKNOWN',
          errorCode: 'UNAVAILABLE',
          message: 'Cloud busy',
        );
      });

      final coordinator = ReviewCoordinator(bridge: bridge);
      final draft = await coordinator.generateDeveloperLetter(
        receipt: receipt,
        cloudConsent: true,
      );

      expect(bridge.callCount, 1); // Zero automatic retries
      expect(draft.inferenceSource, InferenceSource.offlineDeterministic);
      expect(draft.fallbackNote, isNotNull);
      expect(draft.verifiedQuoteCount, 4);
    });
  });
}
