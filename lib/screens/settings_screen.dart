import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:material_3_expressive/material_3_expressive.dart';

import '../core/theme/enprive_theme.dart';
import '../l10n/app_localizations.dart';
import '../l10n/enprive_languages.dart';
import '../services/platform/companion_bridge.dart';
import '../services/platform/hybrid_ai_bridge.dart';
import '../services/storage/receipt_repository.dart';
import '../widgets/deni_animated_mascot.dart';
import '../widgets/enprive_tactile_button.dart';
import '../widgets/language_picker_sheet.dart';
import '../widgets/m3e/enprive_connected_button_group.dart';
import '../widgets/m3e/enprive_m3e_components.dart';
import '../widgets/private_readiness_sheet.dart';

/// Settings & Private Analysis Readiness Screen with Material 3 Expressive
/// token integration, System/Light/Dark appearance control, and 3-tier Deni LOD.
class SettingsScreen extends StatefulWidget {
  final HybridAiBridge bridge;
  final CompanionBridge? companionBridge;
  final DeviceCapability? capability;
  final ExplanationDepth explanationDepth;
  final Locale currentLocale;
  final ThemeMode currentThemeMode;
  final int savedReceiptsCount;
  final ValueChanged<ExplanationDepth> onExplanationDepthChanged;
  final ValueChanged<Locale> onLocaleChanged;
  final ValueChanged<ThemeMode>? onThemeModeChanged;
  final VoidCallback onRefreshCapability;
  final VoidCallback onClearAllReceipts;
  final VoidCallback? onReplayOnboarding;
  final VoidCallback? onOpenCompanion;
  final bool watchCheckedAppsEnabled;
  final ValueChanged<bool>? onWatchCheckedAppsChanged;
  final bool showAppBar;

  const SettingsScreen({
    super.key,
    required this.bridge,
    this.companionBridge,
    required this.capability,
    required this.explanationDepth,
    required this.currentLocale,
    this.currentThemeMode = ThemeMode.system,
    required this.savedReceiptsCount,
    required this.onExplanationDepthChanged,
    required this.onLocaleChanged,
    this.onThemeModeChanged,
    required this.onRefreshCapability,
    required this.onClearAllReceipts,
    this.onReplayOnboarding,
    this.onOpenCompanion,
    this.watchCheckedAppsEnabled = false,
    this.onWatchCheckedAppsChanged,
    this.showAppBar = false,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen>
    with WidgetsBindingObserver {
  bool _isCheckingModel = false;
  bool? _lastCheckWasOnDeviceReady;
  UsageAccessState _usageAccessState = UsageAccessState.denied;
  QuickSettingsTileStatus? _tileStatus;

  CompanionBridge get _companion =>
      widget.companionBridge ?? CompanionBridge();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_refreshCompanionStatuses());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_refreshCompanionStatuses());
    }
  }

  Future<void> _refreshCompanionStatuses() async {
    final access = await _companion.checkUsageAccess();
    final tile = await _companion.getQuickSettingsTileStatus();
    if (!mounted) return;
    setState(() {
      _usageAccessState = access.status;
      _tileStatus = tile;
    });
  }

  Future<void> _handleTileAction(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final status = _tileStatus ?? await _companion.getQuickSettingsTileStatus();
    if (!context.mounted) return;
    if (status.isTileAdded) {
      _showQuickSettingsInstructionsDialog(
        context,
        title: l10n.quickSettingsReadyDialogTitle,
        body: l10n.quickSettingsReadyDialogBody,
      );
      return;
    }
    if (!status.canRequestDirectAdd || status.hasDeclinedBefore) {
      _showQuickSettingsInstructionsDialog(
        context,
        title: l10n.quickSettingsManualDialogTitle,
        body: l10n.quickSettingsManualDialogBody,
      );
      return;
    }

    final outcome = await _companion.requestQuickSettingsTile();
    await _refreshCompanionStatuses();
    if (!context.mounted) return;

    final note = switch (outcome) {
      TileAddOutcome.tileAdded => l10n.quickSettingsSnackAdded,
      TileAddOutcome.alreadyAdded => l10n.quickSettingsSnackAlreadyAdded,
      TileAddOutcome.declined => l10n.quickSettingsSnackDeclined,
      TileAddOutcome.manualRequired => l10n.quickSettingsSnackManual,
      TileAddOutcome.failed ||
      TileAddOutcome.unavailable => l10n.quickSettingsSnackUnavailable,
    };
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(note), behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _openUsageAccessFlow(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final opened = await _companion.openUsageAccessSettings();
    if (!context.mounted) return;
    if (!opened) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.usageAccessOpenFailedSnack),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _showQuickSettingsInstructionsDialog(
    BuildContext context, {
    required String title,
    required String body,
  }) {
    final l10n = AppLocalizations.of(context)!;
    final surfaces = context.enpriveSurfaces;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: surfaces.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EnpriveRadii.xl),
          side: BorderSide(color: surfaces.hairlineBorder),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        content: Text(body),
        actions: [
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.btnGotIt),
          ),
        ],
      ),
    );
  }

  Future<void> _handleCheckOrPrepareModel() async {
    if (_isCheckingModel) return;
    setState(() => _isCheckingModel = true);
    final updated = await PrivateReadinessSheet.show(
      context,
      bridge: widget.bridge,
      initialCapability: widget.capability,
    );
    widget.onRefreshCapability();
    if (!mounted) return;
    setState(() {
      _isCheckingModel = false;
      if (updated != null) {
        _lastCheckWasOnDeviceReady =
            updated.isSupported &&
            updated.modelStatus == ModelDownloadStatus.available;
      }
    });
  }

  Future<void> _confirmClearReceipts(
    BuildContext context,
    AppLocalizations l10n,
  ) async {
    final surfaces = context.enpriveSurfaces;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: surfaces.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EnpriveRadii.xl),
          side: BorderSide(color: surfaces.hairlineBorder),
        ),
        title: Text(
          l10n.confirmClearReceiptsTitle,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        content: Text(
          l10n.confirmClearReceiptsBody(widget.savedReceiptsCount),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.btnCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.btnClear),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      widget.onClearAllReceipts();
    }
  }

  @override
  Widget build(BuildContext context) {
    return EnpriveM3EBridgeScope.ensure(
      context,
      child: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context)!;
          final activeLang = enpriveLanguageByCode(
            widget.currentLocale.languageCode,
          );
          final m3e = EnpriveM3ETheme.of(context);
          final scheme = m3e.colorScheme;
          final surfaces = context.enpriveSurfaces;
          final semantics = context.enpriveSemantics;

          final cap = widget.capability;
          final isReady =
              cap?.isSupported == true &&
              cap?.modelStatus == ModelDownloadStatus.available;
          final effectiveReady = _lastCheckWasOnDeviceReady ?? isReady;

          final prefRows = <Widget>[
            SwitchListTile.adaptive(
              key: const Key('settings_watch_apps_switch'),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 6,
              ),
              secondary: Icon(
                LucideIcons.bellRing,
                color: scheme.onSurfaceVariant,
              ),
              title: Text(
                l10n.watchAppsSettingTitle,
                style: m3e.typeScale.titleMedium.copyWith(
                  color: scheme.onSurface,
                ),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  l10n.watchAppsSettingSubtitle,
                  style: m3e.typeScale.bodySmall.copyWith(
                    color: scheme.onSurfaceVariant,
                    height: 1.35,
                  ),
                ),
              ),
              value: widget.watchCheckedAppsEnabled,
              onChanged: widget.onWatchCheckedAppsChanged,
            ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 4,
              ),
              onTap: () async {
                final picked = await EnpriveLanguagePickerSheet.show(
                  context,
                  currentLocale: widget.currentLocale,
                );
                if (picked != null) {
                  widget.onLocaleChanged(picked);
                }
              },
              leading: Icon(
                LucideIcons.languages,
                color: scheme.onSurfaceVariant,
              ),
              title: Text(
                l10n.languageTitle,
                style: m3e.typeScale.titleMedium.copyWith(
                  color: scheme.onSurface,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activeLang.nativeName,
                    style: m3e.typeScale.bodyMedium.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.translationDraftNotice,
                    key: const Key('settings_translation_draft_note'),
                    style: m3e.typeScale.bodySmall.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            if (widget.onReplayOnboarding != null)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 4,
                ),
                onTap: widget.onReplayOnboarding,
                leading: Icon(
                  LucideIcons.sparkles,
                  color: scheme.onSurfaceVariant,
                ),
                title: Text(
                  l10n.meetDeniGuide,
                  style: m3e.typeScale.titleMedium.copyWith(
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 4,
              ),
              leading: Icon(
                LucideIcons.trash2,
                color: scheme.onSurfaceVariant,
              ),
              title: Text(
                l10n.clearSavedReceiptsCount(widget.savedReceiptsCount),
                style: m3e.typeScale.titleMedium.copyWith(
                  color: scheme.onSurface,
                ),
              ),
              trailing: TextButton(
                onPressed: widget.savedReceiptsCount == 0
                    ? null
                    : () => _confirmClearReceipts(context, l10n),
                child: Text(
                  l10n.btnClear,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: widget.savedReceiptsCount == 0
                        ? surfaces.disabledFg
                        : scheme.error,
                  ),
                ),
              ),
            ),
          ];

          final scrollBody = SafeArea(
            top: !widget.showAppBar,
            child: Align(
              alignment: Alignment.topCenter,
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(
                    EnpriveSpacing.marginFor(MediaQuery.sizeOf(context).width),
                    widget.showAppBar ? 8 : 12,
                    EnpriveSpacing.marginFor(MediaQuery.sizeOf(context).width),
                    32,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (!widget.showAppBar) ...[
                        Text(
                          l10n.settingsTitle,
                          style: m3e.typography.emphasized.headlineMedium
                              .copyWith(color: scheme.onSurface),
                        ),
                        const SizedBox(height: 20),
                      ],

                  // 1. Readiness: compact Deni beside the status, one tonal action.
                  EnpriveMaterialCardSurface(
                    key: const Key('settings_readiness_card'),
                    borderRadius: BorderRadius.circular(EnpriveRadii.card),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            ExcludeSemantics(
                              child: SizedBox(
                                width: 56,
                                height: 56,
                                child: Center(
                                  child: DeniAnimatedMascot(
                                    size: 46,
                                    pose: _isCheckingModel
                                        ? DeniPose.thinking
                                        : (effectiveReady
                                              ? DeniPose.idle
                                              : DeniPose.support),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    l10n.privateAnalysisTitle,
                                    style: m3e.typeScale.titleMedium.copyWith(
                                      color: scheme.onSurface,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    effectiveReady
                                        ? l10n.onDeviceReadyMsg
                                        : l10n.localScannerProtectedMsg,
                                    style: m3e.typeScale.bodyMedium.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        EnpriveTactileButton(
                          label: _isCheckingModel
                              ? l10n.statusChecking
                              : l10n.btnCheckReadiness,
                          isSecondary: true,
                          height: 48,
                          onPressed: _isCheckingModel
                              ? null
                              : _handleCheckOrPrepareModel,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 28),

                  // 2. Explanation Depth Selector (48dp+ accessible touch targets)
                  Text(
                    l10n.howShouldDeniExplain,
                    style: m3e.typeScale.titleMedium.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 12),
                  EnpriveConnectedButtonGroup<ExplanationDepth>(
                    selected: widget.explanationDepth,
                    onSelected: widget.onExplanationDepthChanged,
                    options: [
                      EnpriveGroupOption(
                        value: ExplanationDepth.simple,
                        label: l10n.depthQuick,
                        icon: LucideIcons.sparkles,
                      ),
                      EnpriveGroupOption(
                        value: ExplanationDepth.balanced,
                        label: l10n.depthBalanced,
                        icon: LucideIcons.scale,
                      ),
                      EnpriveGroupOption(
                        value: ExplanationDepth.detailed,
                        label: l10n.depthFull,
                        icon: LucideIcons.bookOpen,
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // 3. Appearance (System / Light / Dark — Brand-Locked HCT)
                  Text(
                    l10n.appearanceSectionTitle,
                    style: m3e.typeScale.titleMedium.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 12),
                  EnpriveConnectedButtonGroup<ThemeMode>(
                    selected: widget.currentThemeMode,
                    onSelected: (mode) => widget.onThemeModeChanged?.call(mode),
                    options: [
                      EnpriveGroupOption(
                        key: const Key('theme_mode_option_system'),
                        value: ThemeMode.system,
                        label: l10n.themeModeSystem,
                        icon: LucideIcons.smartphone,
                      ),
                      EnpriveGroupOption(
                        key: const Key('theme_mode_option_light'),
                        value: ThemeMode.light,
                        label: l10n.themeModeLight,
                        icon: LucideIcons.sun,
                      ),
                      EnpriveGroupOption(
                        key: const Key('theme_mode_option_dark'),
                        value: ThemeMode.dark,
                        label: l10n.themeModeDark,
                        icon: LucideIcons.moon,
                      ),
                    ],
                  ),

                  const SizedBox(height: 28),

                  // 4. Preferences Group (M3E Tactile Segmented Containment)
                  Text(
                    l10n.preferencesSection,
                    style: m3e.typeScale.titleMedium.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: prefRows.asMap().entries.map((entry) {
                      final idx = entry.key;
                      return Padding(
                        padding: EdgeInsets.only(
                          bottom: idx < prefRows.length - 1 ? 4.0 : 0.0,
                        ),
                        child: EnpriveSegmentedCardTile(
                          index: idx,
                          totalCount: prefRows.length,
                          lipHeight: 2.0,
                          padding: EdgeInsets.zero,
                          child: Material(
                            color: Colors.transparent,
                            child: entry.value,
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 28),

                  // 5. Connect Enprive to Quick Settings & Optional Usage Access
                  Text(
                    l10n.quickSettingsSectionTitle,
                    style: m3e.typeScale.titleMedium.copyWith(
                      color: scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    l10n.quickSettingsSectionSubtitle,
                    style: m3e.typeScale.bodySmall.copyWith(
                      color: scheme.onSurfaceVariant,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ..._buildCompanionSetupCards(
                    context,
                    l10n,
                    m3e,
                    scheme,
                    semantics,
                  ),
                    ],
                  ),
                ),
              ),
            ),
          );

          if (!widget.showAppBar) {
            return scrollBody;
          }

          return Scaffold(
            backgroundColor: scheme.surface,
            appBar: AppBar(
              titleSpacing: 0,
              leading: IconButton(
                key: const Key('settings_back_btn'),
                tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                icon: Icon(LucideIcons.arrowLeft, color: scheme.onSurface),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              title: Text(
                l10n.settingsTitle,
                style: m3e.typeScale.titleLarge.copyWith(
                  color: scheme.onSurface,
                ),
              ),
            ),
            body: scrollBody,
          );
        },
      ),
    );
  }

  List<Widget> _buildCompanionSetupCards(
    BuildContext context,
    AppLocalizations l10n,
    M3EThemeData m3e,
    M3EColorScheme scheme,
    EnpriveSemanticColors semantics,
  ) {
    final tile = _tileStatus;
    final tileLabel = (tile?.isTileAdded == true)
        ? l10n.quickSettingsStatusAdded
        : (tile?.hasDeclinedBefore == true
              ? l10n.quickSettingsStatusManual
              : (tile?.canRequestDirectAdd == false
                    ? l10n.quickSettingsStatusManual
                    : l10n.quickSettingsStatusNotAdded));
    final usageGranted = _usageAccessState == UsageAccessState.granted;
    final usageLabel = usageGranted
        ? l10n.usageAccessStatusGranted
        : l10n.usageAccessStatusNotGranted;

    final rows = <Widget>[
      ListTile(
        key: const Key('settings_qs_tile_row'),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 6,
        ),
        onTap: () => _handleTileAction(context),
        title: Text(
          l10n.quickSettingsTileTitle,
          style: m3e.typeScale.titleSmall.copyWith(
            fontWeight: FontWeight.w700,
            color: scheme.onSurface,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            l10n.quickSettingsTileSubtitle,
            style: m3e.typeScale.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: tile?.isTileAdded == true
                    ? semantics.noConcern.background
                    : semantics.onDevice.background,
                borderRadius: BorderRadius.circular(EnpriveRadii.pill),
                border: Border.all(
                  color: tile?.isTileAdded == true
                      ? semantics.noConcern.border
                      : semantics.onDevice.border,
                ),
              ),
              child: Text(
                tileLabel,
                style: m3e.typeScale.labelMedium.copyWith(
                  fontWeight: FontWeight.w800,
                  color: tile?.isTileAdded == true
                      ? semantics.noConcern.foreground
                      : semantics.onDevice.foreground,
                ),
              ),
            ),
          ],
        ),
      ),
      ListTile(
        key: const Key('settings_usage_access_row'),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 6,
        ),
        onTap: () => _openUsageAccessFlow(context),
        title: Text(
          l10n.usageAccessTitle,
          style: m3e.typeScale.titleSmall.copyWith(
            fontWeight: FontWeight.w700,
            color: scheme.onSurface,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.usageAccessExplanation,
                style: m3e.typeScale.bodySmall.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  GestureDetector(
                    onTap: () => _showQuickSettingsInstructionsDialog(
                      context,
                      title: l10n.usageAccessManageTitle,
                      body: l10n.usageAccessManageBody,
                    ),
                    child: Text(
                      l10n.usageAccessManageLink,
                      style: m3e.typeScale.labelMedium.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: usageGranted
                ? semantics.noConcern.background
                : semantics.reviewRecommended.background,
            borderRadius: BorderRadius.circular(EnpriveRadii.pill),
            border: Border.all(
              color: usageGranted
                  ? semantics.noConcern.border
                  : semantics.reviewRecommended.border,
            ),
          ),
          child: Text(
            usageLabel,
            style: m3e.typeScale.labelMedium.copyWith(
              fontWeight: FontWeight.w800,
              color: usageGranted
                  ? semantics.noConcern.foreground
                  : semantics.reviewRecommended.foreground,
            ),
          ),
        ),
      ),
      if (widget.onOpenCompanion != null)
        ListTile(
          key: const Key('settings_open_companion_row'),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 4,
          ),
          onTap: widget.onOpenCompanion,
          title: Text(
            l10n.openDeniCompanionTitle,
            style: m3e.typeScale.titleSmall.copyWith(
              fontWeight: FontWeight.w700,
              color: scheme.onSurface,
            ),
          ),
          subtitle: Text(
            l10n.openDeniCompanionSubtitle,
            style: m3e.typeScale.bodySmall.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
        ),
    ];

    return [
      Column(
        children: rows.asMap().entries.map((entry) {
          final idx = entry.key;
          return Padding(
            padding: EdgeInsets.only(bottom: idx < rows.length - 1 ? 4.0 : 0.0),
            child: EnpriveSegmentedCardTile(
              index: idx,
              totalCount: rows.length,
              lipHeight: 2.0,
              padding: EdgeInsets.zero,
              child: Material(
                color: Colors.transparent,
                child: entry.value,
              ),
            ),
          );
        }).toList(),
      ),
    ];
  }
}
