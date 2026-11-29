package com.example.enprive

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class WatchedAppsDiffEngineTest {
    private fun baseline(
        requested: List<String> = emptyList(),
        granted: List<String> = emptyList(),
        versionName: String? = "1.0",
        versionCode: Long? = 1L,
    ): WatchedAppBaselineRecord = WatchedAppBaselineRecord(
        packageName = "com.enprive.testtarget.calmmath",
        appName = "CalmMath",
        receiptId = "rec_1",
        baselineCapturedAtMs = 1795824000000L,
        versionName = versionName,
        versionCode = versionCode,
        requestedSensitivePermissions = requested,
        grantedSensitivePermissions = granted,
    )

    @Test
    fun `detects newly requested sensitive permission and ignores non-sensitive permissions`() {
        val diff = WatchedAppsDiffEngine.computeDiff(
            baseline = baseline(),
            currentAppName = "CalmMath",
            currentVersionName = "2.0",
            currentVersionCode = 2L,
            currentRequested = listOf(
                "android.permission.INTERNET",
                "android.permission.WAKE_LOCK",
                "android.permission.ACCESS_FINE_LOCATION",
            ),
            currentGranted = listOf("android.permission.INTERNET"),
        )

        assertTrue(diff.hasReportableChange)
        assertTrue(diff.versionChanged)
        assertFalse(diff.versionChangedOnly)
        assertEquals(listOf("android.permission.ACCESS_FINE_LOCATION"), diff.newlyRequested)
        assertTrue(diff.newlyGranted.isEmpty())
        assertTrue(diff.removedPermissions.isEmpty())

        val (title, body) = WatchedAppsDiffEngine.formatNotificationCopy(diff)
        assertEquals("CalmMath permissions changed", title)
        assertEquals("CalmMath now asks for Precise location. Review?", body)
    }

    @Test
    fun `detects newly granted sensitive permission when previously requested and denied`() {
        val diff = WatchedAppsDiffEngine.computeDiff(
            baseline = baseline(
                requested = listOf("android.permission.CAMERA"),
                granted = emptyList(),
            ),
            currentAppName = "CalmMath",
            currentVersionName = "1.0",
            currentVersionCode = 1L,
            currentRequested = listOf("android.permission.CAMERA"),
            currentGranted = listOf("android.permission.CAMERA"),
        )

        assertTrue(diff.hasReportableChange)
        assertTrue(diff.newlyRequested.isEmpty())
        assertEquals(listOf("android.permission.CAMERA"), diff.newlyGranted)

        val (_, body) = WatchedAppsDiffEngine.formatNotificationCopy(diff)
        assertEquals("Camera is now allowed for CalmMath. Review?", body)
    }

    @Test
    fun `removed permission alone does not trigger reportable alert`() {
        val diff = WatchedAppsDiffEngine.computeDiff(
            baseline = baseline(requested = listOf("android.permission.RECORD_AUDIO")),
            currentAppName = "CalmMath",
            currentVersionName = "1.1",
            currentVersionCode = 2L,
            currentRequested = emptyList(),
            currentGranted = emptyList(),
        )

        assertFalse(diff.hasReportableChange)
        assertTrue(diff.versionChangedOnly)
        assertEquals(listOf("android.permission.RECORD_AUDIO"), diff.removedPermissions)
    }

    @Test
    fun `version change only produces no reportable change`() {
        val diff = WatchedAppsDiffEngine.computeDiff(
            baseline = baseline(),
            currentAppName = "CalmMath",
            currentVersionName = "1.0.1",
            currentVersionCode = 2L,
            currentRequested = listOf("android.permission.VIBRATE"),
            currentGranted = emptyList(),
        )

        assertFalse(diff.hasReportableChange)
        assertTrue(diff.versionChanged)
        assertTrue(diff.versionChangedOnly)
    }

    @Test
    fun `unchanged permissions and version produces no change`() {
        val diff = WatchedAppsDiffEngine.computeDiff(
            baseline = baseline(
                requested = listOf("android.permission.CAMERA"),
                granted = listOf("android.permission.CAMERA"),
            ),
            currentAppName = "CalmMath",
            currentVersionName = "1.0",
            currentVersionCode = 1L,
            currentRequested = listOf("android.permission.CAMERA"),
            currentGranted = listOf("android.permission.CAMERA"),
        )

        assertFalse(diff.hasReportableChange)
        assertFalse(diff.versionChanged)
        assertFalse(diff.versionChangedOnly)
    }

    @Test
    fun `multiple permission additions format plural notification copy`() {
        val diff = WatchedAppsDiffEngine.computeDiff(
            baseline = baseline(),
            currentAppName = "CalmMath",
            currentVersionName = "2.0",
            currentVersionCode = 2L,
            currentRequested = listOf(
                "android.permission.ACCESS_FINE_LOCATION",
                "android.permission.RECORD_AUDIO",
            ),
            currentGranted = emptyList(),
        )

        assertTrue(diff.hasReportableChange)
        val (_, body) = WatchedAppsDiffEngine.formatNotificationCopy(diff)
        assertEquals(
            "CalmMath now asks for 2 new permissions, including Precise location. Review?",
            body,
        )
    }

    @Test
    fun `parseBaselinesFromChannel validates packages, filters sensitive permissions, and preserves version metadata`() {
        val parsed = WatchedAppsDiffEngine.parseBaselinesFromChannel(
            listOf(
                mapOf(
                    "packageName" to "com.enprive.testtarget.calmmath",
                    "appName" to "CalmMath",
                    "receiptId" to "rec_1",
                    "baselineCapturedAtMs" to 1795824000000L,
                    "versionName" to "1.0",
                    "versionCode" to 1,
                    "requestedSensitivePermissions" to listOf(
                        "android.permission.ACCESS_FINE_LOCATION",
                        "android.permission.INTERNET",
                    ),
                    "grantedSensitivePermissions" to listOf(
                        "android.permission.ACCESS_FINE_LOCATION",
                        "android.permission.WAKE_LOCK",
                    ),
                ),
                mapOf(
                    "packageName" to "not a valid package!",
                    "appName" to "Invalid",
                ),
            ),
        )

        assertEquals(1, parsed.size)
        assertEquals("com.enprive.testtarget.calmmath", parsed[0].packageName)
        assertEquals("CalmMath", parsed[0].appName)
        assertEquals("1.0", parsed[0].versionName)
        assertEquals(1L, parsed[0].versionCode)
        assertEquals(
            listOf("android.permission.ACCESS_FINE_LOCATION"),
            parsed[0].requestedSensitivePermissions,
        )
        assertEquals(
            listOf("android.permission.ACCESS_FINE_LOCATION"),
            parsed[0].grantedSensitivePermissions,
        )

        val diffA = WatchedAppsDiffEngine.computeDiff(
            baseline = baseline(),
            currentAppName = "CalmMath",
            currentVersionName = "2.0",
            currentVersionCode = 2L,
            currentRequested = listOf(
                "android.permission.RECORD_AUDIO",
                "android.permission.ACCESS_FINE_LOCATION",
            ),
            currentGranted = emptyList(),
        )
        val diffB = WatchedAppsDiffEngine.computeDiff(
            baseline = baseline(),
            currentAppName = "CalmMath",
            currentVersionName = "2.0",
            currentVersionCode = 2L,
            currentRequested = listOf(
                "android.permission.ACCESS_FINE_LOCATION",
                "android.permission.RECORD_AUDIO",
            ),
            currentGranted = emptyList(),
        )
        assertEquals(diffA.changeSignature, diffB.changeSignature)
    }
}
