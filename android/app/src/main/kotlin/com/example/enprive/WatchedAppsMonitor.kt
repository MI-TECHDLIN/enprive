package com.example.enprive

import android.Manifest
import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.job.JobInfo
import android.app.job.JobParameters
import android.app.job.JobScheduler
import android.app.job.JobService
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.os.Build
import android.util.Log
import java.util.concurrent.Executors
import org.json.JSONArray
import org.json.JSONObject

/**
 * Local baseline record for a user-saved app watched for sensitive permission
 * changes. Strictly on-device; never transmitted off the phone.
 */
data class WatchedAppBaselineRecord(
    val packageName: String,
    val appName: String,
    val receiptId: String,
    val baselineCapturedAtMs: Long,
    val versionName: String?,
    val versionCode: Long?,
    val requestedSensitivePermissions: List<String>,
    val grantedSensitivePermissions: List<String>,
)

/**
 * Result of comparing a watched app's saved baseline against its current
 * Android PackageManager permissions.
 */
data class WatchedAppDiffResult(
    val packageName: String,
    val appName: String,
    val oldVersionName: String?,
    val oldVersionCode: Long?,
    val newVersionName: String?,
    val newVersionCode: Long?,
    val newlyRequested: List<String>,
    val newlyGranted: List<String>,
    val removedPermissions: List<String>,
    val currentRequested: List<String>,
    val currentGranted: List<String>,
) {
    val hasReportableChange: Boolean
        get() = newlyRequested.isNotEmpty() || newlyGranted.isNotEmpty()

    val versionChanged: Boolean
        get() {
            val codeChanged =
                oldVersionCode != null && newVersionCode != null && oldVersionCode != newVersionCode
            val nameChanged =
                !oldVersionName.isNullOrBlank() &&
                    !newVersionName.isNullOrBlank() &&
                    oldVersionName != newVersionName
            return codeChanged || nameChanged
        }

    val versionChangedOnly: Boolean
        get() = !hasReportableChange && versionChanged

    /**
     * Stable signature identifying this specific set of reportable permission
     * additions so repeated daily runs do not spam duplicate notifications for
     * the same unseen change.
     */
    val changeSignature: String
        get() {
            val req = newlyRequested.sorted().joinToString(",")
            val gr = newlyGranted.sorted().joinToString(",")
            return "req=[$req]|gr=[$gr]"
        }
}

/**
 * Localized plain-language templates supplied by Flutter (with calm English
 * defaults so background jobs work even before a locale sync).
 */
data class WatchNotificationTemplates(
    val channelName: String = "App permission changes",
    val channelDesc: String = "Alerts when a saved app on this phone asks for a new sensitive permission",
    val titleTemplate: String = "{appName} permissions changed",
    val singleAskedBodyTemplate: String = "{appName} now asks for {permissionName}. Review?",
    val singleAllowedBodyTemplate: String = "{permissionName} is now allowed for {appName}. Review?",
    val multipleBodyTemplate: String = "{appName} now asks for {count} new permissions, including {permissionName}. Review?",
) {
    fun toJson(): JSONObject = JSONObject().apply {
        put("channelName", channelName)
        put("channelDesc", channelDesc)
        put("titleTemplate", titleTemplate)
        put("singleAskedBodyTemplate", singleAskedBodyTemplate)
        put("singleAllowedBodyTemplate", singleAllowedBodyTemplate)
        put("multipleBodyTemplate", multipleBodyTemplate)
    }

    companion object {
        fun fromMap(map: Map<*, *>?): WatchNotificationTemplates {
            if (map == null) return WatchNotificationTemplates()
            val defaults = WatchNotificationTemplates()
            return WatchNotificationTemplates(
                channelName = (map["channelName"] as? String)?.takeIf { it.isNotBlank() }
                    ?: defaults.channelName,
                channelDesc = (map["channelDesc"] as? String)?.takeIf { it.isNotBlank() }
                    ?: defaults.channelDesc,
                titleTemplate = (map["titleTemplate"] as? String)?.takeIf { it.isNotBlank() }
                    ?: defaults.titleTemplate,
                singleAskedBodyTemplate = (map["singleAskedBodyTemplate"] as? String)
                    ?.takeIf { it.isNotBlank() } ?: defaults.singleAskedBodyTemplate,
                singleAllowedBodyTemplate = (map["singleAllowedBodyTemplate"] as? String)
                    ?.takeIf { it.isNotBlank() } ?: defaults.singleAllowedBodyTemplate,
                multipleBodyTemplate = (map["multipleBodyTemplate"] as? String)
                    ?.takeIf { it.isNotBlank() } ?: defaults.multipleBodyTemplate,
            )
        }

        fun fromJson(raw: String?): WatchNotificationTemplates {
            if (raw.isNullOrBlank()) return WatchNotificationTemplates()
            return try {
                val obj = JSONObject(raw)
                val defaults = WatchNotificationTemplates()
                WatchNotificationTemplates(
                    channelName = obj.optString("channelName").takeIf { it.isNotBlank() }
                        ?: defaults.channelName,
                    channelDesc = obj.optString("channelDesc").takeIf { it.isNotBlank() }
                        ?: defaults.channelDesc,
                    titleTemplate = obj.optString("titleTemplate").takeIf { it.isNotBlank() }
                        ?: defaults.titleTemplate,
                    singleAskedBodyTemplate = obj.optString("singleAskedBodyTemplate")
                        .takeIf { it.isNotBlank() } ?: defaults.singleAskedBodyTemplate,
                    singleAllowedBodyTemplate = obj.optString("singleAllowedBodyTemplate")
                        .takeIf { it.isNotBlank() } ?: defaults.singleAllowedBodyTemplate,
                    multipleBodyTemplate = obj.optString("multipleBodyTemplate")
                        .takeIf { it.isNotBlank() } ?: defaults.multipleBodyTemplate,
                )
            } catch (_: Throwable) {
                WatchNotificationTemplates()
            }
        }
    }
}

/**
 * Pure JVM-testable permission diff engine filtered strictly to the 26 curated
 * sensitive permissions in [AppPackageInspector.SENSITIVE_PERMISSION_SPECS].
 */
object WatchedAppsDiffEngine {
    private val orderedSensitivePermissions: List<String> =
        AppPackageInspector.SENSITIVE_PERMISSION_SPECS.map { it.permission }

    fun filterSensitivePermissions(permissions: Collection<String>): List<String> {
        if (permissions.isEmpty()) return emptyList()
        val present = permissions.toSet()
        return orderedSensitivePermissions.filter { present.contains(it) }
    }

    fun friendlyNameFor(permission: String): String {
        return AppPackageInspector.specForPermission(permission)?.title
            ?: permission.substringAfterLast('.')
                .lowercase()
                .split('_')
                .filter { it.isNotEmpty() }
                .joinToString(" ") { part -> part.replaceFirstChar { it.uppercase() } }
    }

    fun computeDiff(
        baseline: WatchedAppBaselineRecord,
        currentAppName: String?,
        currentVersionName: String?,
        currentVersionCode: Long?,
        currentRequested: Collection<String>,
        currentGranted: Collection<String>,
    ): WatchedAppDiffResult {
        val baseReq = filterSensitivePermissions(baseline.requestedSensitivePermissions).toSet()
        val baseGrant = filterSensitivePermissions(baseline.grantedSensitivePermissions).toSet()
        val currReqList = filterSensitivePermissions(currentRequested)
        val currGrantList = filterSensitivePermissions(currentGranted)
        val currReq = currReqList.toSet()

        val newlyRequested = currReqList.filter { !baseReq.contains(it) }
        val newlyRequestedSet = newlyRequested.toSet()
        val newlyGranted = currGrantList.filter {
            !baseGrant.contains(it) && !newlyRequestedSet.contains(it)
        }
        val removedPermissions = orderedSensitivePermissions.filter {
            baseReq.contains(it) && !currReq.contains(it)
        }

        val resolvedAppName = currentAppName?.takeIf { it.isNotBlank() } ?: baseline.appName

        return WatchedAppDiffResult(
            packageName = baseline.packageName,
            appName = resolvedAppName,
            oldVersionName = baseline.versionName,
            oldVersionCode = baseline.versionCode,
            newVersionName = currentVersionName,
            newVersionCode = currentVersionCode,
            newlyRequested = newlyRequested,
            newlyGranted = newlyGranted,
            removedPermissions = removedPermissions,
            currentRequested = currReqList,
            currentGranted = currGrantList,
        )
    }

    fun formatNotificationCopy(
        diff: WatchedAppDiffResult,
        templates: WatchNotificationTemplates = WatchNotificationTemplates(),
    ): Pair<String, String> {
        val title = templates.titleTemplate.replace("{appName}", diff.appName)
        val totalChanges = diff.newlyRequested.size + diff.newlyGranted.size
        val firstPerm = diff.newlyRequested.firstOrNull() ?: diff.newlyGranted.firstOrNull()
        val firstPermName = if (firstPerm != null) friendlyNameFor(firstPerm) else "a permission"

        val body = when {
            totalChanges <= 1 && diff.newlyRequested.isNotEmpty() -> {
                templates.singleAskedBodyTemplate
                    .replace("{appName}", diff.appName)
                    .replace("{permissionName}", firstPermName)
            }
            totalChanges <= 1 && diff.newlyGranted.isNotEmpty() -> {
                templates.singleAllowedBodyTemplate
                    .replace("{appName}", diff.appName)
                    .replace("{permissionName}", firstPermName)
            }
            else -> {
                templates.multipleBodyTemplate
                    .replace("{appName}", diff.appName)
                    .replace("{count}", totalChanges.toString())
                    .replace("{permissionName}", firstPermName)
            }
        }
        return title to body
    }

    fun serializeBaselines(baselines: List<WatchedAppBaselineRecord>): String {
        val array = JSONArray()
        for (item in baselines) {
            val obj = JSONObject().apply {
                put("packageName", item.packageName)
                put("appName", item.appName)
                put("receiptId", item.receiptId)
                put("baselineCapturedAtMs", item.baselineCapturedAtMs)
                if (item.versionName != null) put("versionName", item.versionName)
                if (item.versionCode != null) put("versionCode", item.versionCode)
                put("requestedSensitivePermissions", JSONArray(item.requestedSensitivePermissions))
                put("grantedSensitivePermissions", JSONArray(item.grantedSensitivePermissions))
            }
            array.put(obj)
        }
        return array.toString()
    }

    fun deserializeBaselines(rawJson: String?): List<WatchedAppBaselineRecord> {
        if (rawJson.isNullOrBlank()) return emptyList()
        return try {
            val array = JSONArray(rawJson)
            val result = mutableListOf<WatchedAppBaselineRecord>()
            for (i in 0 until array.length()) {
                val obj = array.optJSONObject(i) ?: continue
                val pkg = obj.optString("packageName").trim()
                if (!CompanionContract.isValidAndroidPackageName(pkg)) continue
                val appName = obj.optString("appName").takeIf { it.isNotBlank() } ?: pkg
                val receiptId = obj.optString("receiptId")
                val capturedAtMs = obj.optLong("baselineCapturedAtMs", 0L)
                val versionName = if (obj.has("versionName") && !obj.isNull("versionName")) {
                    obj.optString("versionName").takeIf { it.isNotBlank() }
                } else {
                    null
                }
                val versionCode = if (obj.has("versionCode") && !obj.isNull("versionCode")) {
                    obj.optLong("versionCode")
                } else {
                    null
                }
                val requested = jsonStringList(obj.optJSONArray("requestedSensitivePermissions"))
                val granted = jsonStringList(obj.optJSONArray("grantedSensitivePermissions"))
                result.add(
                    WatchedAppBaselineRecord(
                        packageName = pkg,
                        appName = appName,
                        receiptId = receiptId,
                        baselineCapturedAtMs = capturedAtMs,
                        versionName = versionName,
                        versionCode = versionCode,
                        requestedSensitivePermissions = filterSensitivePermissions(requested),
                        grantedSensitivePermissions = filterSensitivePermissions(granted),
                    ),
                )
            }
            result
        } catch (_: Throwable) {
            emptyList()
        }
    }

    fun parseBaselinesFromChannel(rawList: List<*>?): List<WatchedAppBaselineRecord> {
        if (rawList.isNullOrEmpty()) return emptyList()
        val result = mutableListOf<WatchedAppBaselineRecord>()
        for (entry in rawList) {
            val map = entry as? Map<*, *> ?: continue
            val pkg = (map["packageName"] as? String)?.trim() ?: continue
            if (!CompanionContract.isValidAndroidPackageName(pkg)) continue
            val appName = (map["appName"] as? String)?.takeIf { it.isNotBlank() } ?: pkg
            val receiptId = (map["receiptId"] as? String) ?: ""
            val capturedAtMs = (map["baselineCapturedAtMs"] as? Number)?.toLong() ?: 0L
            val versionName = (map["versionName"] as? String)?.takeIf { it.isNotBlank() }
            val versionCode = (map["versionCode"] as? Number)?.toLong()
            val req = (map["requestedSensitivePermissions"] as? List<*>)
                ?.mapNotNull { it as? String }
                .orEmpty()
            val grant = (map["grantedSensitivePermissions"] as? List<*>)
                ?.mapNotNull { it as? String }
                .orEmpty()
            result.add(
                WatchedAppBaselineRecord(
                    packageName = pkg,
                    appName = appName,
                    receiptId = receiptId,
                    baselineCapturedAtMs = capturedAtMs,
                    versionName = versionName,
                    versionCode = versionCode,
                    requestedSensitivePermissions = filterSensitivePermissions(req),
                    grantedSensitivePermissions = filterSensitivePermissions(grant),
                ),
            )
        }
        return result
    }

    private fun jsonStringList(array: JSONArray?): List<String> {
        if (array == null) return emptyList()
        val list = mutableListOf<String>()
        for (i in 0 until array.length()) {
            val s = array.optString(i)
            if (s.isNotBlank()) list.add(s)
        }
        return list
    }
}

/**
 * Local-only SharedPreferences mirror of watched app baselines synced from
 * Flutter's SQLite store so [WatchedAppsJobService] can inspect permissions in
 * <15ms without booting a headless Flutter engine isolate.
 */
object WatchedAppsStore {
    private const val PREFS_NAME = "enprive_watched_apps_monitor"
    private const val KEY_ENABLED = "watch_enabled"
    private const val KEY_BASELINES = "baselines_json"
    private const val KEY_TEMPLATES = "templates_json"
    private const val KEY_NOTIFIED = "notified_signatures_json"

    fun syncFromFlutter(
        context: Context,
        enabled: Boolean,
        baselines: List<WatchedAppBaselineRecord>,
        templates: WatchNotificationTemplates?,
    ) {
        try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val editor = prefs.edit()
                .putBoolean(KEY_ENABLED, enabled)
                .putString(KEY_BASELINES, WatchedAppsDiffEngine.serializeBaselines(baselines))
            if (templates != null) {
                editor.putString(KEY_TEMPLATES, templates.toJson().toString())
            }

            // Prune notified signatures for packages that are no longer watched
            // or whose baseline just updated (baseline diff is now clean).
            val activePkgs = baselines.map { it.packageName }.toSet()
            val existingNotified = readNotifiedMap(prefs)
            val pruned = JSONObject()
            val keys = existingNotified.keys()
            while (keys.hasNext()) {
                val pkg = keys.next()
                if (activePkgs.contains(pkg)) {
                    pruned.put(pkg, existingNotified.optString(pkg))
                }
            }
            editor.putString(KEY_NOTIFIED, pruned.toString())
            editor.apply()
        } catch (e: Throwable) {
            Log.w("EnpriveWatch", "Failed syncing watched apps store (${e.javaClass.simpleName})")
        }
    }

    fun isEnabled(context: Context): Boolean {
        return try {
            context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                .getBoolean(KEY_ENABLED, false)
        } catch (_: Throwable) {
            false
        }
    }

    fun readBaselines(context: Context): List<WatchedAppBaselineRecord> {
        return try {
            val raw = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                .getString(KEY_BASELINES, null)
            WatchedAppsDiffEngine.deserializeBaselines(raw)
        } catch (_: Throwable) {
            emptyList()
        }
    }

    fun readTemplates(context: Context): WatchNotificationTemplates {
        return try {
            val raw = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                .getString(KEY_TEMPLATES, null)
            WatchNotificationTemplates.fromJson(raw)
        } catch (_: Throwable) {
            WatchNotificationTemplates()
        }
    }

    fun updateBaselineVersionOnly(
        context: Context,
        packageName: String,
        newVersionName: String?,
        newVersionCode: Long?,
    ) {
        try {
            val baselines = readBaselines(context)
            var changed = false
            val updated = baselines.map { item ->
                if (item.packageName == packageName) {
                    changed = true
                    item.copy(
                        versionName = newVersionName ?: item.versionName,
                        versionCode = newVersionCode ?: item.versionCode,
                    )
                } else {
                    item
                }
            }
            if (changed) {
                context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
                    .edit()
                    .putString(KEY_BASELINES, WatchedAppsDiffEngine.serializeBaselines(updated))
                    .apply()
            }
        } catch (_: Throwable) {
        }
    }

    fun getLastNotifiedSignature(context: Context, packageName: String): String? {
        return try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val map = readNotifiedMap(prefs)
            map.optString(packageName).takeIf { it.isNotBlank() }
        } catch (_: Throwable) {
            null
        }
    }

    fun markNotified(context: Context, packageName: String, signature: String) {
        try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            val map = readNotifiedMap(prefs)
            map.put(packageName, signature)
            prefs.edit().putString(KEY_NOTIFIED, map.toString()).apply()
        } catch (_: Throwable) {
        }
    }

    fun clearNotified(context: Context, packageName: String?) {
        try {
            val prefs = context.getSharedPreferences(PREFS_NAME, Context.MODE_PRIVATE)
            if (packageName.isNullOrBlank()) {
                prefs.edit().remove(KEY_NOTIFIED).apply()
            } else {
                val map = readNotifiedMap(prefs)
                map.remove(packageName)
                prefs.edit().putString(KEY_NOTIFIED, map.toString()).apply()
            }
        } catch (_: Throwable) {
        }
    }

    private fun readNotifiedMap(prefs: android.content.SharedPreferences): JSONObject {
        val raw = prefs.getString(KEY_NOTIFIED, null)
        return if (raw.isNullOrBlank()) {
            JSONObject()
        } else {
            try {
                JSONObject(raw)
            } catch (_: Throwable) {
                JSONObject()
            }
        }
    }
}

/**
 * Schedules or cancels Enprive's daily battery-friendly [WatchedAppsJobService]
 * (`JOB_ID = 49102`) using Android's native [JobScheduler].
 */
object WatchedAppsScheduler {
    const val JOB_ID = 49102
    const val PERIOD_MS = 24L * 60L * 60L * 1000L
    const val FLEX_MS = 3L * 60L * 60L * 1000L

    fun syncSchedule(context: Context) {
        val scheduler = context.getSystemService(Context.JOB_SCHEDULER_SERVICE) as? JobScheduler
            ?: return
        val enabled = WatchedAppsStore.isEnabled(context)
        val baselines = WatchedAppsStore.readBaselines(context)

        if (!enabled || baselines.isEmpty()) {
            scheduler.cancel(JOB_ID)
            return
        }

        val existing = scheduler.getPendingJob(JOB_ID)
        if (existing != null) {
            return
        }

        val component = ComponentName(context, WatchedAppsJobService::class.java)
        val builder = JobInfo.Builder(JOB_ID, component)
            .setPeriodic(PERIOD_MS, FLEX_MS)
            .setRequiredNetworkType(JobInfo.NETWORK_TYPE_NONE)
            .setRequiresBatteryNotLow(true)

        val hasBootPerm = context.checkSelfPermission(Manifest.permission.RECEIVE_BOOT_COMPLETED) ==
            PackageManager.PERMISSION_GRANTED
        if (hasBootPerm) {
            builder.setPersisted(true)
        }

        try {
            scheduler.schedule(builder.build())
        } catch (e: Throwable) {
            Log.w("EnpriveWatch", "JobScheduler schedule failed (${e.javaClass.simpleName})")
        }
    }
}

/**
 * Local Android notification helper for watched-app permission change alerts.
 */
object PermissionChangeNotifier {
    const val CHANNEL_ID = "enprive_permission_changes"
    const val ACTION_OPEN_CHANGE_ALERT = "com.mitechdlin.enprive.action.OPEN_CHANGE_ALERT"
    const val EXTRA_PACKAGE_NAME = "com.mitechdlin.enprive.extra.CHANGED_PACKAGE_NAME"
    private const val NOTIFICATION_ID_BASE = 49200

    fun notificationIdForPackage(packageName: String): Int {
        return NOTIFICATION_ID_BASE + (packageName.hashCode() and 0x7FFF)
    }

    fun isNotificationPermissionGranted(context: Context): Boolean {
        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.TIRAMISU) {
            context.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) ==
                PackageManager.PERMISSION_GRANTED
        } else {
            true
        }
    }

    fun canPostNotifications(context: Context): Boolean {
        if (!isNotificationPermissionGranted(context)) return false
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
            ?: return false
        return nm.areNotificationsEnabled()
    }

    fun ensureChannel(context: Context, templates: WatchNotificationTemplates) {
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
            ?: return
        val channel = NotificationChannel(
            CHANNEL_ID,
            templates.channelName,
            NotificationManager.IMPORTANCE_DEFAULT,
        ).apply {
            description = templates.channelDesc
            enableVibration(false)
        }
        nm.createNotificationChannel(channel)
    }

    fun postChangeNotification(
        context: Context,
        diff: WatchedAppDiffResult,
        templates: WatchNotificationTemplates,
    ): Boolean {
        if (!diff.hasReportableChange || !canPostNotifications(context)) return false
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
            ?: return false
        ensureChannel(context, templates)

        val (title, body) = WatchedAppsDiffEngine.formatNotificationCopy(diff, templates)
        val launchIntent = Intent(ACTION_OPEN_CHANGE_ALERT).apply {
            component = ComponentName(context.packageName, MainActivity::class.java.name)
            addFlags(
                Intent.FLAG_ACTIVITY_NEW_TASK or
                    Intent.FLAG_ACTIVITY_SINGLE_TOP or
                    Intent.FLAG_ACTIVITY_CLEAR_TOP,
            )
            putExtra(EXTRA_PACKAGE_NAME, diff.packageName)
        }
        val notifId = notificationIdForPackage(diff.packageName)
        val pendingIntent = PendingIntent.getActivity(
            context,
            notifId,
            launchIntent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )

        val notification = Notification.Builder(context, CHANNEL_ID)
            .setSmallIcon(R.drawable.ic_qs_enprive_check)
            .setContentTitle(title)
            .setContentText(body)
            .setStyle(Notification.BigTextStyle().bigText(body))
            .setAutoCancel(true)
            .setContentIntent(pendingIntent)
            .setCategory(Notification.CATEGORY_STATUS)
            .build()

        return try {
            nm.notify(notifId, notification)
            true
        } catch (e: SecurityException) {
            Log.w("EnpriveWatch", "Notification permission denied (${e.javaClass.simpleName})")
            false
        } catch (e: Throwable) {
            Log.w("EnpriveWatch", "Failed posting change notification (${e.javaClass.simpleName})")
            false
        }
    }

    fun cancelNotification(context: Context, packageName: String?) {
        val nm = context.getSystemService(Context.NOTIFICATION_SERVICE) as? NotificationManager
            ?: return
        if (packageName.isNullOrBlank()) {
            nm.cancelAll()
        } else {
            nm.cancel(notificationIdForPackage(packageName))
        }
    }
}

/**
 * Coordinates on-device inspection of watched apps from [WatchedAppsJobService]
 * or runtime [Intent.ACTION_PACKAGE_REPLACED] broadcasts. Zero network access.
 */
object WatchedAppsRunner {
    fun checkAllWatchedApps(
        context: Context,
        postNotifications: Boolean = true,
    ): List<WatchedAppDiffResult> {
        if (!WatchedAppsStore.isEnabled(context)) return emptyList()
        val baselines = WatchedAppsStore.readBaselines(context)
        if (baselines.isEmpty()) return emptyList()

        val templates = WatchedAppsStore.readTemplates(context)
        val changed = mutableListOf<WatchedAppDiffResult>()
        for (baseline in baselines) {
            val diff = evaluateBaseline(context, baseline, templates, postNotifications)
            if (diff != null && diff.hasReportableChange) {
                changed.add(diff)
            }
        }
        return changed
    }

    fun checkSinglePackage(
        context: Context,
        packageName: String,
        postNotifications: Boolean = true,
    ): WatchedAppDiffResult? {
        if (!WatchedAppsStore.isEnabled(context)) return null
        val baseline = WatchedAppsStore.readBaselines(context)
            .firstOrNull { it.packageName == packageName }
            ?: return null
        val templates = WatchedAppsStore.readTemplates(context)
        return evaluateBaseline(context, baseline, templates, postNotifications)
    }

    private fun evaluateBaseline(
        context: Context,
        baseline: WatchedAppBaselineRecord,
        templates: WatchNotificationTemplates,
        postNotifications: Boolean,
    ): WatchedAppDiffResult? {
        val snapshot = try {
            AppPackageInspector.inspectRawPermissionSnapshot(
                context.packageManager,
                baseline.packageName,
            )
        } catch (_: Throwable) {
            null
        } ?: return null

        val currentAppName = snapshot["appName"] as? String
        val currentVersionName = snapshot["versionName"] as? String
        val currentVersionCode = (snapshot["versionCode"] as? Number)?.toLong()
        val currentRequested = (snapshot["requestedPermissions"] as? List<*>)
            ?.mapNotNull { it as? String }
            .orEmpty()
        val currentGranted = (snapshot["grantedPermissions"] as? List<*>)
            ?.mapNotNull { it as? String }
            .orEmpty()

        val diff = WatchedAppsDiffEngine.computeDiff(
            baseline = baseline,
            currentAppName = currentAppName,
            currentVersionName = currentVersionName,
            currentVersionCode = currentVersionCode,
            currentRequested = currentRequested,
            currentGranted = currentGranted,
        )

        if (diff.versionChangedOnly) {
            WatchedAppsStore.updateBaselineVersionOnly(
                context = context,
                packageName = baseline.packageName,
                newVersionName = diff.newVersionName,
                newVersionCode = diff.newVersionCode,
            )
            return diff
        }

        if (diff.hasReportableChange && postNotifications) {
            val sig = diff.changeSignature
            val lastSig = WatchedAppsStore.getLastNotifiedSignature(context, baseline.packageName)
            if (lastSig != sig) {
                val posted = PermissionChangeNotifier.postChangeNotification(
                    context = context,
                    diff = diff,
                    templates = templates,
                )
                if (posted) {
                    WatchedAppsStore.markNotified(context, baseline.packageName, sig)
                }
            }
        }

        return diff
    }
}

/**
 * Pure native Android [JobService] (`JOB_ID = 49102`) performing daily on-device
 * permission diff checks for saved apps without booting a Flutter isolate.
 */
class WatchedAppsJobService : JobService() {
    @Volatile
    private var cancelled = false
    private val executor = Executors.newSingleThreadExecutor()

    override fun onStartJob(params: JobParameters?): Boolean {
        cancelled = false
        executor.execute {
            try {
                if (!cancelled) {
                    WatchedAppsRunner.checkAllWatchedApps(
                        context = applicationContext,
                        postNotifications = true,
                    )
                }
            } catch (e: Throwable) {
                Log.w("EnpriveWatch", "WatchedAppsJobService error (${e.javaClass.simpleName})")
            } finally {
                jobFinished(params, false)
            }
        }
        return true
    }

    override fun onStopJob(params: JobParameters?): Boolean {
        cancelled = true
        return false
    }

    override fun onDestroy() {
        executor.shutdownNow()
        super.onDestroy()
    }
}
