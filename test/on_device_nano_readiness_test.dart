import 'dart:async';

import 'package:enprive/domain/review/review_coordinator.dart';
import 'package:enprive/domain/review/review_models.dart';
import 'package:enprive/l10n/app_localizations.dart';
import 'package:enprive/l10n/enprive_languages.dart';
import 'package:enprive/screens/settings_screen.dart';
import 'package:enprive/services/platform/companion_bridge.dart';
import 'package:enprive/services/platform/hybrid_ai_bridge.dart';
import 'package:enprive/services/storage/receipt_repository.dart';
import 'package:enprive/widgets/enprive_provenance_chip.dart';
import 'package:enprive/widgets/private_readiness_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

class _RecordedAnalyseCall {
  final String requestId;
  final String task;
  final bool cloudConsent;
  final String? requestedMode;

  const _RecordedAnalyseCall({
    required this.requestId,
    required this.task,
    required this.cloudConsent,
    required this.requestedMode,
  });
}

class _FakeNanoHybridBridge extends HybridAiBridge {
  DeviceCapability capability;
  Future<ModelDownloadStatus> Function()? onDownloadOrCheck;
  Future<HybridAnalysisResult> Function({
    required String requestId,
    required String task,
    required String text,
    required bool cloudConsent,
    String? requestedMode,
    String languageCode,
  })?
  onAnalyse;

  final List<_RecordedAnalyseCall> analyseCalls = [];
  int capabilityCalls = 0;
  int downloadCalls = 0;
  int warmUpCalls = 0;

  _FakeNanoHybridBridge({required this.capability});

  @override
  Future<DeviceCapability> getDeviceCapability() async {
    capabilityCalls++;
    return capability;
  }

  @override
  Future<ModelDownloadStatus> downloadOrCheckModel() async {
    downloadCalls++;
    if (onDownloadOrCheck != null) {
      return onDownloadOrCheck!();
    }
    return capability.modelStatus;
  }

  @override
  Future<bool> warmUpModel() async {
    warmUpCalls++;
    return capability.modelStatus == ModelDownloadStatus.available;
  }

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
    analyseCalls.add(
      _RecordedAnalyseCall(
        requestId: requestId,
        task: task,
        cloudConsent: cloudConsent,
        requestedMode: requestedMode,
      ),
    );
    if (!cloudConsent &&
        requestedMode != null &&
        requestedMode != 'ONLY_ON_DEVICE') {
      return HybridAnalysisResult(
        schemaVersion: 1,
        requestId: requestId,
        status: HybridStatus.unavailable,
        inferenceSource: 'UNKNOWN',
        errorCode: 'CLOUD_CONSENT_REQUIRED',
        message: 'Cloud consent not granted. Analysis restricted to on-device.',
      );
    }
    if (onAnalyse != null) {
      return onAnalyse!(
        requestId: requestId,
        task: task,
        text: text,
        cloudConsent: cloudConsent,
        requestedMode: requestedMode,
        languageCode: languageCode,
      );
    }
    return HybridAnalysisResult(
      schemaVersion: 1,
      requestId: requestId,
      status: HybridStatus.unsupported,
      inferenceSource: 'UNKNOWN',
      errorCode: 'ON_DEVICE_UNSUPPORTED',
      message: 'On-device AI is not supported on this phone.',
    );
  }
}

const String _concisePolicy =
    'We collect your device advertising ID and share it with advertising '
    'partners to measure ad performance. We also keep basic usage logs while '
    'your account remains active. Parents can write to privacy@example.com '
    'to ask for deletion of collected child data.';

void main() {
  group('DeviceCapability and download progress parsing', () {
    test('parses every availability state including progress, model name, and error', () {
      final downloading = DeviceCapability.fromMap({
        'isSupported': true,
        'modelStatus': 'DOWNLOADING',
        'modelCategory': 'PREVIEW',
        'downloadProgressPercent': 40,
        'bytesDownloaded': 4000,
        'bytesToDownload': 10000,
        'apiLevel': 36,
        'userMessage': 'Downloading on-device model (40%).',
      });
      expect(downloading.isSupported, isTrue);
      expect(downloading.modelStatus, ModelDownloadStatus.downloading);
      expect(downloading.downloadProgressPercent, 40);
      expect(downloading.bytesDownloaded, 4000);
      expect(downloading.bytesToDownload, 10000);

      final ready = downloading.applyDownloadEvent(
        ModelDownloadProgressEvent.fromMap({
          'status': 'AVAILABLE',
          'downloadProgressPercent': 100,
          'modelCategory': 'PREVIEW',
          'modelName': 'nano-v4-full',
        }),
      );
      expect(ready.isSupported, isTrue);
      expect(ready.modelStatus, ModelDownloadStatus.available);
      expect(ready.modelName, 'nano-v4-full');
      expect(ready.downloadProgressPercent, 100);

      final errored = DeviceCapability.fromMap({
        'isSupported': false,
        'modelStatus': 'ERROR',
        'modelCategory': 'NONE',
        'errorCode': 'IllegalStateException',
        'apiLevel': 36,
        'userMessage': 'Could not check.',
      });
      expect(errored.isSupported, isFalse);
      expect(errored.modelStatus, ModelDownloadStatus.failed);
      expect(errored.errorCode, 'IllegalStateException');
    });
  });

  group('ReviewCoordinator on-device state machine without hardware', () {
    test('on-device success reports InferenceSource.onDevice and makes zero cloud calls', () async {
      final bridge = _FakeNanoHybridBridge(
        capability: const DeviceCapability(
          isSupported: true,
          modelStatus: ModelDownloadStatus.available,
          modelCategory: 'PREVIEW',
          modelName: 'nano-v4-full',
          apiLevel: 36,
          userMessage: 'Ready',
        ),
      );
      bridge.onAnalyse = ({
        required requestId,
        required task,
        required text,
        required cloudConsent,
        requestedMode,
        languageCode = 'en',
      }) async {
        expect(cloudConsent, isFalse);
        expect(requestedMode, 'ONLY_ON_DEVICE');
        return HybridAnalysisResult(
          schemaVersion: 1,
          requestId: requestId,
          status: HybridStatus.success,
          inferenceSource: 'ON_DEVICE',
          structuredOutput: {
            'overall_state': 'REVIEW_RECOMMENDED',
            'summary': 'Shares advertising ID with ad partners.',
            'concerns': [
              {
                'id': 'finding_1',
                'title': 'Advertising ID sharing',
                'category': 'SHARING',
                'severity': 'HIGH',
                'quote':
                    'We collect your device advertising ID and share it with advertising partners to measure ad performance.',
                'explanation':
                    'The policy says your device advertising ID can be shared with ad partners.',
                'unknowns': ['Which specific ad partners receive the ID.'],
              },
            ],
            'calibratedDisclaimer':
                ReviewCoordinator.calibratedDefaultDisclaimer,
          },
        );
      };

      final coordinator = ReviewCoordinator(bridge: bridge);
      final result = await coordinator.runPolicyReview(
        subjectTitle: 'Example Kids App',
        sourceLabel: 'Pasted text',
        policyText: _concisePolicy,
        cloudConsent: false,
      );

      expect(result.needsCloudConsentOrManual, isFalse);
      expect(result.receipt, isNotNull);
      expect(result.receipt!.inferenceSource, InferenceSource.onDevice);
      expect(result.receipt!.overallState, ReviewOverallState.reviewRecommended);
      expect(result.receipt!.sourceMatchedCount, 1);
      expect(bridge.analyseCalls, hasLength(1));
      expect(bridge.analyseCalls.single.cloudConsent, isFalse);
      expect(bridge.analyseCalls.single.requestedMode, 'ONLY_ON_DEVICE');
    });

    test('download-in-progress and downloadable never silently call cloud and allow deterministic fallback', () async {
      for (final scenario in [
        (
          status: ModelDownloadStatus.downloading,
          code: 'MODEL_DOWNLOADING',
          msg: 'The on-device model is still downloading (40%).',
        ),
        (
          status: ModelDownloadStatus.downloadable,
          code: 'MODEL_DOWNLOADABLE',
          msg:
              'The on-device model is not downloaded yet. Download it in Settings on Wi-Fi, or use the offline scanner.',
        ),
        (
          status: ModelDownloadStatus.unavailable,
          code: 'ON_DEVICE_UNSUPPORTED',
          msg: 'On-device AI is not supported on this phone.',
        ),
        (
          status: ModelDownloadStatus.failed,
          code: 'AICORE_BUSY',
          msg: 'On-device AI is busy right now. Try again in a moment.',
        ),
      ]) {
        final bridge = _FakeNanoHybridBridge(
          capability: DeviceCapability(
            isSupported:
                scenario.status == ModelDownloadStatus.downloading ||
                scenario.status == ModelDownloadStatus.downloadable,
            modelStatus: scenario.status,
            downloadProgressPercent:
                scenario.status == ModelDownloadStatus.downloading ? 40 : null,
            apiLevel: 36,
            userMessage: scenario.msg,
          ),
        );
        bridge.onAnalyse = ({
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
            status: scenario.code == 'AICORE_BUSY'
                ? HybridStatus.busy
                : (scenario.code == 'ON_DEVICE_UNSUPPORTED'
                      ? HybridStatus.unsupported
                      : HybridStatus.unavailable),
            inferenceSource: 'UNKNOWN',
            errorCode: scenario.code,
            message: scenario.msg,
          );
        };

        final coordinator = ReviewCoordinator(bridge: bridge);
        final paused = await coordinator.runPolicyReview(
          subjectTitle: 'Example Kids App',
          sourceLabel: 'Pasted text',
          policyText: _concisePolicy,
          cloudConsent: false,
        );

        expect(
          paused.needsCloudConsentOrManual,
          isTrue,
          reason: 'Expected pause for ${scenario.code}',
        );
        expect(paused.receipt, isNull);
        expect(paused.errorReason, scenario.msg);
        // Zero cloud calls happened while waiting or unsupported.
        expect(
          bridge.analyseCalls.where((c) => c.cloudConsent),
          isEmpty,
          reason: 'Cloud call forbidden without consent for ${scenario.code}',
        );
        expect(
          bridge.analyseCalls.every((c) => c.requestedMode == 'ONLY_ON_DEVICE'),
          isTrue,
        );

        // User chooses the deterministic offline scanner: 0 additional bridge calls.
        final offlineFallback = await coordinator.runPolicyReview(
          subjectTitle: 'Example Kids App',
          sourceLabel: 'Pasted text',
          policyText: _concisePolicy,
          cloudConsent: false,
          forceLocalManualScan: true,
        );
        expect(offlineFallback.needsCloudConsentOrManual, isFalse);
        expect(offlineFallback.receipt, isNotNull);
        expect(
          offlineFallback.receipt!.inferenceSource,
          InferenceSource.offlineDeterministic,
        );
        expect(bridge.analyseCalls, hasLength(1));
      }
    });

    test('on-device timeout pauses honestly without crashing or calling cloud, while user cancel rethrows', () async {
      final bridge = _FakeNanoHybridBridge(
        capability: const DeviceCapability(
          isSupported: true,
          modelStatus: ModelDownloadStatus.available,
          apiLevel: 36,
          userMessage: 'Ready',
        ),
      );
      bridge.onAnalyse = ({
        required requestId,
        required task,
        required text,
        required cloudConsent,
        requestedMode,
        languageCode = 'en',
      }) async {
        throw HybridOperationCancelledException(
          requestId: requestId,
          message: 'On-device AI timed out before completing.',
          isTimeout: true,
        );
      };

      final coordinator = ReviewCoordinator(bridge: bridge);
      final timedOut = await coordinator.runPolicyReview(
        subjectTitle: 'Example Kids App',
        sourceLabel: 'Pasted text',
        policyText: _concisePolicy,
        cloudConsent: false,
      );
      expect(timedOut.needsCloudConsentOrManual, isTrue);
      expect(timedOut.errorReason, 'On-device AI timed out before completing.');
      expect(bridge.analyseCalls.where((c) => c.cloudConsent), isEmpty);

      // User cancel must still propagate immediately.
      bridge.onAnalyse = ({
        required requestId,
        required task,
        required text,
        required cloudConsent,
        requestedMode,
        languageCode = 'en',
      }) async {
        throw HybridOperationCancelledException(
          requestId: requestId,
          message: 'Analysis cancelled by user.',
          isTimeout: false,
        );
      };
      await expectLater(
        coordinator.runPolicyReview(
          subjectTitle: 'Example Kids App',
          sourceLabel: 'Pasted text',
          policyText: _concisePolicy,
          cloudConsent: false,
        ),
        throwsA(
          isA<HybridOperationCancelledException>().having(
            (e) => e.isTimeout,
            'isTimeout',
            isFalse,
          ),
        ),
      );
    });
  });

  group('Settings On-device AI status row widget tests', () {
    Future<void> pumpSettings(
      WidgetTester tester, {
      required _FakeNanoHybridBridge bridge,
      required DeviceCapability? capability,
      Locale locale = const Locale('en'),
      Brightness brightness = Brightness.light,
      double textScale = 1.0,
      bool disableAnimations = true,
      VoidCallback? onRefreshCapability,
    }) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: locale,
          theme: ThemeData(brightness: brightness, useMaterial3: true),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: MediaQueryData(
              size: const Size(360, 800),
              textScaler: TextScaler.linear(textScale),
              disableAnimations: disableAnimations,
            ),
            child: Scaffold(
              body: SettingsScreen(
                bridge: bridge,
                companionBridge: CompanionBridge(),
                capability: capability,
                explanationDepth: ExplanationDepth.balanced,
                currentLocale: locale,
                savedReceiptsCount: 0,
                onExplanationDepthChanged: (_) {},
                onLocaleChanged: (_) {},
                onRefreshCapability: onRefreshCapability ?? () {},
                onClearAllReceipts: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 50));
    }

    testWidgets('displays honest localized text for every availability state and updates live on download progress', (
      WidgetTester tester,
    ) async {
      final l10n = lookupAppLocalizations(const Locale('en'));
      final bridge = _FakeNanoHybridBridge(
        capability: const DeviceCapability(
          isSupported: false,
          modelStatus: ModelDownloadStatus.unavailable,
          apiLevel: 36,
          userMessage: 'Unsupported',
        ),
      );

      // 1. Checking (null capability)
      var refreshCount = 0;
      await pumpSettings(
        tester,
        bridge: bridge,
        capability: null,
        onRefreshCapability: () => refreshCount++,
      );
      expect(find.byKey(const Key('settings_on_device_ai_status_row')), findsOneWidget);
      expect(find.text(l10n.onDeviceAiStatusLabel), findsOneWidget);
      expect(find.text(l10n.onDeviceAiStatusChecking), findsOneWidget);
      expect(find.text(l10n.onDeviceAiStatusExplanation), findsOneWidget);
      expect(refreshCount, 1);

      // Verify TalkBack Semantics label
      final semNode = tester.getSemantics(
        find.byKey(const Key('settings_on_device_ai_status_row')),
      );
      expect(
        semNode.label,
        contains(l10n.onDeviceAiStatusSemantics(l10n.onDeviceAiStatusChecking)),
      );

      // 2. Ready on this phone
      await pumpSettings(
        tester,
        bridge: bridge,
        capability: const DeviceCapability(
          isSupported: true,
          modelStatus: ModelDownloadStatus.available,
          modelCategory: 'PREVIEW',
          apiLevel: 36,
          userMessage: 'Ready',
        ),
      );
      expect(find.text(l10n.onDeviceAiStatusReady), findsOneWidget);
      expect(find.byKey(const Key('settings_on_device_ai_progress_bar')), findsNothing);

      // 3. Downloadable on Wi-Fi
      await pumpSettings(
        tester,
        bridge: bridge,
        capability: const DeviceCapability(
          isSupported: true,
          modelStatus: ModelDownloadStatus.downloadable,
          modelCategory: 'PREVIEW',
          apiLevel: 36,
          userMessage: 'Downloadable',
        ),
      );
      expect(find.text(l10n.onDeviceAiStatusDownloadable), findsOneWidget);

      // 4. Downloading 40% + live stream progress to 85% -> Ready
      await pumpSettings(
        tester,
        bridge: bridge,
        capability: const DeviceCapability(
          isSupported: true,
          modelStatus: ModelDownloadStatus.downloading,
          downloadProgressPercent: 40,
          modelCategory: 'PREVIEW',
          apiLevel: 36,
          userMessage: 'Downloading',
        ),
      );
      expect(
        find.text(l10n.onDeviceAiStatusDownloadingPercent(40)),
        findsOneWidget,
      );
      final bar40 = tester.widget<LinearProgressIndicator>(
        find.byKey(const Key('settings_on_device_ai_progress_bar')),
      );
      expect(bar40.value, closeTo(0.4, 0.001));

      bridge.emitModelDownloadEvent(
        const ModelDownloadProgressEvent(
          status: ModelDownloadStatus.downloading,
          downloadProgressPercent: 85,
          modelCategory: 'PREVIEW',
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(
        find.text(l10n.onDeviceAiStatusDownloadingPercent(85)),
        findsOneWidget,
      );

      bridge.emitModelDownloadEvent(
        const ModelDownloadProgressEvent(
          status: ModelDownloadStatus.available,
          downloadProgressPercent: 100,
          modelCategory: 'PREVIEW',
          modelName: 'nano-v4-full',
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(find.text(l10n.onDeviceAiStatusReady), findsOneWidget);
      expect(find.byKey(const Key('settings_on_device_ai_progress_bar')), findsNothing);

      // 5. Unsupported phone (like emulator-5554)
      await pumpSettings(
        tester,
        bridge: bridge,
        capability: const DeviceCapability(
          isSupported: false,
          modelStatus: ModelDownloadStatus.unavailable,
          modelCategory: 'NONE',
          apiLevel: 36,
          userMessage: 'Unsupported',
        ),
      );
      expect(find.text(l10n.onDeviceAiStatusUnsupported), findsOneWidget);

      // 6. Error state
      await pumpSettings(
        tester,
        bridge: bridge,
        capability: const DeviceCapability(
          isSupported: false,
          modelStatus: ModelDownloadStatus.failed,
          errorCode: 'IllegalStateException',
          apiLevel: 36,
          userMessage: 'Error',
        ),
      );
      expect(find.text(l10n.onDeviceAiStatusError), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('renders cleanly in Arabic RTL, dark mode, and 200% text scale with zero overflow', (
      WidgetTester tester,
    ) async {
      final arL10n = lookupAppLocalizations(const Locale('ar'));
      final bridge = _FakeNanoHybridBridge(
        capability: const DeviceCapability(
          isSupported: true,
          modelStatus: ModelDownloadStatus.downloading,
          downloadProgressPercent: 40,
          apiLevel: 36,
          userMessage: 'Downloading',
        ),
      );

      await pumpSettings(
        tester,
        bridge: bridge,
        capability: bridge.capability,
        locale: const Locale('ar'),
        brightness: Brightness.dark,
        textScale: 2.0,
        disableAnimations: true,
      );

      expect(find.text(arL10n.onDeviceAiStatusLabel), findsOneWidget);
      expect(
        find.text(arL10n.onDeviceAiStatusDownloadingPercent(40)),
        findsOneWidget,
      );
      expect(find.text(arL10n.onDeviceAiStatusExplanation), findsOneWidget);
      expect(
        Directionality.of(
          tester.element(find.byKey(const Key('settings_on_device_ai_status_row'))),
        ),
        TextDirection.rtl,
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('PrivateReadinessSheet shows live download percentage and warms up once available', (
      WidgetTester tester,
    ) async {
      final l10n = lookupAppLocalizations(const Locale('en'));
      final completer = Completer<ModelDownloadStatus>();
      final bridge = _FakeNanoHybridBridge(
        capability: const DeviceCapability(
          isSupported: true,
          modelStatus: ModelDownloadStatus.downloadable,
          apiLevel: 36,
          userMessage: 'Downloadable',
        ),
      );
      bridge.onDownloadOrCheck = () => completer.future;

      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(360, 800),
              disableAnimations: true,
            ),
            child: Scaffold(
              body: PrivateReadinessSheet(
                bridge: bridge,
                initialCapability: bridge.capability,
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      bridge.emitModelDownloadEvent(
        const ModelDownloadProgressEvent(
          status: ModelDownloadStatus.downloading,
          downloadProgressPercent: 40,
        ),
      );
      await tester.pump();
      await tester.pump();
      expect(
        find.text(l10n.onDeviceAiStatusDownloadingPercent(40)),
        findsOneWidget,
      );
      expect(
        find.byKey(const Key('readiness_sheet_progress_bar')),
        findsOneWidget,
      );

      bridge.capability = const DeviceCapability(
        isSupported: true,
        modelStatus: ModelDownloadStatus.available,
        modelCategory: 'PREVIEW',
        modelName: 'nano-v4-full',
        apiLevel: 36,
        userMessage: 'Ready',
      );
      completer.complete(ModelDownloadStatus.available);
      await tester.pumpAndSettle();

      expect(bridge.warmUpCalls, 1);
      expect(find.text(l10n.geminiNanoReadyMsg), findsOneWidget);
      expect(tester.takeException(), isNull);
    });

    testWidgets('EnpriveProvenanceChip labels on-device, cloud, and offline honestly', (
      WidgetTester tester,
    ) async {
      final l10n = lookupAppLocalizations(const Locale('en'));
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const Scaffold(
            body: Column(
              children: [
                EnpriveProvenanceChip(source: InferenceSource.onDevice),
                EnpriveProvenanceChip(source: InferenceSource.inCloud),
                EnpriveProvenanceChip(
                  source: InferenceSource.offlineDeterministic,
                ),
              ],
            ),
          ),
        ),
      );
      await tester.pump();
      expect(find.text(l10n.chipOnDevice), findsOneWidget);
      expect(find.text(l10n.chipInCloud), findsOneWidget);
      expect(find.text(l10n.chipOfflineDeterministic), findsOneWidget);
    });

    test('all 12 locales provide non-empty, em-dash-free On-device AI status strings', () {
      for (final lang in kEnpriveLanguages) {
        final l10n = lookupAppLocalizations(lang.locale);
        final values = [
          l10n.onDeviceAiStatusLabel,
          l10n.onDeviceAiStatusChecking,
          l10n.onDeviceAiStatusReady,
          l10n.onDeviceAiStatusDownloadable,
          l10n.onDeviceAiStatusDownloading,
          l10n.onDeviceAiStatusDownloadingPercent(40),
          l10n.onDeviceAiStatusUnsupported,
          l10n.onDeviceAiStatusError,
          l10n.onDeviceAiStatusExplanation,
          l10n.onDeviceAiStatusSemantics(l10n.onDeviceAiStatusReady),
        ];
        for (final v in values) {
          expect(v.trim(), isNotEmpty, reason: 'Empty string for ${lang.code}');
          expect(
            v.contains('\u2014'),
            isFalse,
            reason: 'Em dash found for ${lang.code}: $v',
          );
        }
      }
    });
  });
}
