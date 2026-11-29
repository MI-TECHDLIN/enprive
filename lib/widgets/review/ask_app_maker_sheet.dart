import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/enprive_theme.dart';
import '../../domain/review/developer_letter_builder.dart';
import '../../domain/review/review_coordinator.dart';
import '../../domain/review/review_models.dart';
import '../../l10n/app_localizations.dart';
import '../../services/platform/hybrid_ai_bridge.dart';
import '../cloud_consent_sheet.dart';
import '../deni_animated_mascot.dart';
import '../enprive_provenance_chip.dart';
import '../enprive_tactile_button.dart';
import '../m3e/enprive_m3e_components.dart';

/// Calm Material 3 Expressive entry card placed on [ReviewResultScreen]
/// (shared automatically by fresh checks and opened saved receipts) whenever
/// at least one verified policy quote exists.
class AskAppMakerActionCard extends StatelessWidget {
  final int verifiedQuoteCount;
  final VoidCallback onPressed;

  const AskAppMakerActionCard({
    super.key,
    required this.verifiedQuoteCount,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final l10n =
        AppLocalizations.of(context) ??
        lookupAppLocalizations(const Locale('en'));
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    final surfaces = context.enpriveSurfaces;

    return EnpriveMaterialCardSurface(
      variant: EnpriveCardVariant.elevated,
      backgroundColor: surfaces.card,
      borderRadius: BorderRadius.circular(EnpriveRadii.xl),
      lipHeight: 3.0,
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ExcludeSemantics(
                  child: Icon(
                    LucideIcons.mailQuestion,
                    size: 20,
                    color: scheme.onSecondaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        l10n.askMakerCardTitle,
                        style: m3e.typography.emphasized.titleMedium.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.askMakerCardSubtitle,
                      style: m3e.typeScale.bodyMedium.copyWith(
                        color: scheme.onSurfaceVariant,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.askMakerQuotesUsedCount(verifiedQuoteCount),
                      style: m3e.typeScale.labelMedium.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: EnpriveTactileButton(
              key: const Key('ask_maker_open_btn'),
              label: l10n.askMakerBtnOpen,
              variant: EnpriveButtonVariant.tonal,
              leading: const Icon(LucideIcons.penLine, size: 18),
              onPressed: onPressed,
            ),
          ),
        ],
      ),
    );
  }
}

/// Draggable Material 3 Expressive bottom sheet where parents and teachers
/// review, freely edit, copy, share, or open in their email app a polite
/// message citing Enprive's verified policy quotes.
///
/// Privacy & Self-Send Guarantees:
/// - Renders the offline deterministic draft immediately (works 100% offline).
/// - Attempts `ONLY_ON_DEVICE` Gemini Nano question polish without sending any
///   data off the phone.
/// - Cloud polish is strictly opt-in behind [CloudConsentSheet] with local
///   [PiiRedactor] scrubbing; contact emails, edits, app lists, and Android
///   permissions never enter AI prompts.
/// - Enprive never sends messages automatically.
class AskAppMakerSheet extends StatefulWidget {
  final PolicyReviewReceipt receipt;
  final ReviewCoordinator coordinator;
  final VerifiedFinding? focusFinding;

  const AskAppMakerSheet({
    super.key,
    required this.receipt,
    required this.coordinator,
    this.focusFinding,
  });

  static Future<void> show(
    BuildContext context, {
    required PolicyReviewReceipt receipt,
    required ReviewCoordinator coordinator,
    VerifiedFinding? focusFinding,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => AskAppMakerSheet(
        receipt: receipt,
        coordinator: coordinator,
        focusFinding: focusFinding,
      ),
    );
  }

  @override
  State<AskAppMakerSheet> createState() => _AskAppMakerSheetState();
}

class _AskAppMakerSheetState extends State<AskAppMakerSheet> {
  late DeveloperInquiryDraft _draft;
  late TextEditingController _emailController;
  late TextEditingController _subjectController;
  late TextEditingController _bodyController;

  bool _hasUserEditedBody = false;
  bool _isPolishing = false;
  bool _isSuppressingBodyListener = false;
  bool _initializedFromLocale = false;
  String? _statusFeedback;
  bool _statusIsWarning = false;
  int _polishSequence = 0;

  @override
  void initState() {
    super.initState();
    final initialLang = widget.receipt.languageCode.trim().isNotEmpty
        ? widget.receipt.languageCode.trim()
        : 'en';
    _draft = DeveloperLetterBuilder.buildDeterministic(
      receipt: widget.receipt,
      focusFinding: widget.focusFinding,
      languageCode: initialLang,
    );
    _emailController = TextEditingController(text: _draft.detectedEmail ?? '');
    _subjectController = TextEditingController(text: _draft.subject);
    _bodyController = TextEditingController(text: _draft.body);
    _bodyController.addListener(_onBodyChanged);
    _emailController.addListener(_onEmailChanged);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initializedFromLocale) return;
    _initializedFromLocale = true;

    final localeCode = Localizations.maybeLocaleOf(context)?.languageCode;
    final resolvedLang = (localeCode != null && localeCode.trim().isNotEmpty)
        ? localeCode.trim()
        : _draft.languageCode;

    if (resolvedLang != _draft.languageCode) {
      final localizedDraft = DeveloperLetterBuilder.buildDeterministic(
        receipt: widget.receipt,
        focusFinding: widget.focusFinding,
        languageCode: resolvedLang,
      );
      _draft = localizedDraft;
      _subjectController.text = localizedDraft.subject;
      _setBodyProgrammatically(localizedDraft.body);
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        unawaited(_tryOnDevicePolish(resolvedLang));
      }
    });
  }

  @override
  void dispose() {
    _polishSequence++;
    _bodyController.removeListener(_onBodyChanged);
    _emailController.removeListener(_onEmailChanged);
    _emailController.dispose();
    _subjectController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  void _onBodyChanged() {
    if (_isSuppressingBodyListener) return;
    final edited = _bodyController.text != _draft.body;
    if (edited != _hasUserEditedBody) {
      setState(() => _hasUserEditedBody = edited);
    }
  }

  void _onEmailChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _setBodyProgrammatically(String text) {
    _isSuppressingBodyListener = true;
    try {
      _bodyController.value = TextEditingValue(
        text: text,
        selection: TextSelection.collapsed(offset: text.length),
      );
    } finally {
      _isSuppressingBodyListener = false;
    }
  }

  Future<void> _tryOnDevicePolish(String languageCode) async {
    final seq = ++_polishSequence;
    setState(() => _isPolishing = true);
    try {
      final result = await widget.coordinator.generateDeveloperLetter(
        receipt: widget.receipt,
        focusFinding: widget.focusFinding,
        cloudConsent: false,
        languageCode: languageCode,
      );
      if (!mounted || seq != _polishSequence) return;

      setState(() {
        _isPolishing = false;
        if (result.inferenceSource == InferenceSource.onDevice &&
            !_hasUserEditedBody) {
          _draft = result;
          _setBodyProgrammatically(result.body);
        } else {
          // Keep current draft text; only surface cloud polish metadata.
          _draft = DeveloperInquiryDraft(
            subject: _draft.subject,
            detectedEmail: _draft.detectedEmail,
            body: _draft.body,
            questions: _draft.questions,
            undisclosedPhonePermissions: _draft.undisclosedPhonePermissions,
            inferenceSource: _draft.inferenceSource,
            languageCode: _draft.languageCode,
            canPolishWithCloud: result.canPolishWithCloud,
            redactedCloudPayload: result.redactedCloudPayload,
            consentReason: result.consentReason,
            fallbackNote: result.fallbackNote,
          );
        }
      });
    } catch (_) {
      if (!mounted || seq != _polishSequence) return;
      setState(() => _isPolishing = false);
    }
  }

  Future<void> _handlePolishWithCloud(AppLocalizations l10n) async {
    final payload = _draft.redactedCloudPayload;
    if (_isPolishing || payload == null || payload.trim().isEmpty) return;

    if (_hasUserEditedBody) {
      final replace = await showDialog<bool>(
        context: context,
        builder: (dialogContext) => AlertDialog(
          title: Text(l10n.askMakerReplaceEditsTitle),
          content: Text(l10n.askMakerReplaceEditsBody),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(false),
              child: Text(l10n.btnCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.of(dialogContext).pop(true),
              child: Text(l10n.askMakerReplaceEditsConfirm),
            ),
          ],
        ),
      );
      if (replace != true || !mounted) return;
    }

    final decision = await CloudConsentSheet.show(
      context,
      subjectTitle: widget.receipt.subjectTitle,
      policyText: payload,
      canonicalRedactedPreview: payload,
      deviceReason: _draft.consentReason,
      titleOverride: l10n.askMakerConsentTitle,
      disclosureOverride: l10n.askMakerConsentDisclosure,
    );
    if (!mounted || decision != CloudConsentDecision.useCloudOnce) return;

    final seq = ++_polishSequence;
    setState(() {
      _isPolishing = true;
      _statusFeedback = null;
    });
    try {
      final polished = await widget.coordinator.generateDeveloperLetter(
        receipt: widget.receipt,
        focusFinding: widget.focusFinding,
        cloudConsent: true,
        canonicalRedactedPayload: payload,
        languageCode: _draft.languageCode,
      );
      if (!mounted || seq != _polishSequence) return;

      if (polished.inferenceSource == InferenceSource.inCloud) {
        setState(() {
          _isPolishing = false;
          _draft = polished;
          _hasUserEditedBody = false;
          _statusFeedback = null;
          _setBodyProgrammatically(polished.body);
        });
      } else {
        setState(() {
          _isPolishing = false;
          _statusFeedback =
              polished.fallbackNote ?? l10n.askMakerCloudFallbackSnack;
          _statusIsWarning = true;
        });
      }
    } catch (_) {
      if (!mounted || seq != _polishSequence) return;
      setState(() {
        _isPolishing = false;
        _statusFeedback = l10n.askMakerCloudFallbackSnack;
        _statusIsWarning = true;
      });
    }
  }

  void _resetDraft() {
    setState(() {
      _hasUserEditedBody = false;
      _statusFeedback = null;
      _subjectController.text = _draft.subject;
      _setBodyProgrammatically(_draft.body);
    });
  }

  String _composeCopyText() {
    final subject = _subjectController.text.trim();
    final body = _bodyController.text.trim();
    if (subject.isEmpty) return body;
    return '$subject\n\n$body';
  }

  Future<void> _copyMessage(AppLocalizations l10n) async {
    await Clipboard.setData(ClipboardData(text: _composeCopyText()));
    if (!mounted) return;
    setState(() {
      _statusFeedback = l10n.askMakerCopiedSnack;
      _statusIsWarning = false;
    });
  }

  Future<void> _shareMessage(AppLocalizations l10n) async {
    final subject = _subjectController.text.trim();
    final body = _bodyController.text.trim();
    final launched = await widget.coordinator.bridge.sharePlainText(
      subject: subject,
      text: body,
      chooserTitle: l10n.askMakerSheetTitle,
    );
    if (!mounted) return;
    if (!launched) {
      await Clipboard.setData(ClipboardData(text: _composeCopyText()));
      if (!mounted) return;
      setState(() {
        _statusFeedback = l10n.askMakerShareUnavailableSnack;
        _statusIsWarning = true;
      });
    }
  }

  Future<void> _openInEmailApp(AppLocalizations l10n) async {
    final to = _emailController.text.trim();
    final subject = _subjectController.text.trim();
    final body = _bodyController.text.trim();
    final outcome = await widget.coordinator.bridge.composeEmail(
      to: to.isEmpty ? null : to,
      subject: subject,
      body: body,
    );
    if (!mounted) return;
    if (outcome != EmailComposeOutcome.launched) {
      await Clipboard.setData(ClipboardData(text: _composeCopyText()));
      if (!mounted) return;
      setState(() {
        _statusFeedback = l10n.askMakerNoEmailAppSnack;
        _statusIsWarning = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return EnpriveM3EBridgeScope.ensure(
      context,
      child: Builder(
        builder: (context) {
          final l10n =
              AppLocalizations.of(context) ??
              lookupAppLocalizations(const Locale('en'));
          final m3e = EnpriveM3ETheme.of(context);
          final scheme = m3e.colorScheme;
          final surfaces = context.enpriveSurfaces;
          final semantics = context.enpriveSemantics;
          final reduceMotion = EnpriveMotionTokens.isReducedMotion(context);
          final viewInsets = MediaQuery.viewInsetsOf(context);
          final screenSize = MediaQuery.sizeOf(context);
          final maxSheetHeight = screenSize.height * 0.92;
          final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;
          final pinBottomActions =
              textScale < 1.35 &&
              screenSize.height >= 560 &&
              viewInsets.bottom == 0;
          final hasEmail = _emailController.text.trim().isNotEmpty;
          final showCloudPolishBtn =
              !_isPolishing &&
              _draft.canPolishWithCloud &&
              _draft.inferenceSource == InferenceSource.offlineDeterministic &&
              (_draft.redactedCloudPayload?.trim().isNotEmpty ?? false);

          final actionBar = _AskMakerActionBar(
            copyLabel: l10n.askMakerBtnCopy,
            shareLabel: l10n.askMakerBtnShare,
            emailLabel: l10n.askMakerBtnEmail,
            emailIsPrimary: hasEmail,
            onCopy: () => unawaited(_copyMessage(l10n)),
            onShare: () => unawaited(_shareMessage(l10n)),
            onEmail: () => unawaited(_openInEmailApp(l10n)),
          );

          return AnimatedPadding(
            duration: reduceMotion
                ? Duration.zero
                : const Duration(milliseconds: 180),
            curve: Curves.easeOutCubic,
            padding: EdgeInsets.only(bottom: viewInsets.bottom),
            child: SafeArea(
              top: true,
              bottom: false,
              child: ConstrainedBox(
                constraints: BoxConstraints(maxHeight: maxSheetHeight),
                child: Material(
                  key: const Key('ask_app_maker_sheet'),
                  color: surfaces.sheetSurface,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(32),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Compact pinned header bar
                      Padding(
                        padding: const EdgeInsets.fromLTRB(24, 12, 16, 12),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(
                              child: Container(
                                width: 40,
                                height: 4,
                                decoration: BoxDecoration(
                                  color: scheme.outlineVariant,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const ExcludeSemantics(
                                  child: DeniAnimatedMascot(
                                    size: 42,
                                    pose: DeniPose.explaining,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Semantics(
                                        header: true,
                                        child: Text(
                                          l10n.askMakerSheetTitle,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: m3e.typeScale.titleLarge
                                              .copyWith(
                                                color: scheme.onSurface,
                                              ),
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        '${widget.receipt.subjectTitle} · ${l10n.askMakerQuotesUsedCount(_draft.verifiedQuoteCount)}',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: m3e.typeScale.labelMedium
                                            .copyWith(
                                              color: scheme.onSurfaceVariant,
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                IconButton(
                                  key: const Key('ask_maker_close_btn'),
                                  tooltip: l10n.tooltipClose,
                                  constraints: const BoxConstraints(
                                    minWidth: 48,
                                    minHeight: 48,
                                  ),
                                  onPressed: () => Navigator.of(context).pop(),
                                  icon: Icon(
                                    LucideIcons.x,
                                    size: 20,
                                    color: scheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Divider(height: 1, color: surfaces.hairlineBorder),

                      // Scrollable provenance, editable fields, and (at high text scale) actions
                      Flexible(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.fromLTRB(
                            24,
                            14,
                            24,
                            pinBottomActions
                                ? 16
                                : MediaQuery.paddingOf(context).bottom + 20,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  EnpriveProvenanceChip(
                                    source: _draft.inferenceSource,
                                  ),
                                  if (_isPolishing)
                                    Semantics(
                                      liveRegion: true,
                                      child: Container(
                                        key: const Key(
                                          'ask_maker_polishing_pill',
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          color: surfaces.cardMuted,
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                          border: Border.all(
                                            color: surfaces.hairlineBorder,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            if (reduceMotion)
                                              Icon(
                                                LucideIcons.sparkles,
                                                size: 14,
                                                color: scheme.primary,
                                              )
                                            else
                                              SizedBox(
                                                width: 14,
                                                height: 14,
                                                child:
                                                    CircularProgressIndicator(
                                                      strokeWidth: 2,
                                                      color: scheme.primary,
                                                    ),
                                              ),
                                            const SizedBox(width: 8),
                                            Flexible(
                                              child: Text(
                                                l10n.askMakerPolishingStatus,
                                                style: m3e.typeScale.labelMedium
                                                    .copyWith(
                                                      color: scheme.onSurface,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  if (showCloudPolishBtn)
                                    OutlinedButton.icon(
                                      key: const Key(
                                        'ask_maker_cloud_polish_btn',
                                      ),
                                      style: OutlinedButton.styleFrom(
                                        minimumSize: const Size(48, 48),
                                        tapTargetSize:
                                            MaterialTapTargetSize.padded,
                                        foregroundColor:
                                            semantics.inCloud.foreground,
                                        side: BorderSide(
                                          color: semantics.inCloud.border,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                        ),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 10,
                                        ),
                                      ),
                                      onPressed: () => unawaited(
                                        _handlePolishWithCloud(l10n),
                                      ),
                                      icon: const Icon(
                                        LucideIcons.sparkles,
                                        size: 16,
                                      ),
                                      label: Text(
                                        l10n.askMakerPolishWithCloudBtn,
                                        style: m3e.typeScale.labelLarge
                                            .copyWith(
                                              fontWeight: FontWeight.w700,
                                            ),
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 14),
                              // Optional developer email field
                              Text(
                                l10n.askMakerEmailFieldLabel,
                                style: m3e.typeScale.labelLarge.copyWith(
                                  color: scheme.onSurface,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Directionality(
                                textDirection: TextDirection.ltr,
                                child: TextField(
                                  key: const Key('ask_maker_email_field'),
                                  controller: _emailController,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  style: m3e.typeScale.bodyMedium.copyWith(
                                    color: scheme.onSurface,
                                  ),
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: scheme.surfaceContainerHigh,
                                    prefixIcon: Icon(
                                      LucideIcons.mail,
                                      size: 18,
                                      color: scheme.onSurfaceVariant,
                                    ),
                                    hintText: 'privacy@example.com',
                                    helperText: _draft.hasDetectedEmail
                                        ? l10n.askMakerEmailFoundHint
                                        : l10n.askMakerEmailEmptyHint,
                                    helperMaxLines: 3,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(
                                        EnpriveRadii.field,
                                      ),
                                      borderSide: BorderSide(
                                        color: scheme.outline,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Subject field
                              Text(
                                l10n.askMakerSubjectFieldLabel,
                                style: m3e.typeScale.labelLarge.copyWith(
                                  color: scheme.onSurface,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 6),
                              TextField(
                                key: const Key('ask_maker_subject_field'),
                                controller: _subjectController,
                                textInputAction: TextInputAction.next,
                                style: m3e.typeScale.bodyMedium.copyWith(
                                  color: scheme.onSurface,
                                ),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: scheme.surfaceContainerHigh,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      EnpriveRadii.field,
                                    ),
                                    borderSide: BorderSide(
                                      color: scheme.outline,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Body label + optional reset button
                              Wrap(
                                spacing: 8,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                alignment: WrapAlignment.spaceBetween,
                                children: [
                                  Text(
                                    l10n.askMakerBodyFieldLabel,
                                    style: m3e.typeScale.labelLarge.copyWith(
                                      color: scheme.onSurface,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  if (_hasUserEditedBody)
                                    TextButton.icon(
                                      key: const Key('ask_maker_reset_btn'),
                                      style: TextButton.styleFrom(
                                        minimumSize: const Size(48, 48),
                                        tapTargetSize:
                                            MaterialTapTargetSize.padded,
                                      ),
                                      onPressed: _resetDraft,
                                      icon: const Icon(
                                        LucideIcons.rotateCcw,
                                        size: 16,
                                      ),
                                      label: Text(l10n.askMakerResetDraftBtn),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              TextField(
                                key: const Key('ask_maker_body_field'),
                                controller: _bodyController,
                                maxLines: null,
                                minLines: 8,
                                keyboardType: TextInputType.multiline,
                                style: m3e.typeScale.bodyMedium.copyWith(
                                  color: scheme.onSurface,
                                  height: 1.48,
                                ),
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: scheme.surfaceContainerHigh,
                                  alignLabelWithHint: true,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(
                                      EnpriveRadii.field,
                                    ),
                                    borderSide: BorderSide(
                                      color: scheme.outline,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 14),

                              if (!pinBottomActions) ...[
                                const SizedBox(height: 14),
                                _SelfSendNoticeBox(
                                  text: l10n.askMakerSelfSendNotice,
                                ),
                                if (_statusFeedback != null) ...[
                                  const SizedBox(height: 10),
                                  _FeedbackBanner(
                                    text: _statusFeedback!,
                                    isWarning: _statusIsWarning,
                                  ),
                                ],
                                const SizedBox(height: 16),
                                actionBar,
                              ],
                            ],
                          ),
                        ),
                      ),

                      if (pinBottomActions) ...[
                        Divider(height: 1, color: surfaces.hairlineBorder),
                        // Pinned self-send reassurance + live feedback + adaptive bottom action bar
                        SafeArea(
                          top: false,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                if (_statusFeedback != null) ...[
                                  _FeedbackBanner(
                                    text: _statusFeedback!,
                                    isWarning: _statusIsWarning,
                                  ),
                                  const SizedBox(height: 8),
                                ],
                                Row(
                                  key: const Key('ask_maker_self_send_notice'),
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 1),
                                      child: ExcludeSemantics(
                                        child: Icon(
                                          LucideIcons.info,
                                          size: 15,
                                          color: scheme.onSurfaceVariant,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        l10n.askMakerSelfSendNotice,
                                        style: m3e.typeScale.bodySmall.copyWith(
                                          color: scheme.onSurfaceVariant,
                                          fontWeight: FontWeight.w600,
                                          height: 1.35,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                actionBar,
                              ],
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Adaptive 3-button action bar that sits cleanly in a single row on standard
/// widths and stacks vertically with 8dp gaps on narrow widths or 200% text
/// scale so labels never clip or overflow.
class _SelfSendNoticeBox extends StatelessWidget {
  final String text;

  const _SelfSendNoticeBox({required this.text});

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final semantics = context.enpriveSemantics;
    return Container(
      key: const Key('ask_maker_self_send_notice'),
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: semantics.unknown.background,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: semantics.unknown.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ExcludeSemantics(
            child: Icon(
              LucideIcons.info,
              size: 18,
              color: semantics.unknown.foreground,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: m3e.typeScale.bodySmall.copyWith(
                color: semantics.unknown.foreground,
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedbackBanner extends StatelessWidget {
  final String text;
  final bool isWarning;

  const _FeedbackBanner({required this.text, required this.isWarning});

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final semantics = context.enpriveSemantics;
    final pair = isWarning ? semantics.reviewRecommended : semantics.onDevice;
    return Semantics(
      liveRegion: true,
      child: Container(
        key: const Key('ask_maker_feedback_banner'),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: pair.background,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: pair.border),
        ),
        child: Row(
          children: [
            ExcludeSemantics(
              child: Icon(
                isWarning ? LucideIcons.info : LucideIcons.check,
                size: 16,
                color: pair.foreground,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: m3e.typeScale.bodySmall.copyWith(
                  color: pair.foreground,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AskMakerActionBar extends StatelessWidget {
  final String copyLabel;
  final String shareLabel;
  final String emailLabel;
  final bool emailIsPrimary;
  final VoidCallback onCopy;
  final VoidCallback onShare;
  final VoidCallback onEmail;

  const _AskMakerActionBar({
    required this.copyLabel,
    required this.shareLabel,
    required this.emailLabel,
    required this.emailIsPrimary,
    required this.onCopy,
    required this.onShare,
    required this.onEmail,
  });

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    final textScale = MediaQuery.textScalerOf(context).scale(14) / 14;

    Widget buildAction({
      required Key key,
      required String label,
      required IconData icon,
      required bool isFilled,
      required bool isTonal,
      required VoidCallback onPressed,
    }) {
      if (isFilled) {
        return FilledButton.icon(
          key: key,
          style: FilledButton.styleFrom(
            minimumSize: const Size(48, 48),
            tapTargetSize: MaterialTapTargetSize.padded,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          onPressed: onPressed,
          icon: Icon(icon, size: 17),
          label: Text(label, textAlign: TextAlign.center),
        );
      }
      if (isTonal) {
        return FilledButton.tonalIcon(
          key: key,
          style: FilledButton.styleFrom(
            backgroundColor: scheme.secondaryContainer,
            foregroundColor: scheme.onSecondaryContainer,
            minimumSize: const Size(48, 48),
            tapTargetSize: MaterialTapTargetSize.padded,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999),
            ),
          ),
          onPressed: onPressed,
          icon: Icon(icon, size: 17),
          label: Text(label, textAlign: TextAlign.center),
        );
      }
      return OutlinedButton.icon(
        key: key,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          tapTargetSize: MaterialTapTargetSize.padded,
          foregroundColor: scheme.onSurface,
          side: BorderSide(color: scheme.outlineVariant),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        onPressed: onPressed,
        icon: Icon(icon, size: 17),
        label: Text(label, textAlign: TextAlign.center),
      );
    }

    final copyBtn = buildAction(
      key: const Key('ask_maker_copy_btn'),
      label: copyLabel,
      icon: LucideIcons.copy,
      isFilled: false,
      isTonal: false,
      onPressed: onCopy,
    );
    final shareBtn = buildAction(
      key: const Key('ask_maker_share_btn'),
      label: shareLabel,
      icon: LucideIcons.share2,
      isFilled: !emailIsPrimary,
      isTonal: emailIsPrimary,
      onPressed: onShare,
    );
    final emailBtn = buildAction(
      key: const Key('ask_maker_email_btn'),
      label: emailLabel,
      icon: LucideIcons.mail,
      isFilled: emailIsPrimary,
      isTonal: !emailIsPrimary,
      onPressed: onEmail,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final shouldStack = constraints.maxWidth < 360 || textScale >= 1.35;
        if (shouldStack) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (emailIsPrimary) emailBtn else shareBtn,
              const SizedBox(height: 8),
              if (emailIsPrimary) shareBtn else emailBtn,
              const SizedBox(height: 8),
              copyBtn,
            ],
          );
        }

        // Standard width: Copy + Share on one row, Email full-width or inline.
        if (constraints.maxWidth >= 460) {
          return Row(
            children: [
              copyBtn,
              const SizedBox(width: 8),
              shareBtn,
              const SizedBox(width: 8),
              Expanded(child: emailBtn),
            ],
          );
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(child: copyBtn),
                const SizedBox(width: 8),
                Expanded(child: shareBtn),
              ],
            ),
            const SizedBox(height: 8),
            emailBtn,
          ],
        );
      },
    );
  }
}
