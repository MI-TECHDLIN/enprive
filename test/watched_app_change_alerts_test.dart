import 'package:enprive/domain/permissions/permission_comparator.dart';
import 'package:enprive/domain/permissions/watched_app_change_detector.dart';
import 'package:enprive/domain/review/review_models.dart';
import 'package:enprive/l10n/app_localizations.dart';
import 'package:enprive/main.dart';
import 'package:enprive/screens/settings_screen.dart';
import 'package:enprive/services/platform/companion_bridge.dart';
import 'package:enprive/services/platform/hybrid_ai_bridge.dart';
import 'package:enprive/services/storage/receipt_repository.dart';
import 'package:enprive/widgets/enprive_provenance_chip.dart';
import 'package:enprive/widgets/m3e/enprive_receipt_card.dart';
import 'package:enprive/widgets/permissions/permission_change_banner.dart';
import 'package:enprive/widgets/permissions/what_changed_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeWatchedHybridBridge extends HybridAiBridge {
  final Map<String, AppPermissionSnapshot> snapshotsByPackage;
  final List<Map<String, dynamic>> syncCalls = [];
  final List<String?> cancelCalls = [];

  _FakeWatchedHybridBridge({required this.snapshotsByPackage});

  @override
  Future<DeviceCapability> getDeviceCapability() async =>
      const DeviceCapability(
        isSupported: false,
        apiLevel: 35,
        modelStatus: ModelDownloadStatus.unavailable,
        userMessage: 'Test device',
      );

  @override
  Future<AppPermissionSnapshot?> inspectAppSnapshot(String packageName) async {
    return snapshotsByPackage[packageName];
  }

  @override
  Future<bool> syncWatchedApps({
    required bool enabled,
    required List<Map<String, dynamic>> baselines,
    Map<String, String>? templates,
  }) async {
    syncCalls.add({
      'enabled': enabled,
      'baselines': baselines,
      'templates': templates,
    });
    return true;
  }

  @override
  Future<bool> cancelWatchedAppNotification({String? packageName}) async {
    cancelCalls.add(packageName);
    return true;
  }

  @override
  Future<NotificationPermissionStatus> getNotificationPermissionStatus() async {
    return const NotificationPermissionStatus(
      granted: false,
      requiresRuntimePermission: false,
      canPost: false,
    );
  }

  @override
  Future<String?> getInitialChangeAlertPackage() async => null;

  @override
  Future<IncomingIntentPayload?> getInitialIncomingPayload() async => null;
}

PolicyReviewReceipt _makeAppReceipt({
  required String id,
  required String packageName,
  required String appName,
  List<String> requested = const [],
  List<String> granted = const [],
  String? versionName = '1.0',
  int? versionCode = 1,
  String snapshotText = '',
}) {
  final snap = AppPermissionSnapshot(
    packageName: packageName,
    appName: appName,
    requestedPermissions: requested,
    grantedPermissions: granted,
    versionName: versionName,
    versionCode: versionCode,
  );
  final report = PermissionComparator.inspectPermissionsOnly(snapshot: snap);
  return PolicyReviewReceipt(
    id: id,
    subjectTitle: appName,
    sourceLabel: 'Installed app on this phone',
    snapshotText: snapshotText,
    snapshotDigest: '',
    createdAt: DateTime(2026, 11, 28, 10, 0),
    overallState: ReviewOverallState.noConcern,
    inferenceSource: InferenceSource.offlineDeterministic,
    summary: 'Checked permissions for $appName.',
    calibratedDisclaimer:
        'No concern identified in the reviewed evidence. This is not a safety certification.',
    findings: const [],
    permissionReport: report,
  );
}

void main() {
  group('WatchedAppChangeDetector diff logic', () {
    test('curated sensitive spec list contains exactly 26 permissions', () {
      expect(WatchedAppChangeDetector.sensitiveSpecs.length, 26);
      expect(
        WatchedAppChangeDetector.isSensitivePermission(
          'android.permission.ACCESS_FINE_LOCATION',
        ),
        isTrue,
      );
      expect(
        WatchedAppChangeDetector.isSensitivePermission(
          'android.permission.INTERNET',
        ),
        isFalse,
      );
      expect(
        WatchedAppChangeDetector.isSensitivePermission(
          'android.permission.WAKE_LOCK',
        ),
        isFalse,
      );
    });

    test('detects newly requested sensitive permission while ignoring routine manifest permissions', () {
      final baseline = WatchedAppBaseline(
        packageName: 'com.enprive.testtarget.calmmath',
        appName: 'CalmMath',
        receiptId: 'rec_1',
        baselineCapturedAtMs: DateTime(2026, 11, 28).millisecondsSinceEpoch,
        versionName: '1.0',
        versionCode: 1,
        requestedSensitivePermissions: const [],
        grantedSensitivePermissions: const [],
      );

      final current = const AppPermissionSnapshot(
        packageName: 'com.enprive.testtarget.calmmath',
        appName: 'CalmMath',
        versionName: '1.1',
        versionCode: 2,
        requestedPermissions: [
          'android.permission.INTERNET',
          'android.permission.VIBRATE',
          'android.permission.ACCESS_FINE_LOCATION',
        ],
        grantedPermissions: ['android.permission.INTERNET'],
      );

      final diff = WatchedAppChangeDetector.evaluate(
        baseline: baseline,
        currentSnapshot: current,
      );

      expect(diff.hasReportableChange, isTrue);
      expect(diff.versionChanged, isTrue);
      expect(diff.versionChangedOnly, isFalse);
      expect(diff.newlyRequested.length, 1);
      expect(
        diff.newlyRequested.first.androidPermission,
        'android.permission.ACCESS_FINE_LOCATION',
      );
      expect(diff.newlyRequested.first.friendlyName, 'Precise location');
      expect(diff.newlyRequested.first.wasRequested, isFalse);
      expect(diff.newlyRequested.first.nowRequested, isTrue);
      expect(diff.newlyRequested.first.nowGranted, isFalse);
      expect(diff.newlyGranted, isEmpty);
      expect(diff.removedPermissions, isEmpty);
      expect(diff.formattedOldVersion, 'v1.0');
      expect(diff.formattedNewVersion, 'v1.1');
    });

    test('detects newly granted sensitive permission when previously requested and denied', () {
      final baseline = WatchedAppBaseline(
        packageName: 'com.example.kidsdraw',
        appName: 'KidsDraw',
        receiptId: 'rec_2',
        baselineCapturedAtMs: DateTime(2026, 11, 28).millisecondsSinceEpoch,
        versionName: '2.0',
        versionCode: 20,
        requestedSensitivePermissions: const ['android.permission.CAMERA'],
        grantedSensitivePermissions: const [],
      );

      final current = const AppPermissionSnapshot(
        packageName: 'com.example.kidsdraw',
        appName: 'KidsDraw',
        versionName: '2.0',
        versionCode: 20,
        requestedPermissions: ['android.permission.CAMERA'],
        grantedPermissions: ['android.permission.CAMERA'],
      );

      final diff = WatchedAppChangeDetector.evaluate(
        baseline: baseline,
        currentSnapshot: current,
      );

      expect(diff.hasReportableChange, isTrue);
      expect(diff.newlyRequested, isEmpty);
      expect(diff.newlyGranted.length, 1);
      expect(diff.newlyGranted.first.friendlyName, 'Camera');
      expect(diff.newlyGranted.first.wasRequested, isTrue);
      expect(diff.newlyGranted.first.wasGranted, isFalse);
      expect(diff.newlyGranted.first.nowGranted, isTrue);
      expect(diff.newlyGranted.first.isNewlyGranted, isTrue);
    });

    test('removed permission alone is recorded for context without triggering reportable alert', () {
      final baseline = WatchedAppBaseline(
        packageName: 'com.example.reader',
        appName: 'QuietReader',
        receiptId: 'rec_3',
        baselineCapturedAtMs: DateTime(2026, 11, 28).millisecondsSinceEpoch,
        versionName: '1.0',
        versionCode: 1,
        requestedSensitivePermissions: const ['android.permission.RECORD_AUDIO'],
        grantedSensitivePermissions: const [],
      );

      final current = const AppPermissionSnapshot(
        packageName: 'com.example.reader',
        appName: 'QuietReader',
        versionName: '1.1',
        versionCode: 2,
        requestedPermissions: [],
        grantedPermissions: [],
      );

      final diff = WatchedAppChangeDetector.evaluate(
        baseline: baseline,
        currentSnapshot: current,
      );

      expect(diff.hasReportableChange, isFalse);
      expect(diff.newlyRequested, isEmpty);
      expect(diff.newlyGranted, isEmpty);
      expect(diff.removedPermissions.length, 1);
      expect(diff.removedPermissions.first.friendlyName, 'Microphone');
      expect(diff.removedPermissions.first.isRemoved, isTrue);
    });

    test('unchanged permissions and version produces no alert', () {
      final baseline = WatchedAppBaseline(
        packageName: 'com.example.piano',
        appName: 'LittlePiano',
        receiptId: 'rec_4',
        baselineCapturedAtMs: DateTime(2026, 11, 28).millisecondsSinceEpoch,
        versionName: '3.0',
        versionCode: 30,
        requestedSensitivePermissions: const ['android.permission.RECORD_AUDIO'],
        grantedSensitivePermissions: const ['android.permission.RECORD_AUDIO'],
      );

      final current = const AppPermissionSnapshot(
        packageName: 'com.example.piano',
        appName: 'LittlePiano',
        versionName: '3.0',
        versionCode: 30,
        requestedPermissions: [
          'android.permission.RECORD_AUDIO',
          'android.permission.WAKE_LOCK',
        ],
        grantedPermissions: [
          'android.permission.RECORD_AUDIO',
          'android.permission.WAKE_LOCK',
        ],
      );

      final diff = WatchedAppChangeDetector.evaluate(
        baseline: baseline,
        currentSnapshot: current,
      );

      expect(diff.hasReportableChange, isFalse);
      expect(diff.versionChanged, isFalse);
      expect(diff.versionChangedOnly, isFalse);
    });

    test('version change only with identical sensitive permissions triggers silent versionChangedOnly', () {
      final baseline = WatchedAppBaseline(
        packageName: 'com.example.math',
        appName: 'MathPlay',
        receiptId: 'rec_5',
        baselineCapturedAtMs: DateTime(2026, 11, 28).millisecondsSinceEpoch,
        versionName: '1.0',
        versionCode: 1,
        requestedSensitivePermissions: const [],
        grantedSensitivePermissions: const [],
      );

      final current = const AppPermissionSnapshot(
        packageName: 'com.example.math',
        appName: 'MathPlay',
        versionName: '1.0.1',
        versionCode: 2,
        requestedPermissions: ['android.permission.INTERNET'],
        grantedPermissions: ['android.permission.INTERNET'],
      );

      final diff = WatchedAppChangeDetector.evaluate(
        baseline: baseline,
        currentSnapshot: current,
      );

      expect(diff.hasReportableChange, isFalse);
      expect(diff.versionChanged, isTrue);
      expect(diff.versionChangedOnly, isTrue);

      final silentlyUpdated = baseline.withUpdatedVersionOnly(
        versionName: current.versionName,
        versionCode: current.versionCode,
      );
      expect(silentlyUpdated.versionName, '1.0.1');
      expect(silentlyUpdated.versionCode, 2);
      expect(silentlyUpdated.baselineCapturedAtMs, baseline.baselineCapturedAtMs);
    });

    test('Mark as seen updates baseline and clears reportable changes on re-evaluation', () async {
      final repo = ReceiptRepository(useInMemoryOnly: true);
      final receipt = _makeAppReceipt(
        id: 'rec_calm',
        packageName: 'com.enprive.testtarget.calmmath',
        appName: 'CalmMath',
        requested: const [],
        granted: const [],
        versionName: '1.0',
        versionCode: 1,
      );

      final baseline = WatchedAppBaseline.fromReceipt(receipt)!;
      await repo.saveWatchedBaseline(baseline);

      final v2Snapshot = const AppPermissionSnapshot(
        packageName: 'com.enprive.testtarget.calmmath',
        appName: 'CalmMath',
        versionName: '2.0',
        versionCode: 2,
        requestedPermissions: ['android.permission.ACCESS_FINE_LOCATION'],
        grantedPermissions: [],
      );

      final firstDiff = WatchedAppChangeDetector.evaluate(
        baseline: baseline,
        currentSnapshot: v2Snapshot,
      );
      expect(firstDiff.hasReportableChange, isTrue);

      // Simulate "Mark as seen"
      final updatedBaseline = baseline.withUpdatedSnapshot(v2Snapshot);
      await repo.saveWatchedBaseline(updatedBaseline);

      final loaded = await repo.loadWatchedBaselines();
      expect(loaded.length, 1);
      expect(loaded.first.versionName, '2.0');
      expect(loaded.first.versionCode, 2);
      expect(
        loaded.first.requestedSensitivePermissions,
        contains('android.permission.ACCESS_FINE_LOCATION'),
      );

      final afterMarkSeenDiff = WatchedAppChangeDetector.evaluate(
        baseline: loaded.first,
        currentSnapshot: v2Snapshot,
      );
      expect(afterMarkSeenDiff.hasReportableChange, isFalse);
      expect(afterMarkSeenDiff.versionChanged, isFalse);
    });

    test('isWatchableReceipt excludes policy-only and synthetic demo packages', () {
      final policyOnly = PolicyReviewReceipt(
        id: 'pol_1',
        subjectTitle: 'Web Policy',
        sourceLabel: 'Pasted text',
        snapshotText: 'We collect data.',
        snapshotDigest: 'abc',
        createdAt: DateTime(2026, 11, 28),
        overallState: ReviewOverallState.noConcern,
        inferenceSource: InferenceSource.offlineDeterministic,
        summary: 'Summary',
        calibratedDisclaimer: 'Disclaimer',
        findings: const [],
      );
      expect(WatchedAppChangeDetector.isWatchableReceipt(policyOnly), isFalse);

      final synthetic = _makeAppReceipt(
        id: 'syn_1',
        packageName: 'com.calmmath.abacus.demo',
        appName: 'CalmMath Demo',
      );
      expect(WatchedAppChangeDetector.isWatchableReceipt(synthetic), isFalse);

      final real = _makeAppReceipt(
        id: 'real_1',
        packageName: 'com.enprive.testtarget.calmmath',
        appName: 'CalmMath',
      );
      expect(WatchedAppChangeDetector.isWatchableReceipt(real), isTrue);
    });
  });

  group('Change alert widgets accessibility, 200% text scale & RTL', () {
    WatchedAppChangeAlert sampleAlert() {
      final baseline = WatchedAppBaseline(
        packageName: 'com.enprive.testtarget.calmmath',
        appName: 'CalmMath',
        receiptId: 'rec_1',
        baselineCapturedAtMs: DateTime(2026, 11, 28).millisecondsSinceEpoch,
        versionName: '1.0',
        versionCode: 1,
        requestedSensitivePermissions: const [],
        grantedSensitivePermissions: const [],
      );
      const current = AppPermissionSnapshot(
        packageName: 'com.enprive.testtarget.calmmath',
        appName: 'CalmMath',
        versionName: '2.0',
        versionCode: 2,
        requestedPermissions: ['android.permission.ACCESS_FINE_LOCATION'],
        grantedPermissions: [],
      );
      return WatchedAppChangeDetector.evaluate(
        baseline: baseline,
        currentSnapshot: current,
      );
    }

    testWidgets(
      'PermissionChangeBanner and WhatChangedSheet render cleanly at 200% text scale in EN and AR RTL',
      (WidgetTester tester) async {
        final alert = sampleAlert();

        for (final locale in const [Locale('en'), Locale('ar')]) {
          WhatChangedAction? sheetAction;
          await tester.pumpWidget(
            MaterialApp(
              locale: locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: MediaQuery(
                data: const MediaQueryData(
                  size: Size(360, 800),
                  textScaler: TextScaler.linear(2.0),
                  disableAnimations: true,
                ),
                child: Scaffold(
                  body: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Builder(
                      builder: (ctx) => Column(
                        children: [
                          PermissionChangeBanner(
                            alerts: [alert],
                            onViewChanges: (a) async {
                              sheetAction = await WhatChangedSheet.show(
                                ctx,
                                alert: a,
                              );
                            },
                            onMarkAsSeen: (_) {},
                          ),
                          const SizedBox(height: 12),
                          EnpriveReceiptCard(
                            receipt: _makeAppReceipt(
                              id: 'r1',
                              packageName: alert.packageName,
                              appName: alert.appName,
                            ),
                            stateBadgeLabel: 'No concern',
                            metaLine: 'Installed app',
                            openLabel: 'Open',
                            deleteTooltip: 'Delete',
                            hasPermissionChange: true,
                            onOpen: () {},
                            onDelete: null,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
          await tester.pumpAndSettle();

          expect(find.byKey(const Key('permission_change_banner')), findsOneWidget);
          expect(
            find.byKey(const Key('receipt_card_permission_change_chip')),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull);

          await tester.tap(find.byKey(const Key('change_alert_banner_view_btn')));
          await tester.pumpAndSettle();

          final sheetFinder = find.byKey(const Key('what_changed_sheet'));
          expect(sheetFinder, findsOneWidget);
          final l10n = lookupAppLocalizations(locale);
          expect(
            find.descendant(
              of: sheetFinder,
              matching: find.text(l10n.whatChangedCalibratedNotice),
            ),
            findsOneWidget,
          );
          expect(
            find.descendant(
              of: sheetFinder,
              matching: find.text(l10n.whatChangedBtnReviewApp),
            ),
            findsOneWidget,
          );
          expect(
            find.descendant(
              of: sheetFinder,
              matching: find.text(l10n.whatChangedBtnMarkSeen),
            ),
            findsOneWidget,
          );
          expect(tester.takeException(), isNull);

          // Tap Mark as seen and confirm returned action
          await tester.tap(find.byKey(const Key('what_changed_mark_seen_btn')));
          await tester.pumpAndSettle();
          expect(sheetAction, WhatChangedAction.markSeen);
        }
      },
    );

    testWidgets('SettingsScreen displays watch checked apps switch and toggles cleanly', (
      WidgetTester tester,
    ) async {
      bool? toggledTo;
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MediaQuery(
            data: const MediaQueryData(
              size: Size(400, 900),
              disableAnimations: true,
            ),
            child: Scaffold(
              body: SettingsScreen(
                bridge: HybridAiBridge(),
                companionBridge: CompanionBridge(),
                capability: null,
                explanationDepth: ExplanationDepth.balanced,
                currentLocale: const Locale('en'),
                savedReceiptsCount: 1,
                watchCheckedAppsEnabled: true,
                onWatchCheckedAppsChanged: (v) => toggledTo = v,
                onExplanationDepthChanged: (_) {},
                onLocaleChanged: (_) {},
                onRefreshCapability: () {},
                onClearAllReceipts: () {},
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));

      final switchFinder = find.byKey(const Key('settings_watch_apps_switch'));
      expect(switchFinder, findsOneWidget);
      await tester.ensureVisible(switchFinder);
      await tester.tap(switchFinder);
      await tester.pump();
      expect(toggledTo, isFalse);
    });

    testWidgets(
      'HomeScreen detects updated permission on open and clears alert after Mark as seen',
      (WidgetTester tester) async {
        SharedPreferences.setMockInitialValues({
          'enprive_pref_completed_onboarding': true,
        });
        final repo = ReceiptRepository(useInMemoryOnly: true);
        final v1Receipt = _makeAppReceipt(
          id: 'rec_calm_1',
          packageName: 'com.enprive.testtarget.calmmath',
          appName: 'CalmMath',
          requested: const [],
          granted: const [],
          versionName: '1.0',
          versionCode: 1,
        );
        await repo.saveReceipt(v1Receipt);
        await repo.saveWatchedBaseline(
          WatchedAppBaseline.fromReceipt(v1Receipt)!,
        );

        final fakeBridge = _FakeWatchedHybridBridge(
          snapshotsByPackage: {
            'com.enprive.testtarget.calmmath': const AppPermissionSnapshot(
              packageName: 'com.enprive.testtarget.calmmath',
              appName: 'CalmMath',
              versionName: '2.0',
              versionCode: 2,
              requestedPermissions: ['android.permission.ACCESS_FINE_LOCATION'],
              grantedPermissions: [],
            ),
          },
        );

        await tester.pumpWidget(
          MediaQuery(
            data: const MediaQueryData(
              size: Size(412, 915),
              disableAnimations: true,
            ),
            child: EnpriveApp(
              showSplashOnLaunch: false,
              receiptRepository: repo,
              hybridBridge: fakeBridge,
            ),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        final bannerFinder = find.byKey(const Key('permission_change_banner'));
        expect(bannerFinder, findsOneWidget);
        expect(find.textContaining('Precise location'), findsOneWidget);

        // Open What changed sheet and tap Mark as seen
        final viewBtn = find.byKey(const Key('change_alert_banner_view_btn'));
        await tester.ensureVisible(viewBtn);
        await tester.tap(viewBtn);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));
        expect(find.byKey(const Key('what_changed_sheet')), findsOneWidget);

        await tester.tap(find.byKey(const Key('what_changed_mark_seen_btn')));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 300));

        // Banner is dismissed and baseline updated in repository
        expect(find.byKey(const Key('permission_change_banner')), findsNothing);
        final updatedBaselines = await repo.loadWatchedBaselines();
        expect(updatedBaselines.length, 1);
        expect(updatedBaselines.first.versionName, '2.0');
        expect(
          updatedBaselines.first.requestedSensitivePermissions,
          contains('android.permission.ACCESS_FINE_LOCATION'),
        );
        expect(
          fakeBridge.cancelCalls,
          contains('com.enprive.testtarget.calmmath'),
        );
      },
    );
  });
}
