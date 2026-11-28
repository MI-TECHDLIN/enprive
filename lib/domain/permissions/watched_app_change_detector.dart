import '../../services/platform/hybrid_ai_bridge.dart';
import '../review/review_models.dart';

/// Metadata for one of Enprive's 26 curated sensitive Android permissions,
/// mirrored 1:1 from Kotlin's `AppPackageInspector.SENSITIVE_PERMISSION_SPECS`.
class WatchedSensitivePermissionSpec {
  final String permission;
  final String categoryId;
  final String title;
  final String whatPermissionAllows;

  const WatchedSensitivePermissionSpec({
    required this.permission,
    required this.categoryId,
    required this.title,
    required this.whatPermissionAllows,
  });
}

/// Locally persisted permission snapshot baseline for a user-saved app.
/// Privacy guardrail: stays strictly inside local SQLite (`enprive_receipts.db`)
/// and the native device mirror; never leaves the phone.
class WatchedAppBaseline {
  final String packageName;
  final String appName;
  final String receiptId;
  final int baselineCapturedAtMs;
  final String? versionName;
  final int? versionCode;
  final List<String> requestedSensitivePermissions;
  final List<String> grantedSensitivePermissions;

  const WatchedAppBaseline({
    required this.packageName,
    required this.appName,
    required this.receiptId,
    required this.baselineCapturedAtMs,
    this.versionName,
    this.versionCode,
    required this.requestedSensitivePermissions,
    required this.grantedSensitivePermissions,
  });

  DateTime get baselineCapturedAt =>
      DateTime.fromMillisecondsSinceEpoch(baselineCapturedAtMs);

  /// Creates a [WatchedAppBaseline] from a saved [PolicyReviewReceipt], or
  /// returns `null` if the receipt has no watchable installed app (e.g.,
  /// policy-only receipt or synthetic sample fixture).
  static WatchedAppBaseline? fromReceipt(PolicyReviewReceipt receipt) {
    if (!WatchedAppChangeDetector.isWatchableReceipt(receipt)) return null;
    final snapshot = receipt.permissionReport!.snapshot;
    final pkg = snapshot.packageName.trim();
    final name = snapshot.appName.trim().isNotEmpty
        ? snapshot.appName.trim()
        : receipt.subjectTitle.trim();
    return WatchedAppBaseline(
      packageName: pkg,
      appName: name.isNotEmpty ? name : pkg,
      receiptId: receipt.id,
      baselineCapturedAtMs: receipt.createdAt.millisecondsSinceEpoch,
      versionName: snapshot.versionName,
      versionCode: snapshot.versionCode,
      requestedSensitivePermissions:
          WatchedAppChangeDetector.filterSensitivePermissions(
            snapshot.requestedPermissions,
          ),
      grantedSensitivePermissions:
          WatchedAppChangeDetector.filterSensitivePermissions(
            snapshot.grantedPermissions,
          ),
    );
  }

  /// Returns an updated baseline reflecting [snapshot] (used when the user
  /// taps "Mark as seen" or saves a fresh check of the app).
  WatchedAppBaseline withUpdatedSnapshot(
    AppPermissionSnapshot snapshot, {
    String? receiptId,
    DateTime? capturedAt,
  }) {
    final resolvedName = snapshot.appName.trim().isNotEmpty
        ? snapshot.appName.trim()
        : appName;
    return WatchedAppBaseline(
      packageName: packageName,
      appName: resolvedName,
      receiptId: receiptId ?? this.receiptId,
      baselineCapturedAtMs: (capturedAt ?? DateTime.now())
          .millisecondsSinceEpoch,
      versionName: snapshot.versionName ?? versionName,
      versionCode: snapshot.versionCode ?? versionCode,
      requestedSensitivePermissions:
          WatchedAppChangeDetector.filterSensitivePermissions(
            snapshot.requestedPermissions,
          ),
      grantedSensitivePermissions:
          WatchedAppChangeDetector.filterSensitivePermissions(
            snapshot.grantedPermissions,
          ),
    );
  }

  /// Silently updates only the version metadata after a version-only app update
  /// with zero reportable permission changes.
  WatchedAppBaseline withUpdatedVersionOnly({
    String? versionName,
    int? versionCode,
    String? appName,
  }) {
    return WatchedAppBaseline(
      packageName: packageName,
      appName: (appName != null && appName.trim().isNotEmpty)
          ? appName.trim()
          : this.appName,
      receiptId: receiptId,
      baselineCapturedAtMs: baselineCapturedAtMs,
      versionName: versionName ?? this.versionName,
      versionCode: versionCode ?? this.versionCode,
      requestedSensitivePermissions: requestedSensitivePermissions,
      grantedSensitivePermissions: grantedSensitivePermissions,
    );
  }

  WatchedAppBaseline copyWith({
    String? receiptId,
    String? appName,
  }) {
    return WatchedAppBaseline(
      packageName: packageName,
      appName: appName ?? this.appName,
      receiptId: receiptId ?? this.receiptId,
      baselineCapturedAtMs: baselineCapturedAtMs,
      versionName: versionName,
      versionCode: versionCode,
      requestedSensitivePermissions: requestedSensitivePermissions,
      grantedSensitivePermissions: grantedSensitivePermissions,
    );
  }

  Map<String, dynamic> toJson() => {
        'packageName': packageName,
        'appName': appName,
        'receiptId': receiptId,
        'baselineCapturedAtMs': baselineCapturedAtMs,
        if (versionName != null) 'versionName': versionName,
        if (versionCode != null) 'versionCode': versionCode,
        'requestedSensitivePermissions': requestedSensitivePermissions,
        'grantedSensitivePermissions': grantedSensitivePermissions,
      };

  factory WatchedAppBaseline.fromJson(Map<String, dynamic> json) {
    return WatchedAppBaseline(
      packageName: (json['packageName'] as String? ?? '').trim(),
      appName: (json['appName'] as String? ?? '').trim(),
      receiptId: json['receiptId'] as String? ?? '',
      baselineCapturedAtMs:
          (json['baselineCapturedAtMs'] as num?)?.toInt() ?? 0,
      versionName: (json['versionName'] as String?)?.trim().isNotEmpty == true
          ? (json['versionName'] as String).trim()
          : null,
      versionCode: (json['versionCode'] as num?)?.toInt(),
      requestedSensitivePermissions:
          WatchedAppChangeDetector.filterSensitivePermissions(
            (json['requestedSensitivePermissions'] as List?)
                    ?.map((e) => e.toString()) ??
                const [],
          ),
      grantedSensitivePermissions:
          WatchedAppChangeDetector.filterSensitivePermissions(
            (json['grantedSensitivePermissions'] as List?)
                    ?.map((e) => e.toString()) ??
                const [],
          ),
    );
  }
}

/// One sensitive permission transition between a saved baseline and current
/// Android OS state.
class PermissionChangeItem {
  final String androidPermission;
  final String friendlyName;
  final String whatPermissionAllows;
  final bool wasRequested;
  final bool wasGranted;
  final bool nowRequested;
  final bool nowGranted;

  const PermissionChangeItem({
    required this.androidPermission,
    required this.friendlyName,
    required this.whatPermissionAllows,
    required this.wasRequested,
    required this.wasGranted,
    required this.nowRequested,
    required this.nowGranted,
  });

  bool get isNewlyRequested => !wasRequested && nowRequested;
  bool get isNewlyGranted => wasRequested && !wasGranted && nowGranted;
  bool get isRemoved => wasRequested && !nowRequested;
}

/// Complete diff outcome for one watched installed app.
class WatchedAppChangeAlert {
  final WatchedAppBaseline baseline;
  final AppPermissionSnapshot currentSnapshot;
  final List<PermissionChangeItem> newlyRequested;
  final List<PermissionChangeItem> newlyGranted;
  final List<PermissionChangeItem> removedPermissions;

  const WatchedAppChangeAlert({
    required this.baseline,
    required this.currentSnapshot,
    required this.newlyRequested,
    required this.newlyGranted,
    required this.removedPermissions,
  });

  String get packageName => baseline.packageName;

  String get appName => currentSnapshot.appName.trim().isNotEmpty
      ? currentSnapshot.appName.trim()
      : baseline.appName;

  List<PermissionChangeItem> get reportableItems =>
      List<PermissionChangeItem>.unmodifiable([
        ...newlyRequested,
        ...newlyGranted,
      ]);

  bool get hasReportableChange =>
      newlyRequested.isNotEmpty || newlyGranted.isNotEmpty;

  bool get versionChanged {
    final codeChanged =
        baseline.versionCode != null &&
        currentSnapshot.versionCode != null &&
        baseline.versionCode != currentSnapshot.versionCode;
    final oldName = baseline.versionName?.trim();
    final newName = currentSnapshot.versionName?.trim();
    final nameChanged =
        oldName != null &&
        oldName.isNotEmpty &&
        newName != null &&
        newName.isNotEmpty &&
        oldName != newName;
    return codeChanged || nameChanged;
  }

  bool get versionChangedOnly => !hasReportableChange && versionChanged;

  String? get formattedOldVersion {
    final name = baseline.versionName?.trim();
    if (name != null && name.isNotEmpty) return 'v$name';
    if (baseline.versionCode != null) return 'build ${baseline.versionCode}';
    return null;
  }

  String? get formattedNewVersion {
    final name = currentSnapshot.versionName?.trim();
    if (name != null && name.isNotEmpty) return 'v$name';
    if (currentSnapshot.versionCode != null) {
      return 'build ${currentSnapshot.versionCode}';
    }
    return null;
  }
}

/// Deterministic on-device permission diff engine filtered strictly to the 26
/// curated sensitive permissions from `AppPackageInspector.SENSITIVE_PERMISSION_SPECS`.
///
/// Privacy guardrail: runs 100% locally with zero network or AI calls.
abstract final class WatchedAppChangeDetector {
  static const Set<String> syntheticSamplePackages = <String>{
    'com.edutrack.classroom.demo',
    'com.calmmath.abacus.demo',
  };

  /// The 26 curated sensitive permissions matching
  /// `AppPackageInspector.SENSITIVE_PERMISSION_SPECS`.
  static const List<WatchedSensitivePermissionSpec> sensitiveSpecs = [
    // Location
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.ACCESS_FINE_LOCATION',
      categoryId: 'location',
      title: 'Precise location',
      whatPermissionAllows:
          'Allows the app to read exact GPS or Wi-Fi coordinates of this device while you use it.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.ACCESS_COARSE_LOCATION',
      categoryId: 'location',
      title: 'Approximate location',
      whatPermissionAllows:
          'Allows the app to estimate your general city or neighborhood area from network signals.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.ACCESS_BACKGROUND_LOCATION',
      categoryId: 'location',
      title: 'Background location',
      whatPermissionAllows:
          'Allows the app to continue reading device location even when closed or not open on screen.',
    ),
    // Camera
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.CAMERA',
      categoryId: 'camera',
      title: 'Camera',
      whatPermissionAllows:
          'Allows the app to take photos or record video using the device cameras.',
    ),
    // Microphone
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.RECORD_AUDIO',
      categoryId: 'microphone',
      title: 'Microphone',
      whatPermissionAllows:
          'Allows the app to capture audio or spoken voice through the device microphone.',
    ),
    // Contacts
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_CONTACTS',
      categoryId: 'contacts',
      title: 'Contacts',
      whatPermissionAllows:
          'Allows the app to read names, phone numbers, and email addresses stored in your address book.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.WRITE_CONTACTS',
      categoryId: 'contacts',
      title: 'Modify contacts',
      whatPermissionAllows:
          'Allows the app to add or change entries saved in your device contacts.',
    ),
    // Calendar
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_CALENDAR',
      categoryId: 'calendar',
      title: 'Calendar',
      whatPermissionAllows:
          'Allows the app to read calendar events, titles, times, and attendee details saved on this device.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.WRITE_CALENDAR',
      categoryId: 'calendar',
      title: 'Edit calendar',
      whatPermissionAllows:
          'Allows the app to create, change, or delete calendar events on this device.',
    ),
    // Phone
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_PHONE_STATE',
      categoryId: 'phone',
      title: 'Phone status',
      whatPermissionAllows:
          'Allows the app to check cellular network status, ongoing calls, and device phone state.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_PHONE_NUMBERS',
      categoryId: 'phone',
      title: 'Phone numbers',
      whatPermissionAllows:
          'Allows the app to read the phone numbers assigned to SIM profiles on this device.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.CALL_PHONE',
      categoryId: 'phone',
      title: 'Make phone calls',
      whatPermissionAllows:
          'Allows the app to start phone calls directly without opening the dialer first.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_CALL_LOG',
      categoryId: 'phone',
      title: 'Call history',
      whatPermissionAllows:
          'Allows the app to inspect incoming and outgoing call logs on this phone.',
    ),
    // SMS
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_SMS',
      categoryId: 'sms',
      title: 'SMS messages',
      whatPermissionAllows:
          'Allows the app to read text messages stored on this device.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.RECEIVE_SMS',
      categoryId: 'sms',
      title: 'Receive SMS',
      whatPermissionAllows:
          'Allows the app to monitor incoming text messages such as verification codes.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.SEND_SMS',
      categoryId: 'sms',
      title: 'Send SMS',
      whatPermissionAllows:
          'Allows the app to send text messages, which may incur carrier charges.',
    ),
    // Photos & media
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_MEDIA_IMAGES',
      categoryId: 'photos_media',
      title: 'Photos and images',
      whatPermissionAllows:
          'Allows the app to access photos and images saved in your library.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_MEDIA_VIDEO',
      categoryId: 'photos_media',
      title: 'Videos',
      whatPermissionAllows:
          'Allows the app to read video files stored on your device.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_MEDIA_AUDIO',
      categoryId: 'photos_media',
      title: 'Music and audio files',
      whatPermissionAllows:
          'Allows the app to read audio recordings and music files stored on your device.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_MEDIA_VISUAL_USER_SELECTED',
      categoryId: 'photos_media',
      title: 'Selected photos & videos',
      whatPermissionAllows:
          'Reflects Android\'s partial photo and video selection grant to only items you picked.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.READ_EXTERNAL_STORAGE',
      categoryId: 'photos_media',
      title: 'Files and media storage',
      whatPermissionAllows:
          'Allows the app to read files, photos, or media stored on shared device storage.',
    ),
    // Nearby devices
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.BLUETOOTH_CONNECT',
      categoryId: 'nearby_devices',
      title: 'Nearby Bluetooth devices',
      whatPermissionAllows:
          'Allows the app to connect to paired Bluetooth accessories such as headphones or sensors.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.BLUETOOTH_SCAN',
      categoryId: 'nearby_devices',
      title: 'Scan for nearby devices',
      whatPermissionAllows:
          'Allows the app to discover nearby Bluetooth devices or beacons.',
    ),
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.NEARBY_WIFI_DEVICES',
      categoryId: 'nearby_devices',
      title: 'Nearby Wi-Fi devices',
      whatPermissionAllows:
          'Allows the app to find and connect to nearby devices over local Wi-Fi Direct or Wi-Fi Aware.',
    ),
    // Notifications
    WatchedSensitivePermissionSpec(
      permission: 'android.permission.POST_NOTIFICATIONS',
      categoryId: 'notifications',
      title: 'Notifications',
      whatPermissionAllows:
          'Allows the app to display alerts, reminders, or badges in the Android notification shade.',
    ),
    // Advertising ID
    WatchedSensitivePermissionSpec(
      permission: 'com.google.android.gms.permission.AD_ID',
      categoryId: 'advertising_id',
      title: 'Google Advertising ID',
      whatPermissionAllows:
          'Allows the app to read Android\'s resettable advertising identifier often used for attribution or ads.',
    ),
  ];

  static final Map<String, WatchedSensitivePermissionSpec> _specByPermission = {
    for (final spec in sensitiveSpecs) spec.permission: spec,
  };

  static WatchedSensitivePermissionSpec? specFor(String permission) =>
      _specByPermission[permission];

  static bool isSensitivePermission(String permission) =>
      _specByPermission.containsKey(permission);

  static String friendlyNameFor(String permission) {
    final spec = _specByPermission[permission];
    if (spec != null) return spec.title;
    final short = permission.contains('.')
        ? permission.split('.').last
        : permission;
    final words = short
        .toLowerCase()
        .split('_')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}');
    return words.isEmpty ? permission : words.join(' ');
  }

  static String capabilityDescriptionFor(String permission) {
    return _specByPermission[permission]?.whatPermissionAllows ??
        'Allows the app to access this device capability.';
  }

  /// Filters [permissions] to the 26 curated sensitive permissions in canonical
  /// display order, ignoring routine non-sensitive manifest permissions.
  static List<String> filterSensitivePermissions(
    Iterable<String> permissions,
  ) {
    final present = permissions.toSet();
    if (present.isEmpty) return const <String>[];
    return List<String>.unmodifiable([
      for (final spec in sensitiveSpecs)
        if (present.contains(spec.permission)) spec.permission,
    ]);
  }

  /// Whether [receipt] is linked to a genuine installed app (not a synthetic
  /// sample fixture) and eligible for permission-change watching.
  static bool isWatchableReceipt(PolicyReviewReceipt receipt) {
    final pkg = receipt.permissionReport?.snapshot.packageName.trim() ?? '';
    if (pkg.isEmpty) return false;
    if (syntheticSamplePackages.contains(pkg.toLowerCase())) return false;
    if (receipt.sourceSnapshot?.sourceType == PolicySourceType.sample ||
        receipt.sourceSnapshot?.appIdentityMatchStatus ==
            AppIdentityMatchStatus.sampleFixture) {
      return false;
    }
    return true;
  }

  /// Evaluates the sensitive-permission diff between [baseline] and
  /// [currentSnapshot].
  static WatchedAppChangeAlert evaluate({
    required WatchedAppBaseline baseline,
    required AppPermissionSnapshot currentSnapshot,
  }) {
    final baseReq = filterSensitivePermissions(
      baseline.requestedSensitivePermissions,
    ).toSet();
    final baseGrant = filterSensitivePermissions(
      baseline.grantedSensitivePermissions,
    ).toSet();
    final currReqList = filterSensitivePermissions(
      currentSnapshot.requestedPermissions,
    );
    final currGrantList = filterSensitivePermissions(
      currentSnapshot.grantedPermissions,
    );
    final currReq = currReqList.toSet();
    final currGrant = currGrantList.toSet();

    final newlyRequested = <PermissionChangeItem>[];
    final newlyRequestedPerms = <String>{};
    for (final perm in currReqList) {
      if (!baseReq.contains(perm)) {
        newlyRequestedPerms.add(perm);
        newlyRequested.add(
          PermissionChangeItem(
            androidPermission: perm,
            friendlyName: friendlyNameFor(perm),
            whatPermissionAllows: capabilityDescriptionFor(perm),
            wasRequested: false,
            wasGranted: baseGrant.contains(perm),
            nowRequested: true,
            nowGranted: currGrant.contains(perm),
          ),
        );
      }
    }

    final newlyGranted = <PermissionChangeItem>[];
    for (final perm in currGrantList) {
      if (!baseGrant.contains(perm) && !newlyRequestedPerms.contains(perm)) {
        newlyGranted.add(
          PermissionChangeItem(
            androidPermission: perm,
            friendlyName: friendlyNameFor(perm),
            whatPermissionAllows: capabilityDescriptionFor(perm),
            wasRequested: baseReq.contains(perm),
            wasGranted: false,
            nowRequested: currReq.contains(perm),
            nowGranted: true,
          ),
        );
      }
    }

    final removed = <PermissionChangeItem>[];
    for (final spec in sensitiveSpecs) {
      final perm = spec.permission;
      if (baseReq.contains(perm) && !currReq.contains(perm)) {
        removed.add(
          PermissionChangeItem(
            androidPermission: perm,
            friendlyName: spec.title,
            whatPermissionAllows: spec.whatPermissionAllows,
            wasRequested: true,
            wasGranted: baseGrant.contains(perm),
            nowRequested: false,
            nowGranted: currGrant.contains(perm),
          ),
        );
      }
    }

    return WatchedAppChangeAlert(
      baseline: baseline,
      currentSnapshot: currentSnapshot,
      newlyRequested: List<PermissionChangeItem>.unmodifiable(newlyRequested),
      newlyGranted: List<PermissionChangeItem>.unmodifiable(newlyGranted),
      removedPermissions: List<PermissionChangeItem>.unmodifiable(removed),
    );
  }
}
