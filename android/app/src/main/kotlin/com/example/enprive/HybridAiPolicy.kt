package com.example.enprive

import com.google.firebase.ai.InferenceMode
import com.google.firebase.ai.InferenceSource
import com.google.firebase.ai.OnDeviceModelOption
import com.google.firebase.ai.OnDeviceModelStatus
import com.google.firebase.ai.type.PublicPreviewAPI
import com.google.firebase.ai.type.ThinkingLevel
import java.util.concurrent.atomic.AtomicBoolean
import java.util.concurrent.atomic.AtomicReference
import kotlinx.coroutines.CancellationException
import kotlinx.coroutines.Job
import kotlinx.coroutines.coroutineScope
import kotlinx.coroutines.delay
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.launch
import kotlinx.coroutines.withTimeout

/**
 * Pure routing and provenance helpers for hybrid Firebase AI Logic execution.
 * Kept Android-framework-free so JVM unit tests verify consent and provenance
 * guarantees without emulator dependencies.
 */
@OptIn(PublicPreviewAPI::class)
object HybridAiPolicy {
    /**
     * Explicit cloud & on-device inference timeout budgets (D2 remediation):
     * - First-response timeout (20s): aborts silent App Check / TLS / handshake stalls quickly.
     * - Total-operation timeout (45s): caps total streaming collection wall-clock time.
     */
    const val CLOUD_FIRST_RESPONSE_TIMEOUT_MS: Long = 20_000L
    const val CLOUD_TOTAL_TIMEOUT_MS: Long = 45_000L
    const val ON_DEVICE_FIRST_RESPONSE_TIMEOUT_MS: Long = 20_000L
    const val ON_DEVICE_TOTAL_TIMEOUT_MS: Long = 45_000L

    /**
     * Explicit [CancellationException] raised when the user cancels an active check.
     */
    class UserAnalysisCancelledException(
        message: String = "Analysis cancelled by user.",
    ) : CancellationException(message)

    /**
     * Explicit [CancellationException] raised when either first-response or total
     * stream timeout expires, ensuring timeout propagates as cancellation cleanly.
     */
    class AnalysisTimeoutCancellationException(
        val isFirstResponseTimeout: Boolean,
        message: String,
    ) : CancellationException(message)

    /**
     * Validated default thinking level for Gemini 3.8 cloud requests.
     * Note: `gemini-3.8-flash` does not support `ThinkingLevel.MINIMAL`.
     */
    val CLOUD_THINKING_LEVEL: ThinkingLevel = ThinkingLevel.LOW

    /**
     * Upfront decision for attaching explicit `thinkingConfig` before the sole
     * model-generation attempt. Gemini 3.x models always use dynamic thinking;
     * [OMIT_THINKING_CONFIG] leaves out explicit `thinkingConfig` rather than
     * disabling model thinking.
     */
    enum class ThinkingPolicyDecision {
        ENABLE_THINKING_LEVEL,
        OMIT_THINKING_CONFIG,
        UNSUPPORTED_CONFIGURATION
    }

    /**
     * Explicit on-device Gemini Nano readiness states exposed across the native
     * bridge so the UI and logs never collapse downloadable, downloading,
     * unsupported, and error states together.
     */
    enum class OnDeviceAvailabilityState(val wireValue: String) {
        UNAVAILABLE("UNAVAILABLE"),
        DOWNLOADABLE("DOWNLOADABLE"),
        DOWNLOADING("DOWNLOADING"),
        AVAILABLE("AVAILABLE"),
        ERROR("ERROR");

        val isSupported: Boolean
            get() = this == AVAILABLE || this == DOWNLOADABLE || this == DOWNLOADING
    }

    /**
     * Result of probing AICore model options (preferring [OnDeviceModelOption.PREVIEW]
     * for Gemini Nano 4 preview and falling back to [OnDeviceModelOption.STABLE]
     * for devices serving Gemini Nano 4/3/2 on the stable channel).
     */
    data class OnDeviceOptionResolution(
        val state: OnDeviceAvailabilityState,
        val modelOption: OnDeviceModelOption?,
        val errorCode: String? = null,
        val diagnosticReason: String,
    ) {
        val modelCategory: String
            get() = when (modelOption) {
                OnDeviceModelOption.PREVIEW -> "PREVIEW"
                OnDeviceModelOption.PREVIEW_FAST -> "PREVIEW_FAST"
                OnDeviceModelOption.STABLE -> "STABLE"
                else -> "NONE"
            }
    }

    /**
     * Maps an SDK [OnDeviceModelStatus] to [OnDeviceAvailabilityState].
     */
    fun mapModelStatus(status: OnDeviceModelStatus?): OnDeviceAvailabilityState = when (status) {
        OnDeviceModelStatus.AVAILABLE -> OnDeviceAvailabilityState.AVAILABLE
        OnDeviceModelStatus.DOWNLOADABLE -> OnDeviceAvailabilityState.DOWNLOADABLE
        OnDeviceModelStatus.DOWNLOADING -> OnDeviceAvailabilityState.DOWNLOADING
        else -> OnDeviceAvailabilityState.UNAVAILABLE
    }

    /**
     * Selects the best available [OnDeviceModelOption] given probe results for
     * [OnDeviceModelOption.PREVIEW] and [OnDeviceModelOption.STABLE].
     *
     * Rules:
     * 1. If `PREVIEW` is supported (`AVAILABLE`, `DOWNLOADING`, or `DOWNLOADABLE`),
     *    select `PREVIEW` so Gemini Nano 4 Full [Preview] is used when offered.
     * 2. Otherwise, if `STABLE` is supported, select `STABLE` so devices offering
     *    Gemini Nano on the stable channel (including Pixel 9 / Nano 3 and devices
     *    serving Nano 4 on stable) work without falsely reporting unsupported.
     * 3. If both probes cleanly report `UNAVAILABLE`, return `UNAVAILABLE`.
     * 4. If probing throws an unexpected error and neither option is supported,
     *    return `ERROR` with a sanitized error code so testers can diagnose why.
     */
    fun resolvePreferredModelOption(
        previewStatus: OnDeviceModelStatus?,
        stableStatus: OnDeviceModelStatus?,
        previewError: Throwable? = null,
        stableError: Throwable? = null,
    ): OnDeviceOptionResolution {
        val mappedPreview = if (previewError == null && previewStatus != null) {
            mapModelStatus(previewStatus)
        } else {
            null
        }
        if (mappedPreview != null && mappedPreview.isSupported) {
            return OnDeviceOptionResolution(
                state = mappedPreview,
                modelOption = OnDeviceModelOption.PREVIEW,
                diagnosticReason = "AICore PREVIEW model status is ${mappedPreview.wireValue}.",
            )
        }

        val mappedStable = if (stableError == null && stableStatus != null) {
            mapModelStatus(stableStatus)
        } else {
            null
        }
        if (mappedStable != null && mappedStable.isSupported) {
            return OnDeviceOptionResolution(
                state = mappedStable,
                modelOption = OnDeviceModelOption.STABLE,
                diagnosticReason = "AICore PREVIEW unavailable; using STABLE model (${mappedStable.wireValue}).",
            )
        }

        val terminalError = stableError ?: previewError
        if (terminalError != null) {
            val code = terminalError.javaClass.simpleName.ifBlank { "AICORE_CHECK_ERROR" }
            if (isUnsupportedDeviceThrowable(terminalError)) {
                return OnDeviceOptionResolution(
                    state = OnDeviceAvailabilityState.UNAVAILABLE,
                    modelOption = null,
                    errorCode = code,
                    diagnosticReason = "On-device model unsupported on this device ($code).",
                )
            }
            return OnDeviceOptionResolution(
                state = OnDeviceAvailabilityState.ERROR,
                modelOption = null,
                errorCode = code,
                diagnosticReason = "AICore availability check failed ($code).",
            )
        }

        return OnDeviceOptionResolution(
            state = OnDeviceAvailabilityState.UNAVAILABLE,
            modelOption = null,
            diagnosticReason = "Neither PREVIEW nor STABLE on-device model is available on this device.",
        )
    }

    private fun isUnsupportedDeviceThrowable(error: Throwable): Boolean {
        val name = error.javaClass.simpleName
        val msg = error.message ?: ""
        return name.contains("NotAvailable", ignoreCase = true) ||
            msg.contains("not available", ignoreCase = true) ||
            msg.contains("not supported", ignoreCase = true) ||
            msg.contains("unsupported", ignoreCase = true)
    }

    /**
     * Computes a clamped download percentage (0..100) from byte counters, or
     * returns `null` when total size is unknown (`bytesToDownload <= 0`).
     */
    fun computeDownloadPercent(
        totalBytesDownloaded: Long,
        bytesToDownload: Long,
    ): Int? {
        if (bytesToDownload <= 0L) return null
        val clampedDownloaded = totalBytesDownloaded.coerceAtLeast(0L)
        if (clampedDownloaded >= bytesToDownload) return 100
        return ((clampedDownloaded * 100L) / bytesToDownload).toInt().coerceIn(0, 100)
    }

    /**
     * Builds an honest, mode-accurate timeout message for Flutter error replies.
     */
    fun timeoutErrorMessage(mode: InferenceMode): String = when (mode) {
        InferenceMode.ONLY_ON_DEVICE -> "On-device AI timed out before completing."
        InferenceMode.ONLY_IN_CLOUD -> "Cloud AI timed out before completing."
        else -> "AI analysis timed out before completing."
    }

    /**
     * Classifies ordinary non-cancellation exceptions into normalized status
     * metadata so on-device AICore errors (busy, quota, background blocked,
     * token limit, unavailable) are reported accurately without leaking text.
     */
    fun classifyFailure(
        e: Throwable,
        mode: InferenceMode? = null,
    ): TerminalFailureInfo {
        val className = e.javaClass.simpleName.ifBlank { "Exception" }
        val msg = e.message?.trim().orEmpty()
        val combined = "$className $msg".lowercase()

        if (combined.contains("per_app_battery_use_quota_exceeded") ||
            combined.contains("battery_use_quota")
        ) {
            return TerminalFailureInfo(
                status = "busy",
                isUnavailable = false,
                errorCode = "AICORE_QUOTA_EXCEEDED",
                message = "On-device AI reached its device battery quota right now.",
            )
        }
        if (combined.contains("errorcode.busy") ||
            (mode == InferenceMode.ONLY_ON_DEVICE && combined.contains("busy"))
        ) {
            return TerminalFailureInfo(
                status = "busy",
                isUnavailable = false,
                errorCode = "AICORE_BUSY",
                message = "On-device AI is busy right now. Try again in a moment.",
            )
        }
        if (combined.contains("background_use_blocked")) {
            return TerminalFailureInfo(
                status = "unavailable",
                isUnavailable = true,
                errorCode = "AICORE_BACKGROUND_BLOCKED",
                message = "Keep Enprive open on screen while running on-device AI.",
            )
        }
        if (mode == InferenceMode.ONLY_ON_DEVICE &&
            (combined.contains("token") && (combined.contains("limit") || combined.contains("exceed") || combined.contains("4000")))
        ) {
            return TerminalFailureInfo(
                status = "unavailable",
                isUnavailable = true,
                errorCode = "ON_DEVICE_TOKEN_LIMIT",
                message = "This policy is too detailed for on-device AI processing.",
            )
        }

        val isUnavailable =
            className.contains("NotAvailable", ignoreCase = true) ||
                msg.contains("not available", ignoreCase = true)
        return TerminalFailureInfo(
            status = if (isUnavailable) "unavailable" else "failed",
            isUnavailable = isUnavailable,
            errorCode = className,
            message = msg.ifEmpty { "Analysis unavailable on this device" },
        )
    }

    /**
     * Extracts the first balanced JSON object (`{ ... }`) from a model response,
     * handling optional markdown fences and surrounding prose while preserving
     * exact strings and never inventing or modifying JSON content.
     */
    fun extractJsonObject(raw: String): String? {
        var trimmed = raw.trim()
        if (trimmed.isEmpty()) return null

        val fenceStart = trimmed.indexOf("```")
        if (fenceStart >= 0) {
            val afterOpeningFence = trimmed.indexOf('\n', fenceStart)
            val fenceEnd = if (afterOpeningFence >= 0) {
                trimmed.indexOf("```", afterOpeningFence + 1)
            } else {
                -1
            }
            if (afterOpeningFence >= 0 && fenceEnd > afterOpeningFence) {
                trimmed = trimmed.substring(afterOpeningFence + 1, fenceEnd).trim()
            } else {
                trimmed = trimmed
                    .removePrefix("```json")
                    .removePrefix("```JSON")
                    .removePrefix("```")
                    .removeSuffix("```")
                    .trim()
            }
        }

        val startIndex = trimmed.indexOf('{')
        if (startIndex < 0) return null

        var depth = 0
        var inString = false
        var escaped = false
        for (i in startIndex until trimmed.length) {
            val ch = trimmed[i]
            if (inString) {
                if (escaped) {
                    escaped = false
                } else if (ch == '\\') {
                    escaped = true
                } else if (ch == '"') {
                    inString = false
                }
            } else {
                when (ch) {
                    '"' -> inString = true
                    '{' -> depth++
                    '}' -> {
                        depth--
                        if (depth == 0) {
                            return trimmed.substring(startIndex, i + 1)
                        }
                    }
                }
            }
        }
        return null
    }

    /**
     * Normalized non-cancellation failure metadata mapped only for ordinary
     * exceptions after cancellation propagation has already short-circuited.
     */
    data class TerminalFailureInfo(
        val status: String,
        val isUnavailable: Boolean,
        val errorCode: String,
        val message: String
    )

    /**
     * Per-operation guard ensuring at most one native model-generation invocation
     * can execute for a single approved request.
     */
    class SingleGenerationGuard {
        private val invoked = AtomicBoolean(false)

        fun acquireSingleAttempt() {
            check(invoked.compareAndSet(false, true)) {
                "Only one native model-generation invocation is permitted per operation."
            }
        }
    }

    /**
     * Rejects any request attempting cloud-capable routing when explicit user
     * consent has not been granted.
     */
    fun isRequestPermitted(cloudConsent: Boolean, requestedMode: String?): Boolean {
        if (!cloudConsent && requestedMode != null && requestedMode != "ONLY_ON_DEVICE") {
            return false
        }
        return true
    }

    /**
     * Resolves the effective [InferenceMode]. Without [cloudConsent], this
     * unconditionally locks to [InferenceMode.ONLY_ON_DEVICE].
     */
    fun resolveInferenceMode(cloudConsent: Boolean, requestedMode: String?): InferenceMode {
        if (!cloudConsent) return InferenceMode.ONLY_ON_DEVICE
        return when (requestedMode) {
            "ONLY_IN_CLOUD" -> InferenceMode.ONLY_IN_CLOUD
            "ONLY_ON_DEVICE" -> InferenceMode.ONLY_ON_DEVICE
            else -> InferenceMode.PREFER_ON_DEVICE
        }
    }

    /**
     * Returns whether [modelName] supports [ThinkingLevel] configuration
     * upfront before submitting any generation request.
     */
    fun supportsThinkingLevel(modelName: String): Boolean =
        isThinkingLevelSupported(modelName, CLOUD_THINKING_LEVEL)

    /**
     * Returns whether [modelName] supports the specific [thinkingLevel] upfront.
     * Gemini 3.x models always use dynamic thinking; `gemini-3.8-flash` and
     * `gemini-3.7-flash` do not support `ThinkingLevel.MINIMAL`.
     */
    fun isThinkingLevelSupported(
        modelName: String,
        thinkingLevel: ThinkingLevel = CLOUD_THINKING_LEVEL
    ): Boolean {
        val normalized = modelName.trim().lowercase()
        if (normalized.isEmpty()) return false
        val unsupportedSuffixes = listOf(
            "-image",
            "-tts",
            "-audio",
            "-live",
            "embedding",
            "imagen",
            "veo",
            "nano",
            "aicore"
        )
        if (unsupportedSuffixes.any { normalized.contains(it) }) {
            return false
        }
        if (!normalized.startsWith("gemini-3")) {
            return false
        }
        if (thinkingLevel == ThinkingLevel.MINIMAL &&
            (normalized.startsWith("gemini-3.8") || normalized.startsWith("gemini-3.7"))
        ) {
            return false
        }
        return true
    }

    /**
     * Determines `thinkingConfig` compatibility strictly before sending the
     * first request. Only guaranteed cloud Gemini 3+ models with a supported
     * [thinkingLevel] enable explicit `ThinkingLevel`; on-device or hybrid modes
     * and incompatible models omit explicit `thinkingConfig` up front when
     * optional, or fail preflight when [requireThinking] is true.
     */
    fun resolveThinkingPolicy(
        mode: InferenceMode,
        modelName: String,
        requireThinking: Boolean = false,
        thinkingLevel: ThinkingLevel = CLOUD_THINKING_LEVEL
    ): ThinkingPolicyDecision {
        if (mode == InferenceMode.ONLY_IN_CLOUD &&
            isThinkingLevelSupported(modelName, thinkingLevel)
        ) {
            return ThinkingPolicyDecision.ENABLE_THINKING_LEVEL
        }
        return if (requireThinking) {
            ThinkingPolicyDecision.UNSUPPORTED_CONFIGURATION
        } else {
            ThinkingPolicyDecision.OMIT_THINKING_CONFIG
        }
    }

    /**
     * Collects [flow] under an explicit [totalTimeoutMs] budget and an upfront
     * [firstResponseTimeoutMs] budget for the first emitted chunk. Both timeouts
     * throw a [CancellationException] directly so callers propagate cancellation
     * without entering failure fallbacks or retrying.
     */
    suspend fun <T> collectWithTimeoutBudgets(
        flow: Flow<T>,
        firstResponseTimeoutMs: Long = CLOUD_FIRST_RESPONSE_TIMEOUT_MS,
        totalTimeoutMs: Long = CLOUD_TOTAL_TIMEOUT_MS,
        onChunk: suspend (T) -> Unit,
    ) {
        withTimeout(totalTimeoutMs) {
            coroutineScope {
                val receivedFirstChunk = AtomicBoolean(false)
                val firstResponseTimedOut = AtomicReference<AnalysisTimeoutCancellationException?>(null)
                var collectorJob: Job? = null

                val firstChunkWatchdog = launch {
                    delay(firstResponseTimeoutMs)
                    if (!receivedFirstChunk.get()) {
                        val timeoutEx = AnalysisTimeoutCancellationException(
                            isFirstResponseTimeout = true,
                            message = "Timed out after ${firstResponseTimeoutMs}ms waiting for first model response.",
                        )
                        firstResponseTimedOut.compareAndSet(null, timeoutEx)
                        collectorJob?.cancel(timeoutEx)
                    }
                }

                collectorJob = launch {
                    try {
                        flow.collect { chunk ->
                            if (receivedFirstChunk.compareAndSet(false, true)) {
                                firstChunkWatchdog.cancel()
                            }
                            onChunk(chunk)
                        }
                    } finally {
                        firstChunkWatchdog.cancel()
                    }
                }

                collectorJob.join()
                firstResponseTimedOut.get()?.let { throw it }
            }
        }
    }

    /**
     * Executes an operation with unconditional structured-concurrency cancellation
     * propagation before any ordinary error fallback mapping. Every
     * [CancellationException] (parent, child, or timeout) invokes [onCancel]
     * and rethrows cleanly regardless of parent coroutine `isActive` state.
     */
    suspend fun <T> executeSingleOperation(
        inferenceMode: InferenceMode? = null,
        onRun: suspend () -> T,
        onCancel: suspend (CancellationException) -> Unit = {},
        onFailure: suspend (TerminalFailureInfo, Throwable) -> T
    ): T {
        return try {
            onRun()
        } catch (e: CancellationException) {
            onCancel(e)
            throw e
        } catch (e: Exception) {
            val info = classifyFailure(e, inferenceMode)
            onFailure(info, e)
        }
    }

    /**
     * Executes at most one model-generation invocation for a permitted operation.
     * Any failure (HTTP 429 quota, Airplane mode/network, App Check, auth, timeout,
     * cancellation, unsupported thinking config, or generic failure) propagates
     * directly without retrying.
     */
    suspend fun <T> executeSingleGenerationAttempt(
        cloudConsent: Boolean,
        requestedMode: String?,
        modelName: String,
        requireThinking: Boolean = false,
        thinkingLevel: ThinkingLevel = CLOUD_THINKING_LEVEL,
        guard: SingleGenerationGuard = SingleGenerationGuard(),
        onBlocked: (String) -> T,
        onAttempt: suspend (mode: InferenceMode, enableThoughts: Boolean) -> T
    ): T {
        if (!isRequestPermitted(cloudConsent, requestedMode)) {
            return onBlocked("Cloud analysis requires explicit permission for this check.")
        }
        val mode = resolveInferenceMode(cloudConsent, requestedMode)
        val decision = resolveThinkingPolicy(
            mode = mode,
            modelName = modelName,
            requireThinking = requireThinking,
            thinkingLevel = thinkingLevel
        )
        if (decision == ThinkingPolicyDecision.UNSUPPORTED_CONFIGURATION) {
            throw IllegalStateException(
                "Thinking configuration '$thinkingLevel' is not supported for model '$modelName' in mode '$mode'."
            )
        }
        guard.acquireSingleAttempt()
        val enableThoughts = decision == ThinkingPolicyDecision.ENABLE_THINKING_LEVEL
        return onAttempt(mode, enableThoughts)
    }

    /**
     * Attaches `OnDeviceConfig` only when on-device execution can be used.
     */
    fun shouldAttachOnDeviceConfig(mode: InferenceMode): Boolean =
        mode != InferenceMode.ONLY_IN_CLOUD

    /**
     * Maps SDK [InferenceSource] strictly from observed response chunks and
     * returns `"UNKNOWN"` whenever the source could not be established.
     */
    fun mapInferenceSource(src: InferenceSource?): String = when (src) {
        InferenceSource.ON_DEVICE -> "ON_DEVICE"
        InferenceSource.IN_CLOUD -> "IN_CLOUD"
        else -> "UNKNOWN"
    }

    fun initialStreamLabel(mode: InferenceMode): String = when (mode) {
        InferenceMode.ONLY_ON_DEVICE -> "Reading policy text on this phone"
        InferenceMode.ONLY_IN_CLOUD -> "Streaming reasoning via App Check"
        InferenceMode.PREFER_ON_DEVICE -> "Checking on-device or App Check engine"
        else -> "Checking analysis engine"
    }

    fun initialStreamSource(mode: InferenceMode): String? = when (mode) {
        InferenceMode.ONLY_ON_DEVICE -> "ON_DEVICE"
        InferenceMode.ONLY_IN_CLOUD -> "IN_CLOUD"
        else -> null
    }
}
