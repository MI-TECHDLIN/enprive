import 'dart:async';
import 'dart:collection';

import 'package:flutter/services.dart';

/// Raised when an AI generation or platform call is cancelled (user action,
/// parent/child cancellation, or first-response / total-operation timeout).
/// Propagates cleanly without retrying or silently replacing cancellation with a
/// misleading deterministic fallback receipt.
class HybridOperationCancelledException implements Exception {
  final String requestId;
  final String message;
  final bool isTimeout;

  const HybridOperationCancelledException({
    required this.requestId,
    this.message = 'Operation cancelled.',
    this.isTimeout = false,
  });

  @override
  String toString() =>
      'HybridOperationCancelledException($requestId, timeout=$isTimeout): $message';
}

enum HybridStatus { success, unavailable, unsupported, busy, failed }

enum ModelDownloadStatus {
  unavailable,
  downloadable,
  downloading,
  available,
  failed,
}

class DeviceCapability {
  final bool isSupported;
  final ModelDownloadStatus modelStatus;
  final String? modelCategory;
  final String? modelName;
  final int? downloadProgressPercent;
  final int? bytesDownloaded;
  final int? bytesToDownload;
  final String? errorCode;
  final int apiLevel;
  final String userMessage;

  const DeviceCapability({
    required this.isSupported,
    required this.modelStatus,
    this.modelCategory,
    this.modelName,
    this.downloadProgressPercent,
    this.bytesDownloaded,
    this.bytesToDownload,
    this.errorCode,
    required this.apiLevel,
    required this.userMessage,
  });

  factory DeviceCapability.fromMap(Map<dynamic, dynamic> map) {
    final parsedStatus = _parseDownloadStatus(map['modelStatus'] as String?);
    final rawPercent = (map['downloadProgressPercent'] as num?)?.toInt();
    final clampedPercent = rawPercent?.clamp(0, 100);
    return DeviceCapability(
      isSupported: map['isSupported'] as bool? ?? false,
      modelStatus: parsedStatus,
      modelCategory: map['modelCategory'] as String?,
      modelName: (map['modelName'] as String?)?.trim(),
      downloadProgressPercent: clampedPercent,
      bytesDownloaded: (map['bytesDownloaded'] as num?)?.toInt(),
      bytesToDownload: (map['bytesToDownload'] as num?)?.toInt(),
      errorCode: (map['errorCode'] as String?)?.trim(),
      apiLevel: (map['apiLevel'] as num?)?.toInt() ?? 0,
      userMessage: map['userMessage'] as String? ?? 'Status unknown',
    );
  }

  DeviceCapability applyDownloadEvent(ModelDownloadProgressEvent event) {
    final supported =
        event.status == ModelDownloadStatus.available ||
        event.status == ModelDownloadStatus.downloadable ||
        event.status == ModelDownloadStatus.downloading;
    return DeviceCapability(
      isSupported: supported || isSupported,
      modelStatus: event.status,
      modelCategory: event.modelCategory ?? modelCategory,
      modelName: event.modelName ?? modelName,
      downloadProgressPercent: event.status == ModelDownloadStatus.downloading
          ? (event.downloadProgressPercent ?? downloadProgressPercent)
          : (event.status == ModelDownloadStatus.available ? 100 : null),
      bytesDownloaded: event.bytesDownloaded ?? bytesDownloaded,
      bytesToDownload: event.bytesToDownload ?? bytesToDownload,
      errorCode: event.errorCode,
      apiLevel: apiLevel,
      userMessage: userMessage,
    );
  }

  static ModelDownloadStatus _parseDownloadStatus(String? status) {
    return switch (status?.trim().toUpperCase()) {
      'AVAILABLE' => ModelDownloadStatus.available,
      'DOWNLOADING' => ModelDownloadStatus.downloading,
      'DOWNLOADABLE' => ModelDownloadStatus.downloadable,
      'UNAVAILABLE' => ModelDownloadStatus.unavailable,
      'ERROR' || 'FAILED' => ModelDownloadStatus.failed,
      _ => ModelDownloadStatus.failed,
    };
  }
}

class ModelDownloadProgressEvent {
  final ModelDownloadStatus status;
  final int? downloadProgressPercent;
  final int? bytesDownloaded;
  final int? bytesToDownload;
  final String? modelCategory;
  final String? modelName;
  final String? errorCode;

  const ModelDownloadProgressEvent({
    required this.status,
    this.downloadProgressPercent,
    this.bytesDownloaded,
    this.bytesToDownload,
    this.modelCategory,
    this.modelName,
    this.errorCode,
  });

  factory ModelDownloadProgressEvent.fromMap(Map<dynamic, dynamic> map) {
    final rawPercent = (map['downloadProgressPercent'] as num?)?.toInt();
    return ModelDownloadProgressEvent(
      status: DeviceCapability._parseDownloadStatus(map['status'] as String?),
      downloadProgressPercent: rawPercent?.clamp(0, 100),
      bytesDownloaded: (map['bytesDownloaded'] as num?)?.toInt(),
      bytesToDownload: (map['bytesToDownload'] as num?)?.toInt(),
      modelCategory: (map['modelCategory'] as String?)?.trim(),
      modelName: (map['modelName'] as String?)?.trim(),
      errorCode: (map['errorCode'] as String?)?.trim(),
    );
  }
}

class AnalysisStreamEvent {
  final String requestId;
  final String stage;
  final String label;
  final String? detail;
  final String? thoughtSummary;
  final String? thoughtSignature;
  final String? inferenceSource;
  final bool isCompleted;
  final DateTime timestamp;

  AnalysisStreamEvent({
    required this.requestId,
    required this.stage,
    required this.label,
    this.detail,
    this.thoughtSummary,
    this.thoughtSignature,
    this.inferenceSource,
    this.isCompleted = false,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  factory AnalysisStreamEvent.fromMap(Map<dynamic, dynamic> map) {
    final rawThought = (map['thoughtSummary'] as String?)?.trim();
    final rawSignature = (map['thoughtSignature'] as String?)?.trim();
    final rawDetail = (map['detail'] as String?)?.trim();
    return AnalysisStreamEvent(
      requestId: map['requestId'] as String? ?? '',
      stage: map['stage'] as String? ?? 'processing',
      label: map['label'] as String? ?? 'Processing request',
      detail: rawDetail?.isNotEmpty == true ? rawDetail : null,
      thoughtSummary: rawThought?.isNotEmpty == true ? rawThought : null,
      thoughtSignature: rawSignature?.isNotEmpty == true ? rawSignature : null,
      inferenceSource: map['inferenceSource'] as String?,
      isCompleted: map['isCompleted'] as bool? ?? false,
    );
  }
}

class HybridAnalysisResult {
  final int schemaVersion;
  final String requestId;
  final HybridStatus status;
  final String inferenceSource; // "ON_DEVICE" | "IN_CLOUD" | "UNKNOWN"
  final Map<String, dynamic>? structuredOutput;
  final String? thoughtSummary;
  final String? thoughtSignature;
  final List<String> thoughtSignatures;
  final String? errorCode;
  final String? message;

  const HybridAnalysisResult({
    required this.schemaVersion,
    required this.requestId,
    required this.status,
    required this.inferenceSource,
    this.structuredOutput,
    this.thoughtSummary,
    this.thoughtSignature,
    this.thoughtSignatures = const [],
    this.errorCode,
    this.message,
  });

  factory HybridAnalysisResult.fromMap(Map<dynamic, dynamic> map) {
    final rawThought = (map['thoughtSummary'] as String?)?.trim();
    final rawSignature = (map['thoughtSignature'] as String?)?.trim();
    return HybridAnalysisResult(
      schemaVersion: map['schemaVersion'] as int? ?? 1,
      requestId: map['requestId'] as String? ?? '',
      status: _parseStatus(map['status'] as String?),
      inferenceSource: map['inferenceSource'] as String? ?? 'UNKNOWN',
      structuredOutput: (map['structuredOutput'] as Map?)
          ?.cast<String, dynamic>(),
      thoughtSummary: rawThought?.isNotEmpty == true ? rawThought : null,
      thoughtSignature: rawSignature?.isNotEmpty == true ? rawSignature : null,
      thoughtSignatures:
          (map['thoughtSignatures'] as List?)
              ?.map((e) => e.toString().trim())
              .where((e) => e.isNotEmpty)
              .toList(growable: false) ??
          const [],
      errorCode: map['errorCode'] as String?,
      message: map['message'] as String?,
    );
  }

  static HybridStatus _parseStatus(String? s) {
    return switch (s?.toLowerCase()) {
      'success' => HybridStatus.success,
      'unavailable' => HybridStatus.unavailable,
      'unsupported' => HybridStatus.unsupported,
      'busy' => HybridStatus.busy,
      _ => HybridStatus.failed,
    };
  }
}

enum VoicePlaybackState {
  idle,
  synthesizing,
  playing,
  completed,
  stopped,
  error,
}

enum VoicePlaybackRoute {
  none,
  geminiCloudTts,
  androidLocalTts,
  transcriptOnly,
}

class VoicePlaybackEvent {
  final String requestId;
  final VoicePlaybackState state;
  final VoicePlaybackRoute route;
  final String? voiceName;
  final String? modelName;
  final String? errorCode;
  final String? message;

  const VoicePlaybackEvent({
    required this.requestId,
    required this.state,
    required this.route,
    this.voiceName,
    this.modelName,
    this.errorCode,
    this.message,
  });

  factory VoicePlaybackEvent.fromMap(Map<dynamic, dynamic> map) {
    return VoicePlaybackEvent(
      requestId: map['requestId'] as String? ?? '',
      state: _parseState(map['state'] as String?),
      route: _parseRoute(map['route'] as String?),
      voiceName: (map['voiceName'] as String?)?.trim(),
      modelName: (map['modelName'] as String?)?.trim(),
      errorCode: (map['errorCode'] as String?)?.trim(),
      message: (map['message'] as String?)?.trim(),
    );
  }

  static VoicePlaybackState _parseState(String? raw) {
    return switch (raw?.trim().toLowerCase()) {
      'synthesizing' => VoicePlaybackState.synthesizing,
      'playing' => VoicePlaybackState.playing,
      'completed' => VoicePlaybackState.completed,
      'stopped' => VoicePlaybackState.stopped,
      'error' => VoicePlaybackState.error,
      _ => VoicePlaybackState.idle,
    };
  }

  static VoicePlaybackRoute _parseRoute(String? raw) {
    return switch (raw?.trim().toUpperCase()) {
      'GEMINI_CLOUD_TTS' => VoicePlaybackRoute.geminiCloudTts,
      'ANDROID_LOCAL_TTS' => VoicePlaybackRoute.androidLocalTts,
      'TRANSCRIPT_ONLY' => VoicePlaybackRoute.transcriptOnly,
      _ => VoicePlaybackRoute.none,
    };
  }
}

class VoiceSpeakResult {
  final String status;
  final VoicePlaybackRoute route;
  final String? voiceName;
  final String? modelName;
  final String? fallbackReason;
  final String? errorCode;
  final String? message;

  const VoiceSpeakResult({
    required this.status,
    required this.route,
    this.voiceName,
    this.modelName,
    this.fallbackReason,
    this.errorCode,
    this.message,
  });

  bool get isCompletedOrPlaying =>
      status == 'completed' ||
      status == 'fallback_local' ||
      status == 'started_local';

  bool get fellBackToLocal => status == 'fallback_local';
  bool get wasCancelled => status == 'cancelled';
  bool get wasBlocked => status == 'blocked';

  factory VoiceSpeakResult.fromMap(Map<dynamic, dynamic> map) {
    return VoiceSpeakResult(
      status: (map['status'] as String?)?.trim().toLowerCase() ?? 'failed',
      route: VoicePlaybackEvent._parseRoute(map['route'] as String?),
      voiceName: (map['voiceName'] as String?)?.trim(),
      modelName: (map['modelName'] as String?)?.trim(),
      fallbackReason: (map['fallbackReason'] as String?)?.trim(),
      errorCode: (map['errorCode'] as String?)?.trim(),
      message: (map['message'] as String?)?.trim(),
    );
  }
}

class LocalTtsAvailability {
  final bool isReady;
  final bool isLanguageAvailable;
  final String resolvedLocale;
  final String message;

  const LocalTtsAvailability({
    required this.isReady,
    required this.isLanguageAvailable,
    required this.resolvedLocale,
    required this.message,
  });

  bool get canSpeakLocally => isReady && isLanguageAvailable;

  factory LocalTtsAvailability.fromMap(Map<dynamic, dynamic> map) {
    return LocalTtsAvailability(
      isReady: map['isReady'] as bool? ?? false,
      isLanguageAvailable: map['isLanguageAvailable'] as bool? ?? false,
      resolvedLocale: map['resolvedLocale'] as String? ?? 'en-US',
      message:
          map['message'] as String? ??
          'On-device voice availability could not be checked.',
    );
  }
}

class HybridAiBridge {
  static const MethodChannel _channel = MethodChannel('com.enprive/hybrid_ai');
  static const int _maxCachedAppIcons = 200;
  static final Set<StreamController<AnalysisStreamEvent>> _nativeListeners = {};
  static final Set<StreamController<IncomingIntentPayload>>
  _incomingIntentListeners = {};
  static final Set<StreamController<VoicePlaybackEvent>> _voiceListeners = {};
  static final Set<StreamController<String>> _changeAlertOpenListeners = {};
  static final Set<StreamController<String>> _watchedAppChangedListeners = {};
  static final Set<StreamController<ModelDownloadProgressEvent>>
  _modelDownloadListeners = {};
  static bool _handlerBound = false;

  final LinkedHashMap<String, Uint8List?> _appIconCache =
      LinkedHashMap<String, Uint8List?>();
  final Map<String, Future<Uint8List?>> _pendingAppIconFetches = {};

  final StreamController<AnalysisStreamEvent> _analysisEventsController =
      StreamController<AnalysisStreamEvent>.broadcast();
  final StreamController<IncomingIntentPayload> _incomingPayloadController =
      StreamController<IncomingIntentPayload>.broadcast();
  final StreamController<VoicePlaybackEvent> _voiceEventsController =
      StreamController<VoicePlaybackEvent>.broadcast();
  final StreamController<String> _changeAlertOpensController =
      StreamController<String>.broadcast();
  final StreamController<String> _watchedAppChangedController =
      StreamController<String>.broadcast();
  final StreamController<ModelDownloadProgressEvent>
  _modelDownloadEventsController =
      StreamController<ModelDownloadProgressEvent>.broadcast();

  Stream<AnalysisStreamEvent> get analysisEvents {
    _nativeListeners.add(_analysisEventsController);
    _ensureHandlerBound();
    return _analysisEventsController.stream;
  }

  Stream<IncomingIntentPayload> get incomingPayloads {
    _incomingIntentListeners.add(_incomingPayloadController);
    _ensureHandlerBound();
    return _incomingPayloadController.stream;
  }

  Stream<VoicePlaybackEvent> get voicePlaybackEvents {
    _voiceListeners.add(_voiceEventsController);
    _ensureHandlerBound();
    return _voiceEventsController.stream;
  }

  Stream<String> get changeAlertOpens {
    _changeAlertOpenListeners.add(_changeAlertOpensController);
    _ensureHandlerBound();
    return _changeAlertOpensController.stream;
  }

  Stream<String> get watchedAppChanges {
    _watchedAppChangedListeners.add(_watchedAppChangedController);
    _ensureHandlerBound();
    return _watchedAppChangedController.stream;
  }

  Stream<ModelDownloadProgressEvent> get modelDownloadEvents {
    _modelDownloadListeners.add(_modelDownloadEventsController);
    _ensureHandlerBound();
    return _modelDownloadEventsController.stream;
  }

  void emitProcessEvent(AnalysisStreamEvent event) {
    if (!_analysisEventsController.isClosed) {
      _analysisEventsController.add(event);
    }
  }

  void emitVoicePlaybackEvent(VoicePlaybackEvent event) {
    if (!_voiceEventsController.isClosed) {
      _voiceEventsController.add(event);
    }
  }

  void emitModelDownloadEvent(ModelDownloadProgressEvent event) {
    if (!_modelDownloadEventsController.isClosed) {
      _modelDownloadEventsController.add(event);
    }
  }

  static void _ensureHandlerBound() {
    if (_handlerBound) return;
    try {
      _channel.setMethodCallHandler((call) async {
        if (call.method == 'onAnalysisStreamEvent') {
          final args = call.arguments;
          if (args is Map) {
            final event = AnalysisStreamEvent.fromMap(args);
            for (final controller in List.of(_nativeListeners)) {
              if (!controller.isClosed) {
                controller.add(event);
              }
            }
          }
        } else if (call.method == 'onIncomingPayload') {
          final args = call.arguments;
          if (args is Map) {
            final payload = IncomingIntentPayload.fromMap(args);
            for (final controller in List.of(_incomingIntentListeners)) {
              if (!controller.isClosed) {
                controller.add(payload);
              }
            }
          }
        } else if (call.method == 'onVoicePlaybackEvent') {
          final args = call.arguments;
          if (args is Map) {
            final event = VoicePlaybackEvent.fromMap(args);
            for (final controller in List.of(_voiceListeners)) {
              if (!controller.isClosed) {
                controller.add(event);
              }
            }
          }
        } else if (call.method == 'onOpenChangeAlert') {
          final args = call.arguments;
          final pkg = args is Map
              ? (args['packageName'] as String?)?.trim()
              : null;
          if (pkg != null && pkg.isNotEmpty) {
            for (final controller in List.of(_changeAlertOpenListeners)) {
              if (!controller.isClosed) {
                controller.add(pkg);
              }
            }
          }
        } else if (call.method == 'onWatchedAppChanged') {
          final args = call.arguments;
          final pkg = args is Map
              ? (args['packageName'] as String?)?.trim()
              : null;
          if (pkg != null && pkg.isNotEmpty) {
            for (final controller in List.of(_watchedAppChangedListeners)) {
              if (!controller.isClosed) {
                controller.add(pkg);
              }
            }
          }
        } else if (call.method == 'onModelDownloadProgress') {
          final args = call.arguments;
          if (args is Map) {
            final event = ModelDownloadProgressEvent.fromMap(args);
            for (final controller in List.of(_modelDownloadListeners)) {
              if (!controller.isClosed) {
                controller.add(event);
              }
            }
          }
        }
      });
      _handlerBound = true;
    } catch (_) {
      // Pure Dart unit tests without ServicesBinding initialized skip MethodChannel registration.
    }
  }

  /// Queries the Android device for Gemini Nano 4 readiness.
  Future<DeviceCapability> getDeviceCapability() async {
    try {
      final res = await _channel.invokeMethod<Map>('getDeviceCapability');
      if (res == null) {
        return const DeviceCapability(
          isSupported: false,
          modelStatus: ModelDownloadStatus.unavailable,
          apiLevel: 0,
          userMessage: 'Platform channel returned empty capability response.',
        );
      }
      return DeviceCapability.fromMap(res);
    } on PlatformException catch (e) {
      return DeviceCapability(
        isSupported: false,
        modelStatus: ModelDownloadStatus.failed,
        apiLevel: 0,
        userMessage: 'Capability check error: ${e.message}',
      );
    } on MissingPluginException {
      return const DeviceCapability(
        isSupported: false,
        modelStatus: ModelDownloadStatus.unavailable,
        apiLevel: 0,
        userMessage: 'Native Android bridge not attached.',
      );
    }
  }

  /// Initiates or verifies on-device model download (returns stream/status).
  Future<ModelDownloadStatus> downloadOrCheckModel() async {
    try {
      final res = await _channel.invokeMethod<String>('downloadOrCheckModel');
      return DeviceCapability._parseDownloadStatus(res);
    } on PlatformException {
      return ModelDownloadStatus.failed;
    } on MissingPluginException {
      return ModelDownloadStatus.unavailable;
    }
  }

  /// Warms up the on-device Gemini Nano 4 model in AICore before inference.
  Future<bool> warmUpModel() async {
    try {
      final res = await _channel.invokeMethod<bool>('warmUpModel');
      return res ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Retrieves any text passed into the app via Android ACTION_PROCESS_TEXT
  /// or ACTION_SEND (system text selection or share sheet).
  Future<String?> getInitialSelectedText() async {
    try {
      final res = await _channel.invokeMethod<String>('getInitialSelectedText');
      if (res == null || res.trim().isEmpty) return null;
      return res.trim();
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  /// Retrieves any structured Android launch payload (`ACTION_PROCESS_TEXT`,
  /// `ACTION_SEND` text/URL, or `ACTION_SEND` document URI), falling back to
  /// [getInitialSelectedText] when only legacy text handlers are registered.
  Future<IncomingIntentPayload?> getInitialIncomingPayload() async {
    _ensureHandlerBound();
    try {
      final res = await _channel.invokeMethod<dynamic>(
        'getInitialIncomingPayload',
      );
      if (res is Map) {
        return IncomingIntentPayload.fromMap(res);
      }
    } on PlatformException {
      return null;
    } on MissingPluginException {
      // Fall through to legacy handler for older platform mocks
    }

    final selected = await getInitialSelectedText();
    if (selected == null || selected.isEmpty) return null;
    return IncomingIntentPayload(
      kind: 'text_or_url',
      sourceAction: 'ACTION_PROCESS_TEXT',
      text: selected,
    );
  }

  /// Launches Android's Storage Access Framework document picker filtered to
  /// supported privacy-policy formats (PDF, TXT, DOCX) and extracts text locally.
  Future<DocumentExtractionOutcome> pickAndExtractDocument() async {
    try {
      final res = await _channel.invokeMethod<dynamic>(
        'pickAndExtractDocument',
      );
      if (res is Map) {
        return DocumentExtractionOutcome.fromMap(res);
      }
      return const DocumentExtractionOutcome(
        status: 'cancelled',
        extractedText: '',
        userMessage: 'No document was selected.',
      );
    } on PlatformException catch (e) {
      return DocumentExtractionOutcome(
        status: 'read_error',
        extractedText: '',
        userMessage:
            e.message ?? 'Could not open the selected document on this phone.',
      );
    } on MissingPluginException {
      return const DocumentExtractionOutcome(
        status: 'read_error',
        extractedText: '',
        userMessage: 'Document picker is only available on Android devices.',
      );
    }
  }

  /// Checks runtime availability of local Android TextToSpeech for [languageCode].
  Future<LocalTtsAvailability> checkTtsAvailability({
    String languageCode = 'en',
  }) async {
    try {
      final res = await _channel.invokeMethod<Map>('checkTtsAvailability', {
        'languageCode': languageCode,
      });
      if (res == null) {
        return const LocalTtsAvailability(
          isReady: false,
          isLanguageAvailable: false,
          resolvedLocale: 'en-US',
          message: 'On-device speech availability could not be confirmed.',
        );
      }
      return LocalTtsAvailability.fromMap(res);
    } on PlatformException catch (e) {
      return LocalTtsAvailability(
        isReady: false,
        isLanguageAvailable: false,
        resolvedLocale: languageCode,
        message: e.message ?? 'On-device speech engine unavailable.',
      );
    } on MissingPluginException {
      return const LocalTtsAvailability(
        isReady: false,
        isLanguageAvailable: false,
        resolvedLocale: 'en-US',
        message: 'Native speech engine not attached.',
      );
    }
  }

  /// Speaks [text] aloud using the local Android TextToSpeech engine.
  Future<bool> speakText(
    String text, {
    String languageCode = 'en',
    String? requestId,
    double? speechRate,
  }) async {
    _ensureHandlerBound();
    try {
      final res = await _channel.invokeMethod<bool>('speakText', {
        'text': text,
        'languageCode': languageCode,
        'requestId': ?requestId,
        'speechRate': ?speechRate,
      });
      return res ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Synthesizes and plays Deni's expressive voice via Firebase AI Logic
  /// (`gemini-3.8-flash-tts`, prebuilt voice `Puck`).
  ///
  /// Privacy Guardrail: Requires explicit per-operation [cloudConsent] == true.
  /// When [cloudConsent] is false, this blocks locally with zero platform or
  /// network calls. On cloud timeout/error, optionally falls back to local
  /// Android TextToSpeech without retrying cloud.
  Future<VoiceSpeakResult> speakWithGeminiTts({
    required String requestId,
    required String text,
    required bool cloudConsent,
    String languageCode = 'en',
    bool fallbackToLocalOnFailure = true,
  }) async {
    if (!cloudConsent) {
      return const VoiceSpeakResult(
        status: 'blocked',
        route: VoicePlaybackRoute.none,
        errorCode: 'CLOUD_CONSENT_REQUIRED',
        message: 'Expressive cloud voice requires explicit permission.',
      );
    }
    _ensureHandlerBound();
    try {
      final res = await _channel.invokeMethod<Map>('speakWithGeminiTts', {
        'requestId': requestId,
        'text': text,
        'languageCode': languageCode,
        'cloudConsent': true,
        'fallbackToLocalOnFailure': fallbackToLocalOnFailure,
      });
      if (res == null) {
        return const VoiceSpeakResult(
          status: 'failed',
          route: VoicePlaybackRoute.transcriptOnly,
          message: 'Empty response from voice engine.',
        );
      }
      return VoiceSpeakResult.fromMap(res);
    } on PlatformException catch (e) {
      return VoiceSpeakResult(
        status: 'failed',
        route: VoicePlaybackRoute.transcriptOnly,
        errorCode: e.code,
        message: e.message ?? 'Expressive cloud voice failed.',
      );
    } on MissingPluginException {
      return const VoiceSpeakResult(
        status: 'unavailable',
        route: VoicePlaybackRoute.transcriptOnly,
        errorCode: 'MISSING_PLUGIN',
        message: 'Native voice engine unavailable in this environment.',
      );
    }
  }

  /// Stops any active Android TextToSpeech or Gemini Cloud TTS playback.
  Future<bool> stopSpeaking() async {
    try {
      final res = await _channel.invokeMethod<bool>('stopSpeaking');
      return res ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Sends text for hybrid evaluation.
  /// If [cloudConsent] is false, non-local modes are rejected immediately and
  /// native code strictly enforces ONLY_ON_DEVICE.
  Future<HybridAnalysisResult> analyseText({
    required String requestId,
    required String task,
    required String text,
    required bool cloudConsent,
    String? requestedMode,
    String? sourceSnapshotId,
    String languageCode = 'en',
  }) async {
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

    try {
      final effectiveMode =
          requestedMode ?? (cloudConsent ? 'ONLY_IN_CLOUD' : 'ONLY_ON_DEVICE');
      final res = await _channel.invokeMethod<Map>('analyseText', {
        'schemaVersion': 1,
        'requestId': requestId,
        'task': task,
        'text': text,
        'requestedMode': cloudConsent ? effectiveMode : 'ONLY_ON_DEVICE',
        'cloudConsent': cloudConsent,
        'sourceSnapshotId': sourceSnapshotId,
        'languageCode': languageCode,
      });

      if (res == null) {
        return HybridAnalysisResult(
          schemaVersion: 1,
          requestId: requestId,
          status: HybridStatus.failed,
          inferenceSource: 'UNKNOWN',
          message: 'Empty response from analysis engine.',
        );
      }
      final rawStatus = (res['status'] as String?)?.trim().toLowerCase();
      final rawErrorCode = res['errorCode'] as String?;
      if (rawStatus == 'cancelled' ||
          rawStatus == 'canceled' ||
          _isCancellationCode(rawErrorCode)) {
        throw HybridOperationCancelledException(
          requestId: requestId,
          message: (res['message'] as String?) ?? 'Analysis cancelled.',
          isTimeout: _isTimeoutCancellationCode(rawErrorCode),
        );
      }
      return HybridAnalysisResult.fromMap(res);
    } on PlatformException catch (e) {
      if (_isCancellationCode(e.code)) {
        final reason = e.details is Map ? (e.details as Map)['reason'] : null;
        throw HybridOperationCancelledException(
          requestId: requestId,
          message: e.message ?? 'Analysis cancelled.',
          isTimeout: _isTimeoutCancellationCode(e.code) || reason == 'timeout',
        );
      }
      return HybridAnalysisResult(
        schemaVersion: 1,
        requestId: requestId,
        status: HybridStatus.failed,
        inferenceSource: 'UNKNOWN',
        errorCode: e.code,
        message: e.message,
      );
    } on MissingPluginException {
      return HybridAnalysisResult(
        schemaVersion: 1,
        requestId: requestId,
        status: HybridStatus.unavailable,
        inferenceSource: 'UNKNOWN',
        errorCode: 'MISSING_PLUGIN',
        message: 'On-device AI bridge unavailable in this environment.',
      );
    }
  }

  /// Requests native cancellation of an in-flight analysis coroutine job.
  Future<bool> cancelAnalysis({String? requestId}) async {
    try {
      final res = await _channel.invokeMethod<bool>('cancelAnalysis', {
        if (requestId != null && requestId.trim().isNotEmpty)
          'requestId': requestId.trim(),
      });
      return res ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  static bool _isCancellationCode(String? code) {
    if (code == null) return false;
    return switch (code.trim().toUpperCase()) {
      'CANCELLED' ||
      'CANCELED' ||
      'TIMED_OUT' ||
      'TIMEOUT_CANCELLED' ||
      'CANCELLATIONEXCEPTION' ||
      'TIMEOUTCANCELLATIONEXCEPTION' ||
      'JOBCANCELLATIONEXCEPTION' => true,
      _ => false,
    };
  }

  static bool _isTimeoutCancellationCode(String? code) {
    if (code == null) return false;
    return switch (code.trim().toUpperCase()) {
      'TIMED_OUT' ||
      'TIMEOUT_CANCELLED' ||
      'TIMEOUTCANCELLATIONEXCEPTION' => true,
      _ => false,
    };
  }

  /// Queries launchable apps installed on this Android device via local
  /// PackageManager `<queries>` MAIN/LAUNCHER resolution.
  /// Privacy guardrail: This list is strictly local and never sent to cloud/AI.
  Future<List<InstalledAppEntry>> listLaunchableApps() async {
    try {
      final res = await _channel.invokeMethod<List>('listLaunchableApps');
      if (res == null) return const [];
      final entries = res
          .whereType<Map>()
          .map(InstalledAppEntry.fromMap)
          .toList(growable: false);
      for (final entry in entries) {
        if (entry.iconBytes != null && entry.iconBytes!.isNotEmpty) {
          _rememberAppIcon(entry.packageName, entry.iconBytes);
        }
      }
      return entries;
    } on PlatformException {
      return const [];
    } on MissingPluginException {
      return const [];
    }
  }

  /// Returns a cached local PNG icon for [packageName] if already loaded on
  /// this bridge instance, or `null` otherwise.
  Uint8List? cachedAppIcon(String packageName) => _appIconCache[packageName];

  /// Whether an icon lookup for [packageName] has already resolved in this
  /// bridge instance's cache.
  bool hasCachedAppIcon(String packageName) =>
      _appIconCache.containsKey(packageName);

  /// Loads the launcher icon PNG bytes for [packageName] strictly on-device.
  /// Results are cached in volatile memory on this bridge instance and
  /// deduplicated across concurrent callers so Binder IPC stays lightweight.
  Future<Uint8List?> getAppIcon(String packageName, {int sizePx = 112}) {
    if (packageName.trim().isEmpty) return Future<Uint8List?>.value(null);
    if (_appIconCache.containsKey(packageName)) {
      return Future<Uint8List?>.value(_appIconCache[packageName]);
    }
    final existing = _pendingAppIconFetches[packageName];
    if (existing != null) return existing;

    final fetchFuture = _fetchAppIconFromPlatform(packageName, sizePx: sizePx);
    _pendingAppIconFetches[packageName] = fetchFuture;
    return fetchFuture;
  }

  Future<Uint8List?> _fetchAppIconFromPlatform(
    String packageName, {
    required int sizePx,
  }) async {
    try {
      final bytes = await _channel.invokeMethod<Uint8List>('getAppIcon', {
        'packageName': packageName,
        'sizePx': sizePx,
      });
      final normalized = (bytes != null && bytes.isNotEmpty) ? bytes : null;
      _rememberAppIcon(packageName, normalized);
      return normalized;
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    } finally {
      _pendingAppIconFetches.remove(packageName);
    }
  }

  void _rememberAppIcon(String packageName, Uint8List? bytes) {
    if (_appIconCache.length >= _maxCachedAppIcons) {
      _appIconCache.remove(_appIconCache.keys.first);
    }
    _appIconCache[packageName] = bytes;
  }

  /// Queries requested and granted permissions for a selected installed package.
  Future<Map<String, dynamic>> inspectSelectedApp(String packageName) async {
    try {
      final res = await _channel.invokeMethod<Map>('inspectSelectedApp', {
        'packageName': packageName,
      });
      return res?.cast<String, dynamic>() ?? {};
    } on PlatformException catch (e) {
      return {'error': e.message};
    } on MissingPluginException {
      return {'error': 'Native package inspector unavailable.'};
    }
  }

  /// Typed wrapper around [inspectSelectedApp] returning [AppPermissionSnapshot].
  Future<AppPermissionSnapshot?> inspectAppSnapshot(String packageName) async {
    final map = await inspectSelectedApp(packageName);
    if (map.isEmpty || map.containsKey('error')) return null;
    return AppPermissionSnapshot.fromMap(map);
  }

  /// Syncs locally watched app baselines, enabled toggle, and localized
  /// notification copy to the native Kotlin monitor and JobScheduler (`JOB_ID = 49102`).
  /// Privacy guardrail: stays 100% on-device.
  Future<bool> syncWatchedApps({
    required bool enabled,
    required List<Map<String, dynamic>> baselines,
    Map<String, String>? templates,
  }) async {
    _ensureHandlerBound();
    try {
      final res = await _channel.invokeMethod<bool>('syncWatchedApps', {
        'enabled': enabled,
        'baselines': baselines,
        'templates': ?templates,
      });
      return res ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Opens Android's native share chooser (`ACTION_SEND`, `text/plain`) with
  /// [subject] and [text]. Never sends anything automatically.
  Future<bool> sharePlainText({
    required String text,
    String? subject,
    String? chooserTitle,
  }) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return false;
    try {
      final res = await _channel.invokeMethod<bool>('sharePlainText', {
        'text': trimmed,
        if (subject != null && subject.trim().isNotEmpty)
          'subject': subject.trim(),
        if (chooserTitle != null && chooserTitle.trim().isNotEmpty)
          'chooserTitle': chooserTitle.trim(),
      });
      return res ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Cancels any active permission-change notification for [packageName] (or
  /// all notifications when [packageName] is null) and clears its dedup state.
  Future<bool> cancelWatchedAppNotification({String? packageName}) async {
    try {
      final res = await _channel.invokeMethod<bool>(
        'cancelWatchedAppNotification',
        {'packageName': ?packageName},
      );
      return res ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Checks whether Android notifications are currently allowed for Enprive.
  Future<NotificationPermissionStatus> getNotificationPermissionStatus() async {
    try {
      final res = await _channel.invokeMethod<Map>(
        'getNotificationPermissionStatus',
      );
      if (res == null) {
        return const NotificationPermissionStatus(
          granted: false,
          requiresRuntimePermission: false,
          canPost: false,
        );
      }
      return NotificationPermissionStatus.fromMap(res);
    } on PlatformException {
      return const NotificationPermissionStatus(
        granted: false,
        requiresRuntimePermission: false,
        canPost: false,
      );
    } on MissingPluginException {
      return const NotificationPermissionStatus(
        granted: false,
        requiresRuntimePermission: false,
        canPost: false,
      );
    }
  }

  /// Requests Android 13+ `POST_NOTIFICATIONS` runtime permission.
  Future<bool> requestNotificationPermission() async {
    try {
      final res = await _channel.invokeMethod<bool>(
        'requestNotificationPermission',
      );
      return res ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Retrieves any pending package name from a tapped permission-change
  /// notification that launched or resumed Enprive.
  Future<String?> getInitialChangeAlertPackage() async {
    _ensureHandlerBound();
    try {
      final res = await _channel.invokeMethod<String>(
        'getInitialChangeAlertPackage',
      );
      if (res == null || res.trim().isEmpty) return null;
      return res.trim();
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  /// Opens the user's installed Android email app in compose mode via
  /// `ACTION_SENDTO` (`mailto:`). Never sends email automatically.
  Future<EmailComposeOutcome> composeEmail({
    String? to,
    required String subject,
    required String body,
  }) async {
    final trimmedBody = body.trim();
    if (trimmedBody.isEmpty) return EmailComposeOutcome.failed;
    try {
      final res = await _channel.invokeMethod<String>('composeEmail', {
        if (to != null && to.trim().isNotEmpty) 'to': to.trim(),
        'subject': subject.trim(),
        'body': trimmedBody,
      });
      return switch (res?.trim().toLowerCase()) {
        'launched' => EmailComposeOutcome.launched,
        'no_email_app' => EmailComposeOutcome.noEmailApp,
        _ => EmailComposeOutcome.failed,
      };
    } on PlatformException {
      return EmailComposeOutcome.failed;
    } on MissingPluginException {
      return EmailComposeOutcome.noEmailApp;
    }
  }
}

class NotificationPermissionStatus {
  final bool granted;
  final bool requiresRuntimePermission;
  final bool canPost;

  const NotificationPermissionStatus({
    required this.granted,
    required this.requiresRuntimePermission,
    required this.canPost,
  });

  factory NotificationPermissionStatus.fromMap(Map<dynamic, dynamic> map) {
    return NotificationPermissionStatus(
      granted: map['granted'] as bool? ?? false,
      requiresRuntimePermission:
          map['requiresRuntimePermission'] as bool? ?? false,
      canPost: map['canPost'] as bool? ?? false,
    );
  }
}

enum EmailComposeOutcome { launched, noEmailApp, failed }

class InstalledAppEntry {
  final String packageName;
  final String appName;
  final bool isSystemApp;
  final Uint8List? iconBytes;

  const InstalledAppEntry({
    required this.packageName,
    required this.appName,
    this.isSystemApp = false,
    this.iconBytes,
  });

  factory InstalledAppEntry.fromMap(Map<dynamic, dynamic> map) {
    final rawIcon = map['iconBytes'];
    return InstalledAppEntry(
      packageName: map['packageName'] as String? ?? '',
      appName: map['appName'] as String? ?? '',
      isSystemApp: map['isSystemApp'] as bool? ?? false,
      iconBytes: rawIcon is Uint8List ? rawIcon : null,
    );
  }
}

class AppPermissionSnapshot {
  final String packageName;
  final String appName;
  final List<String> requestedPermissions;
  final List<String> grantedPermissions;
  final String? versionName;
  final int? versionCode;

  const AppPermissionSnapshot({
    required this.packageName,
    required this.appName,
    required this.requestedPermissions,
    required this.grantedPermissions,
    this.versionName,
    this.versionCode,
  });

  factory AppPermissionSnapshot.fromMap(Map<dynamic, dynamic> map) {
    final rawVersionName = (map['versionName'] as String?)?.trim();
    return AppPermissionSnapshot(
      packageName: map['packageName'] as String? ?? '',
      appName: map['appName'] as String? ?? '',
      requestedPermissions:
          (map['requestedPermissions'] as List?)
              ?.map((e) => e.toString())
              .toList(growable: false) ??
          const [],
      grantedPermissions:
          (map['grantedPermissions'] as List?)
              ?.map((e) => e.toString())
              .toList(growable: false) ??
          const [],
      versionName: (rawVersionName != null && rawVersionName.isNotEmpty)
          ? rawVersionName
          : null,
      versionCode: (map['versionCode'] as num?)?.toInt(),
    );
  }

  bool isGranted(String permission) => grantedPermissions.contains(permission);
  bool isRequested(String permission) =>
      requestedPermissions.contains(permission);

  Map<String, dynamic> toJson() => {
    'packageName': packageName,
    'appName': appName,
    'requestedPermissions': requestedPermissions,
    'grantedPermissions': grantedPermissions,
    if (versionName != null) 'versionName': versionName,
    if (versionCode != null) 'versionCode': versionCode,
  };
}

class DocumentExtractionOutcome {
  final String status;
  final String? documentType;
  final String? fileName;
  final String? mimeType;
  final int byteLength;
  final int? pageCount;
  final String extractedText;
  final String userMessage;

  const DocumentExtractionOutcome({
    required this.status,
    this.documentType,
    this.fileName,
    this.mimeType,
    this.byteLength = 0,
    this.pageCount,
    required this.extractedText,
    required this.userMessage,
  });

  bool get isSuccess => status == 'ok' && extractedText.trim().isNotEmpty;
  bool get isCancelled => status == 'cancelled';

  factory DocumentExtractionOutcome.fromMap(Map<dynamic, dynamic> map) {
    return DocumentExtractionOutcome(
      status: map['status'] as String? ?? 'read_error',
      documentType: map['documentType'] as String?,
      fileName: map['fileName'] as String?,
      mimeType: map['mimeType'] as String?,
      byteLength: (map['byteLength'] as num?)?.toInt() ?? 0,
      pageCount: (map['pageCount'] as num?)?.toInt(),
      extractedText: map['extractedText'] as String? ?? '',
      userMessage: map['userMessage'] as String? ?? '',
    );
  }
}

class IncomingIntentPayload {
  final String kind; // text | text_or_url | document
  final String sourceAction;
  final String? text;
  final String? subject;
  final DocumentExtractionOutcome? document;

  const IncomingIntentPayload({
    required this.kind,
    required this.sourceAction,
    this.text,
    this.subject,
    this.document,
  });

  factory IncomingIntentPayload.fromMap(Map<dynamic, dynamic> map) {
    final kind = map['kind'] as String? ?? 'text';
    return IncomingIntentPayload(
      kind: kind,
      sourceAction: map['sourceAction'] as String? ?? 'ACTION_SEND',
      text: map['text'] as String?,
      subject: map['subject'] as String?,
      document: kind == 'document'
          ? DocumentExtractionOutcome.fromMap(map)
          : null,
    );
  }
}
