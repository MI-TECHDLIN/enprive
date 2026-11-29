import 'dart:convert';
import 'package:flutter/material.dart' show ThemeMode;
import 'package:path/path.dart' as p;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import '../../domain/permissions/watched_app_change_detector.dart';
import '../../domain/review/review_models.dart';

/// Local-only SQLite repository for [PolicyReviewReceipt] records and
/// [WatchedAppBaseline] permission snapshots.
/// Privacy Guardrail: All receipts and baselines stay strictly on the user's
/// phone inside `enprive_receipts.db`. Automatically falls back to in-memory
/// storage during headless unit/widget tests where native SQLite channels are
/// not mounted.
class ReceiptRepository {
  static const String _dbName = 'enprive_receipts.db';
  static const String _tableName = 'policy_receipts';
  static const String _watchedTableName = 'watched_app_baselines';
  static const int _dbVersion = 2;

  final bool useInMemoryOnly;
  Database? _db;
  bool _sqliteUnavailable = false;
  final Map<String, PolicyReviewReceipt> _memoryFallback = {};
  final Map<String, WatchedAppBaseline> _watchedMemoryFallback = {};

  ReceiptRepository({this.useInMemoryOnly = false});

  static Future<void> _createWatchedBaselinesTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_watchedTableName (
        package_name TEXT PRIMARY KEY,
        app_name TEXT NOT NULL,
        receipt_id TEXT NOT NULL,
        baseline_captured_at_ms INTEGER NOT NULL,
        version_name TEXT,
        version_code INTEGER,
        requested_sensitive_json TEXT NOT NULL,
        granted_sensitive_json TEXT NOT NULL
      )
    ''');
  }

  Future<Database?> _getDatabase() async {
    if (useInMemoryOnly || _sqliteUnavailable) return null;
    if (_db != null) return _db;

    try {
      final dbDir = await getDatabasesPath();
      final dbPath = p.join(dbDir, _dbName);
      _db = await openDatabase(
        dbPath,
        version: _dbVersion,
        onCreate: (db, version) async {
          await db.execute('''
            CREATE TABLE $_tableName (
              id TEXT PRIMARY KEY,
              subject_title TEXT NOT NULL,
              source_label TEXT NOT NULL,
              snapshot_digest TEXT NOT NULL,
              overall_state TEXT NOT NULL,
              inference_source TEXT NOT NULL,
              created_at_ms INTEGER NOT NULL,
              payload_json TEXT NOT NULL
            )
          ''');
          await _createWatchedBaselinesTable(db);
        },
        onUpgrade: (db, oldVersion, newVersion) async {
          if (oldVersion < 2) {
            await _createWatchedBaselinesTable(db);
          }
        },
      );
      return _db;
    } catch (_) {
      _sqliteUnavailable = true;
      return null;
    }
  }

  /// Loads all saved receipts ordered newest first (`created_at_ms DESC`).
  Future<List<PolicyReviewReceipt>> loadReceipts() async {
    final db = await _getDatabase();
    if (db == null) {
      final list = _memoryFallback.values.toList();
      list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return list;
    }

    try {
      final rows = await db.query(
        _tableName,
        orderBy: 'created_at_ms DESC',
      );
      final receipts = <PolicyReviewReceipt>[];
      for (final row in rows) {
        final payload = row['payload_json'] as String?;
        if (payload == null || payload.isEmpty) continue;
        try {
          final decoded = jsonDecode(payload) as Map<String, dynamic>;
          receipts.add(PolicyReviewReceipt.fromJson(decoded));
        } catch (_) {
          // Skip malformed historical rows safely
        }
      }
      _memoryFallback
        ..clear()
        ..addEntries(receipts.map((r) => MapEntry(r.id, r)));
      return receipts;
    } catch (_) {
      final list = _memoryFallback.values.toList();
      list.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      return list;
    }
  }

  /// Synchronously checks whether a receipt with [id] is present in the
  /// synchronized local repository cache.
  bool containsReceiptSync(String id) => _memoryFallback.containsKey(id);

  /// Synchronously retrieves a cached persisted receipt by [id], if loaded.
  PolicyReviewReceipt? getReceiptSync(String id) => _memoryFallback[id];

  /// Checks local repository storage (in-memory or SQLite) for a receipt with [id].
  Future<bool> containsReceipt(String id) async {
    if (_memoryFallback.containsKey(id)) return true;
    final db = await _getDatabase();
    if (db == null) return false;
    try {
      final rows = await db.query(
        _tableName,
        columns: ['id'],
        where: 'id = ?',
        whereArgs: [id],
        limit: 1,
      );
      return rows.isNotEmpty;
    } catch (_) {
      return _memoryFallback.containsKey(id);
    }
  }

  /// Inserts or replaces a [PolicyReviewReceipt] in local storage.
  Future<void> saveReceipt(PolicyReviewReceipt receipt) async {
    _memoryFallback[receipt.id] = receipt;
    final db = await _getDatabase();
    if (db == null) return;

    try {
      await db.insert(
        _tableName,
        {
          'id': receipt.id,
          'subject_title': receipt.subjectTitle,
          'source_label': receipt.sourceLabel,
          'snapshot_digest': receipt.snapshotDigest,
          'overall_state': receipt.overallState.name,
          'inference_source': receipt.inferenceSource.name,
          'created_at_ms': receipt.createdAt.millisecondsSinceEpoch,
          'payload_json': jsonEncode(receipt.toJson()),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (_) {
      // Already stored in _memoryFallback
    }
  }

  /// Deletes a single receipt by [id].
  Future<void> deleteReceipt(String id) async {
    _memoryFallback.remove(id);
    final db = await _getDatabase();
    if (db == null) return;

    try {
      await db.delete(
        _tableName,
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (_) {
      // Removed from _memoryFallback
    }
  }

  /// Clears all locally stored receipts and watched baselines.
  Future<void> clearAllReceipts() async {
    _memoryFallback.clear();
    _watchedMemoryFallback.clear();
    final db = await _getDatabase();
    if (db == null) return;

    try {
      await db.delete(_tableName);
      await db.delete(_watchedTableName);
    } catch (_) {
      // Cleared _memoryFallback
    }
  }

  /// Synchronously returns cached watched app baselines.
  List<WatchedAppBaseline> get watchedBaselinesSync =>
      List<WatchedAppBaseline>.unmodifiable(_watchedMemoryFallback.values);

  /// Loads all locally stored [WatchedAppBaseline] records ordered newest first.
  Future<List<WatchedAppBaseline>> loadWatchedBaselines() async {
    final db = await _getDatabase();
    if (db == null) {
      final list = _watchedMemoryFallback.values.toList();
      list.sort(
        (a, b) => b.baselineCapturedAtMs.compareTo(a.baselineCapturedAtMs),
      );
      return list;
    }

    try {
      final rows = await db.query(
        _watchedTableName,
        orderBy: 'baseline_captured_at_ms DESC',
      );
      final baselines = <WatchedAppBaseline>[];
      for (final row in rows) {
        final pkg = (row['package_name'] as String?)?.trim() ?? '';
        if (pkg.isEmpty) continue;
        try {
          final reqRaw =
              jsonDecode(row['requested_sensitive_json'] as String? ?? '[]')
                  as List;
          final grantRaw =
              jsonDecode(row['granted_sensitive_json'] as String? ?? '[]')
                  as List;
          baselines.add(
            WatchedAppBaseline(
              packageName: pkg,
              appName: (row['app_name'] as String?)?.trim().isNotEmpty == true
                  ? (row['app_name'] as String).trim()
                  : pkg,
              receiptId: row['receipt_id'] as String? ?? '',
              baselineCapturedAtMs:
                  (row['baseline_captured_at_ms'] as num?)?.toInt() ?? 0,
              versionName: row['version_name'] as String?,
              versionCode: (row['version_code'] as num?)?.toInt(),
              requestedSensitivePermissions:
                  WatchedAppChangeDetector.filterSensitivePermissions(
                    reqRaw.map((e) => e.toString()),
                  ),
              grantedSensitivePermissions:
                  WatchedAppChangeDetector.filterSensitivePermissions(
                    grantRaw.map((e) => e.toString()),
                  ),
            ),
          );
        } catch (_) {
          // Skip malformed rows safely
        }
      }
      _watchedMemoryFallback
        ..clear()
        ..addEntries(baselines.map((b) => MapEntry(b.packageName, b)));
      return baselines;
    } catch (_) {
      final list = _watchedMemoryFallback.values.toList();
      list.sort(
        (a, b) => b.baselineCapturedAtMs.compareTo(a.baselineCapturedAtMs),
      );
      return list;
    }
  }

  /// Inserts or updates a [WatchedAppBaseline] keyed by `packageName`.
  Future<void> saveWatchedBaseline(WatchedAppBaseline baseline) async {
    final pkg = baseline.packageName.trim();
    if (pkg.isEmpty) return;
    _watchedMemoryFallback[pkg] = baseline;
    final db = await _getDatabase();
    if (db == null) return;

    try {
      await db.insert(
        _watchedTableName,
        {
          'package_name': pkg,
          'app_name': baseline.appName,
          'receipt_id': baseline.receiptId,
          'baseline_captured_at_ms': baseline.baselineCapturedAtMs,
          'version_name': baseline.versionName,
          'version_code': baseline.versionCode,
          'requested_sensitive_json': jsonEncode(
            baseline.requestedSensitivePermissions,
          ),
          'granted_sensitive_json': jsonEncode(
            baseline.grantedSensitivePermissions,
          ),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } catch (_) {
      // Stored in _watchedMemoryFallback
    }
  }

  /// Removes a single [WatchedAppBaseline] by [packageName].
  Future<void> deleteWatchedBaseline(String packageName) async {
    final pkg = packageName.trim();
    if (pkg.isEmpty) return;
    _watchedMemoryFallback.remove(pkg);
    final db = await _getDatabase();
    if (db == null) return;

    try {
      await db.delete(
        _watchedTableName,
        where: 'package_name = ?',
        whereArgs: [pkg],
      );
    } catch (_) {
      // Removed from _watchedMemoryFallback
    }
  }

  /// Clears all locally stored watched app baselines.
  Future<void> clearAllWatchedBaselines() async {
    _watchedMemoryFallback.clear();
    final db = await _getDatabase();
    if (db == null) return;

    try {
      await db.delete(_watchedTableName);
    } catch (_) {
      // Cleared _watchedMemoryFallback
    }
  }
}

enum ExplanationDepth {
  simple,
  balanced,
  detailed,
}

class UserPreferencesSnapshot {
  final ExplanationDepth explanationDepth;
  final String languageCode;
  final bool hasCompletedOnboarding;
  final ThemeMode themeMode;
  final bool? watchCheckedAppsEnabled;
  final bool hasPromptedNotificationPermission;

  const UserPreferencesSnapshot({
    this.explanationDepth = ExplanationDepth.balanced,
    this.languageCode = 'en',
    this.hasCompletedOnboarding = true,
    this.themeMode = ThemeMode.system,
    this.watchCheckedAppsEnabled,
    this.hasPromptedNotificationPermission = false,
  });

  UserPreferencesSnapshot copyWith({
    ExplanationDepth? explanationDepth,
    String? languageCode,
    bool? hasCompletedOnboarding,
    ThemeMode? themeMode,
    bool? watchCheckedAppsEnabled,
    bool? hasPromptedNotificationPermission,
  }) {
    return UserPreferencesSnapshot(
      explanationDepth: explanationDepth ?? this.explanationDepth,
      languageCode: languageCode ?? this.languageCode,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      themeMode: themeMode ?? this.themeMode,
      watchCheckedAppsEnabled:
          watchCheckedAppsEnabled ?? this.watchCheckedAppsEnabled,
      hasPromptedNotificationPermission:
          hasPromptedNotificationPermission ??
          this.hasPromptedNotificationPermission,
    );
  }
}

class UserPreferencesRepository {
  static const String _keyExplanationDepth = 'enprive_pref_explanation_depth';
  static const String _keyLanguageCode = 'enprive_pref_language_code';
  static const String _keyHasCompletedOnboarding =
      'enprive_pref_completed_onboarding';
  static const String _keyThemeMode = 'enprive_pref_theme_mode';
  static const String _keyWatchCheckedApps = 'enprive_pref_watch_checked_apps';
  static const String _keyPromptedNotifPerm =
      'enprive_pref_prompted_notif_perm';

  UserPreferencesSnapshot _cached = const UserPreferencesSnapshot();

  Future<UserPreferencesSnapshot> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final depthStr = prefs.getString(_keyExplanationDepth) ?? 'balanced';
      final lang = prefs.getString(_keyLanguageCode) ?? 'en';
      final completedOnboarding =
          prefs.getBool(_keyHasCompletedOnboarding) ?? false;
      final themeStr = prefs.getString(_keyThemeMode) ?? 'system';
      final watchEnabled = prefs.containsKey(_keyWatchCheckedApps)
          ? prefs.getBool(_keyWatchCheckedApps)
          : null;
      final promptedNotif = prefs.getBool(_keyPromptedNotifPerm) ?? false;
      _cached = UserPreferencesSnapshot(
        explanationDepth: ExplanationDepth.values.firstWhere(
          (d) => d.name == depthStr,
          orElse: () => ExplanationDepth.balanced,
        ),
        languageCode: lang,
        hasCompletedOnboarding: completedOnboarding,
        themeMode: ThemeMode.values.firstWhere(
          (m) => m.name == themeStr,
          orElse: () => ThemeMode.system,
        ),
        watchCheckedAppsEnabled: watchEnabled,
        hasPromptedNotificationPermission: promptedNotif,
      );
    } catch (_) {
      // Return in-memory cached snapshot if SharedPreferences is unavailable
    }
    return _cached;
  }

  Future<UserPreferencesSnapshot> update({
    ExplanationDepth? explanationDepth,
    String? languageCode,
    bool? hasCompletedOnboarding,
    ThemeMode? themeMode,
    bool? watchCheckedAppsEnabled,
    bool? hasPromptedNotificationPermission,
  }) async {
    _cached = _cached.copyWith(
      explanationDepth: explanationDepth,
      languageCode: languageCode,
      hasCompletedOnboarding: hasCompletedOnboarding,
      themeMode: themeMode,
      watchCheckedAppsEnabled: watchCheckedAppsEnabled,
      hasPromptedNotificationPermission: hasPromptedNotificationPermission,
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      if (explanationDepth != null) {
        await prefs.setString(_keyExplanationDepth, explanationDepth.name);
      }
      if (languageCode != null) {
        await prefs.setString(_keyLanguageCode, languageCode);
      }
      if (hasCompletedOnboarding != null) {
        await prefs.setBool(
          _keyHasCompletedOnboarding,
          hasCompletedOnboarding,
        );
      }
      if (themeMode != null) {
        await prefs.setString(_keyThemeMode, themeMode.name);
      }
      if (watchCheckedAppsEnabled != null) {
        await prefs.setBool(_keyWatchCheckedApps, watchCheckedAppsEnabled);
      }
      if (hasPromptedNotificationPermission != null) {
        await prefs.setBool(
          _keyPromptedNotifPerm,
          hasPromptedNotificationPermission,
        );
      }
    } catch (_) {
      // Keep updated _cached in memory
    }
    return _cached;
  }
}
