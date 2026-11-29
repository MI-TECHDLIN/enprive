import 'package:enprive/core/theme/enprive_theme.dart';
import 'package:enprive/domain/review/review_coordinator.dart';
import 'package:enprive/domain/review/review_models.dart';
import 'package:enprive/l10n/app_localizations.dart';
import 'package:enprive/screens/finding_detail_screen.dart';
import 'package:enprive/screens/review_result_screen.dart';
import 'package:enprive/services/platform/hybrid_ai_bridge.dart';
import 'package:enprive/widgets/enprive_provenance_chip.dart';
import 'package:enprive/widgets/review/ask_app_maker_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _StubHybridBridge extends HybridAiBridge {
  final HybridAnalysisResult Function({
    required String requestId,
    required String task,
    required String text,
    required bool cloudConsent,
    String? requestedMode,
  })? onAnalyse;

  bool shareResult;
  EmailComposeOutcome emailOutcome;
  final List<Map<String, String?>> shareCalls = [];
  final List<Map<String, String?>> emailCalls = [];

  _StubHybridBridge({
    this.onAnalyse,
    this.shareResult = true,
    this.emailOutcome = EmailComposeOutcome.launched,
  });

  @override
  Future<HybridAnalysisResult> analyseText({
    required String requestId,
    required String task,
    required String text,
    required bool cloudConsent,
    String? requestedMode,
    String? sourceSnapshotId,
    String languageCode = 'en',
  }) async {
    if (onAnalyse != null) {
      return onAnalyse!(
        requestId: requestId,
        task: task,
        text: text,
        cloudConsent: cloudConsent,
        requestedMode: requestedMode,
      );
    }
    return HybridAnalysisResult(
      schemaVersion: 1,
      requestId: requestId,
      status: HybridStatus.unavailable,
      inferenceSource: 'UNKNOWN',
      message: 'On-device AI is unavailable on this phone right now.',
    );
  }

  @override
  Future<bool> sharePlainText({
    required String text,
    String? subject,
    String? chooserTitle,
  }) async {
    shareCalls.add({'subject': subject, 'text': text, 'title': chooserTitle});
    return shareResult;
  }

  @override
  Future<EmailComposeOutcome> composeEmail({
    String? to,
    required String subject,
    required String body,
  }) async {
    emailCalls.add({'to': to, 'subject': subject, 'body': body});
    return emailOutcome;
  }
}

PolicyReviewReceipt _makeReceipt({
  bool withFindings = true,
  String email = 'privacy@sunnykids.org',
}) {
  return PolicyReviewReceipt(
    id: 'rcpt_widget_ask_1',
    subjectTitle: 'SunnyKids Reading',
    sourceLabel: 'Pasted policy text',
    snapshotText:
        'SunnyKids Reading Privacy Policy. Contact $email with any questions. '
        'We share device identifiers with third-party advertising partners. '
        'Voice recordings are kept indefinitely to train speech models.',
    snapshotDigest: '1234abcd',
    createdAt: DateTime(2026, 11, 28),
    overallState: withFindings
        ? ReviewOverallState.reviewRecommended
        : ReviewOverallState.noConcern,
    inferenceSource: InferenceSource.offlineDeterministic,
    summary: withFindings
        ? 'Two verified clauses need a closer look.'
        : 'No concerning clauses matched.',
    calibratedDisclaimer: ReviewCoordinator.calibratedDefaultDisclaimer,
    findings: withFindings
        ? const [
            VerifiedFinding(
              id: 'f1',
              title: 'Third-party ad sharing',
              category: FindingCategory.sharing,
              severity: FindingSeverity.high,
              exactExcerpt:
                  'We share device identifiers with third-party advertising partners.',
              explanation: 'Shares identifiers with advertising partners.',
              whatPolicySays: 'Shares identifiers.',
              whatAndroidReports: '',
              unknowns: ['Partner names are not listed.'],
              status: EvidenceStatus.sourceMatched,
            ),
            VerifiedFinding(
              id: 'f2',
              title: 'Voice retention',
              category: FindingCategory.retention,
              severity: FindingSeverity.medium,
              exactExcerpt:
                  'Voice recordings are kept indefinitely to train speech models.',
              explanation: 'Keeps recordings long term.',
              whatPolicySays: 'Keeps recordings.',
              whatAndroidReports: '',
              unknowns: ['Deletion process is not listed.'],
              status: EvidenceStatus.sourceMatched,
            ),
          ]
        : const [],
  );
}

Widget _wrapTestApp({
  required Widget home,
  Locale locale = const Locale('en'),
  ThemeMode themeMode = ThemeMode.light,
  double textScale = 1.0,
}) {
  return MaterialApp(
    locale: locale,
    theme: EnpriveTheme.lightTheme,
    darkTheme: EnpriveTheme.darkTheme,
    themeMode: themeMode,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, child) => MediaQuery(
      data: MediaQuery.of(context).copyWith(
        textScaler: TextScaler.linear(textScale),
        disableAnimations: true,
      ),
      child: child!,
    ),
    home: home,
  );
}

void main() {
  String? lastClipboardText;

  setUp(() {
    lastClipboardText = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, (call) async {
          if (call.method == 'Clipboard.setData') {
            final args = call.arguments as Map?;
            lastClipboardText = args?['text'] as String?;
            return null;
          }
          if (call.method == 'Clipboard.getData') {
            return <String, dynamic>{'text': lastClipboardText ?? ''};
          }
          return null;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null);
  });

  testWidgets(
    'ReviewResultScreen shows Ask the app maker card for verified findings (fresh & saved) and opens editable sheet',
    (tester) async {
      final bridge = _StubHybridBridge();
      final coordinator = ReviewCoordinator(bridge: bridge);
      final receipt = _makeReceipt(withFindings: true);

      await tester.pumpWidget(
        _wrapTestApp(
          home: ReviewResultScreen(
            receipt: receipt,
            coordinator: coordinator,
            isInitiallySaved: true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      final cardFinder = find.byKey(const Key('review_result_ask_maker_card'));
      await tester.scrollUntilVisible(cardFinder, 250);
      expect(cardFinder, findsOneWidget);
      expect(find.text('Ask the app maker'), findsOneWidget);

      await tester.tap(find.byKey(const Key('ask_maker_open_btn')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('ask_app_maker_sheet')), findsOneWidget);
      expect(find.text('Found in the policy text'), findsOneWidget);
      expect(
        find.text(
          'Enprive never sends messages for you. You review and send this yourself.',
        ),
        findsOneWidget,
      );

      final emailField = tester.widget<TextField>(
        find.byKey(const Key('ask_maker_email_field')),
      );
      expect(emailField.controller?.text, 'privacy@sunnykids.org');

      final bodyField = tester.widget<TextField>(
        find.byKey(const Key('ask_maker_body_field')),
      );
      expect(
        bodyField.controller?.text,
        contains(
          'We share device identifiers with third-party advertising partners.',
        ),
      );

      // Copy action writes to clipboard and displays accessible feedback.
      await tester.tap(find.byKey(const Key('ask_maker_copy_btn')));
      await tester.pumpAndSettle();
      expect(lastClipboardText, contains('Privacy questions about SunnyKids Reading'));
      expect(find.text('Message copied to clipboard.'), findsOneWidget);

      // Share action invokes native sharePlainText.
      await tester.tap(find.byKey(const Key('ask_maker_share_btn')));
      await tester.pumpAndSettle();
      expect(bridge.shareCalls.length, 1);
      expect(
        bridge.shareCalls.single['text'],
        contains('We share device identifiers with third-party advertising partners.'),
      );

      // Email action invokes native composeEmail with detected address.
      await tester.tap(find.byKey(const Key('ask_maker_email_btn')));
      await tester.pumpAndSettle();
      expect(bridge.emailCalls.length, 1);
      expect(bridge.emailCalls.single['to'], 'privacy@sunnykids.org');
    },
  );

  testWidgets(
    'ReviewResultScreen hides Ask the app maker card when there are zero verified quotes',
    (tester) async {
      final coordinator = ReviewCoordinator(bridge: _StubHybridBridge());
      final receipt = _makeReceipt(withFindings: false);

      await tester.pumpWidget(
        _wrapTestApp(
          home: ReviewResultScreen(
            receipt: receipt,
            coordinator: coordinator,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('review_result_ask_maker_card')),
        findsNothing,
      );
    },
  );

  testWidgets(
    'AskAppMakerSheet supports manual editing, reset draft, no-email-app fallback, and consented cloud polish',
    (tester) async {
      var cloudCalls = 0;
      final bridge = _StubHybridBridge(
        shareResult: false,
        emailOutcome: EmailComposeOutcome.noEmailApp,
        onAnalyse: ({
          required requestId,
          required task,
          required text,
          required cloudConsent,
          requestedMode,
        }) {
          if (!cloudConsent) {
            return HybridAnalysisResult(
              schemaVersion: 1,
              requestId: requestId,
              status: HybridStatus.unavailable,
              inferenceSource: 'UNKNOWN',
              message: 'On-device AI is unavailable on this phone right now.',
            );
          }
          cloudCalls++;
          return HybridAnalysisResult(
            schemaVersion: 1,
            requestId: requestId,
            status: HybridStatus.success,
            inferenceSource: 'IN_CLOUD',
            structuredOutput: const {
              'questions': [
                {
                  'finding_id': 'f1',
                  'question': 'Cloud polished: Which ad networks receive these IDs?',
                },
              ],
            },
          );
        },
      );
      final coordinator = ReviewCoordinator(bridge: bridge);
      final receipt = _makeReceipt(withFindings: true);

      await tester.pumpWidget(
        _wrapTestApp(
          home: Scaffold(
            body: AskAppMakerSheet(receipt: receipt, coordinator: coordinator),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Edit body -> Reset draft button appears -> Reset restores original.
      final bodyFinder = find.byKey(const Key('ask_maker_body_field'));
      await tester.enterText(bodyFinder, 'My custom edited draft message');
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('ask_maker_reset_btn')), findsOneWidget);

      await tester.tap(find.byKey(const Key('ask_maker_reset_btn')));
      await tester.pumpAndSettle();
      final bodyAfterReset = tester.widget<TextField>(bodyFinder).controller!.text;
      expect(
        bodyAfterReset,
        contains('We share device identifiers with third-party advertising partners.'),
      );

      // No-email-app fallback copies to clipboard and informs the user.
      await tester.tap(find.byKey(const Key('ask_maker_email_btn')));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'No email app was found on this phone. Your message was copied to the clipboard instead.',
        ),
        findsOneWidget,
      );

      // Share unavailable fallback copies to clipboard and informs the user.
      await tester.tap(find.byKey(const Key('ask_maker_share_btn')));
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Could not open the share sheet on this phone. Your message was copied to the clipboard instead.',
        ),
        findsOneWidget,
      );

      // Cloud polish is never automatic until the user confirms CloudConsentSheet.
      expect(cloudCalls, 0);
      final cloudBtn = find.byKey(const Key('ask_maker_cloud_polish_btn'));
      await tester.ensureVisible(cloudBtn);
      await tester.pumpAndSettle();
      await tester.tap(cloudBtn);
      await tester.pumpAndSettle();
      expect(find.text('Polish questions with cloud AI?'), findsOneWidget);

      await tester.tap(find.byKey(const Key('cloud_consent_cloud_btn')));
      await tester.pumpAndSettle();
      expect(cloudCalls, 1);

      final polishedBody = tester.widget<TextField>(bodyFinder).controller!.text;
      expect(
        polishedBody,
        contains('Cloud polished: Which ad networks receive these IDs?'),
      );
      expect(
        polishedBody,
        contains('We share device identifiers with third-party advertising partners.'),
      );
    },
  );

  testWidgets(
    'AskAppMakerSheet renders with zero overflow at 200% text scale, 320dp width, dark mode, and Arabic RTL',
    (tester) async {
      final coordinator = ReviewCoordinator(bridge: _StubHybridBridge());
      final receipt = _makeReceipt(withFindings: true);

      for (final scenario in [
        (locale: const Locale('en'), mode: ThemeMode.light, scale: 2.0),
        (locale: const Locale('en'), mode: ThemeMode.dark, scale: 2.0),
        (locale: const Locale('ar'), mode: ThemeMode.light, scale: 1.5),
      ]) {
        tester.view.physicalSize = const Size(320, 740);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(tester.view.resetPhysicalSize);
        addTearDown(tester.view.resetDevicePixelRatio);

        await tester.pumpWidget(
          _wrapTestApp(
            locale: scenario.locale,
            themeMode: scenario.mode,
            textScale: scenario.scale,
            home: Scaffold(
              body: AskAppMakerSheet(
                receipt: receipt,
                coordinator: coordinator,
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
        expect(find.byKey(const Key('ask_maker_copy_btn')), findsOneWidget);
        expect(find.byKey(const Key('ask_maker_share_btn')), findsOneWidget);
        expect(find.byKey(const Key('ask_maker_email_btn')), findsOneWidget);
      }
    },
  );

  testWidgets(
    'FindingDetailScreen shows Ask the app maker button only for sourceMatched findings',
    (tester) async {
      var tapped = false;
      final sourceFinding = _makeReceipt().findings.first;
      await tester.pumpWidget(
        _wrapTestApp(
          home: FindingDetailScreen(
            finding: sourceFinding,
            index: 0,
            totalCount: 2,
            proofLabel: 'Matched in policy',
            snapshotDigest: '1234abcd',
            onAskDeni: () {},
            onAskAppMaker: () => tapped = true,
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const Key('finding_detail_ask_maker_btn')),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const Key('finding_detail_ask_maker_btn')));
      expect(tapped, isTrue);

      const deviceFinding = VerifiedFinding(
        id: 'dev_1',
        title: 'Camera permission',
        category: FindingCategory.dataCollection,
        severity: FindingSeverity.high,
        exactExcerpt: 'Observed on this phone.',
        explanation: 'Device observation.',
        whatPolicySays: 'Not in policy.',
        whatAndroidReports: 'Allowed.',
        unknowns: [],
        status: EvidenceStatus.deviceObserved,
      );
      await tester.pumpWidget(
        _wrapTestApp(
          home: FindingDetailScreen(
            finding: deviceFinding,
            index: 0,
            totalCount: 1,
            proofLabel: 'Seen on this phone',
            snapshotDigest: '1234abcd',
            onAskDeni: () {},
            onAskAppMaker: () {},
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        find.byKey(const Key('finding_detail_ask_maker_btn')),
        findsNothing,
      );
    },
  );
}
