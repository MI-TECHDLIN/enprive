import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/enprive_theme.dart';
import '../../domain/permissions/watched_app_change_detector.dart';
import '../../l10n/app_localizations.dart';
import '../../services/platform/hybrid_ai_bridge.dart';

/// User choice returned from [WhatChangedSheet].
enum WhatChangedAction {
  reviewApp,
  markSeen,
}

/// Modal detail sheet explaining what sensitive permissions changed on a
/// watched installed app since the user saved a check: before vs. now, one
/// plain-language line on what each permission allows, a calibrated privacy
/// notice, and actions to "Review this app" or "Mark as seen".
class WhatChangedSheet extends StatefulWidget {
  final WatchedAppChangeAlert alert;
  final HybridAiBridge? bridge;

  const WhatChangedSheet({
    super.key,
    required this.alert,
    this.bridge,
  });

  static Future<WhatChangedAction?> show(
    BuildContext context, {
    required WatchedAppChangeAlert alert,
    HybridAiBridge? bridge,
  }) {
    return showModalBottomSheet<WhatChangedAction>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => WhatChangedSheet(alert: alert, bridge: bridge),
    );
  }

  /// Calm 1-time priming dialog shown on Android 13+ before requesting
  /// `POST_NOTIFICATIONS` (only after saving a watched app or turning watching
  /// ON in Settings, never on cold launch).
  static Future<bool?> showNotificationPrimeDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    final surfaces = context.enpriveSurfaces;

    return showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        key: const Key('watch_notif_prime_dialog'),
        backgroundColor: surfaces.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EnpriveRadii.xl),
          side: BorderSide(color: surfaces.hairlineBorder),
        ),
        icon: Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: scheme.primaryContainer,
            shape: BoxShape.circle,
          ),
          child: Icon(
            LucideIcons.bellRing,
            size: 22,
            color: scheme.onPrimaryContainer,
          ),
        ),
        title: Text(
          l10n.watchAppsNotifPrimeTitle,
          style: m3e.typeScale.titleLarge.copyWith(color: scheme.onSurface),
          textAlign: TextAlign.center,
        ),
        content: Text(
          l10n.watchAppsNotifPrimeBody,
          style: m3e.typeScale.bodyMedium.copyWith(
            color: scheme.onSurfaceVariant,
            height: 1.45,
          ),
        ),
        actions: [
          TextButton(
            key: const Key('watch_notif_prime_skip_btn'),
            style: TextButton.styleFrom(
              minimumSize: const Size(48, 48),
              tapTargetSize: MaterialTapTargetSize.padded,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.watchAppsNotifPrimeSkipBtn),
          ),
          FilledButton(
            key: const Key('watch_notif_prime_allow_btn'),
            style: FilledButton.styleFrom(
              minimumSize: const Size(48, 48),
              tapTargetSize: MaterialTapTargetSize.padded,
            ),
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.watchAppsNotifPrimeAllowBtn),
          ),
        ],
      ),
    );
  }

  @override
  State<WhatChangedSheet> createState() => _WhatChangedSheetState();
}

class _WhatChangedSheetState extends State<WhatChangedSheet> {
  Uint8List? _iconBytes;

  @override
  void initState() {
    super.initState();
    unawaited(_loadIcon());
  }

  Future<void> _loadIcon() async {
    final bridge = widget.bridge;
    if (bridge == null) return;
    final bytes = await bridge.getAppIcon(widget.alert.packageName);
    if (!mounted || bytes == null || bytes.isEmpty) return;
    setState(() => _iconBytes = bytes);
  }

  String _formatDate(BuildContext context, DateTime dt) {
    final localeTag = Localizations.maybeLocaleOf(context)?.toLanguageTag();
    try {
      return DateFormat.MMMd(localeTag).format(dt);
    } catch (_) {
      return DateFormat('MMM d').format(dt);
    }
  }

  String _stateLabel(
    AppLocalizations l10n, {
    required bool requested,
    required bool granted,
  }) {
    if (granted) return l10n.whatChangedStateAllowed;
    if (requested) return l10n.whatChangedStateRequestedNotAllowed;
    return l10n.whatChangedStateNotRequested;
  }

  @override
  Widget build(BuildContext context) {
    return EnpriveM3EBridgeScope.ensure(
      context,
      child: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context)!;
          final m3e = EnpriveM3ETheme.of(context);
          final scheme = m3e.colorScheme;
          final surfaces = context.enpriveSurfaces;
          final amber = context.enpriveSemantics.reviewRecommended;
          final textScale = MediaQuery.textScalerOf(context).scale(1.0);
          final alert = widget.alert;
          final oldVersion = alert.formattedOldVersion;
          final newVersion = alert.formattedNewVersion;
          final showVersionLine =
              alert.versionChanged && oldVersion != null && newVersion != null;
          final baselineDate = alert.baseline.baselineCapturedAtMs > 0
              ? _formatDate(context, alert.baseline.baselineCapturedAt)
              : null;
          final initial = alert.appName.trim().isEmpty
              ? '?'
              : alert.appName.trim().characters.first.toUpperCase();

          return Align(
            alignment: Alignment.bottomCenter,
            child: ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: 680,
                maxHeight: MediaQuery.sizeOf(context).height * 0.90,
              ),
              child: Material(
                key: const Key('what_changed_sheet'),
                color: surfaces.sheetSurface,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(EnpriveRadii.sheet),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: SafeArea(
                  top: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 10),
                      Center(
                        child: Container(
                          width: 36,
                          height: 4,
                          decoration: BoxDecoration(
                            color: scheme.outlineVariant,
                            borderRadius: BorderRadius.circular(
                              EnpriveRadii.pill,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(
                          20,
                          14,
                          12,
                          12,
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ExcludeSemantics(
                              child: _AppIconMedallion(
                                iconBytes: _iconBytes,
                                initial: initial,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Semantics(
                                    header: true,
                                    child: Text(
                                      l10n.whatChangedSheetTitle(alert.appName),
                                      style: m3e.typeScale.titleLarge.copyWith(
                                        color: scheme.onSurface,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Directionality(
                                    textDirection: TextDirection.ltr,
                                    child: Text(
                                      '${l10n.appIdPrefix}: ${alert.packageName}',
                                      style: m3e.typeScale.bodySmall.copyWith(
                                        color: scheme.onSurfaceVariant,
                                      ),
                                    ),
                                  ),
                                  if (showVersionLine) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      l10n.whatChangedVersionLine(
                                        oldVersion,
                                        newVersion,
                                      ),
                                      style: m3e.typeScale.labelMedium.copyWith(
                                        color: scheme.primary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            IconButton(
                              key: const Key('what_changed_close_btn'),
                              tooltip: MaterialLocalizations.of(
                                context,
                              ).closeButtonTooltip,
                              style: IconButton.styleFrom(
                                minimumSize: const Size(48, 48),
                                tapTargetSize: MaterialTapTargetSize.padded,
                                foregroundColor: scheme.onSurfaceVariant,
                              ),
                              icon: const Icon(LucideIcons.x, size: 22),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        ),
                      ),
                      Divider(height: 1, color: scheme.outlineVariant),
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (var i = 0;
                                  i < alert.reportableItems.length;
                                  i++) ...[
                                if (i > 0) const SizedBox(height: 12),
                                _PermissionChangeCard(
                                  item: alert.reportableItems[i],
                                  baselineDate: baselineDate,
                                  beforeState: _stateLabel(
                                    l10n,
                                    requested:
                                        alert.reportableItems[i].wasRequested,
                                    granted:
                                        alert.reportableItems[i].wasGranted,
                                  ),
                                  nowState: _stateLabel(
                                    l10n,
                                    requested:
                                        alert.reportableItems[i].nowRequested,
                                    granted:
                                        alert.reportableItems[i].nowGranted,
                                  ),
                                  headerText: alert
                                          .reportableItems[i]
                                          .isNewlyRequested
                                      ? l10n.whatChangedNewPermissionHeader(
                                          alert.reportableItems[i].friendlyName,
                                        )
                                      : l10n.whatChangedNewlyAllowedHeader(
                                          alert.reportableItems[i].friendlyName,
                                        ),
                                  beforeLabel: l10n.whatChangedBeforeLabel,
                                  nowLabel: l10n.whatChangedNowLabel,
                                  whatAllowsLabel:
                                      l10n.whatChangedWhatItAllowsLabel,
                                ),
                              ],
                              if (alert.removedPermissions.isNotEmpty) ...[
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: surfaces.cardMuted,
                                    borderRadius: BorderRadius.circular(
                                      EnpriveRadii.md,
                                    ),
                                  ),
                                  child: Text(
                                    l10n.whatChangedRemovedNote(
                                      alert.removedPermissions
                                          .map((e) => e.friendlyName)
                                          .join(', '),
                                    ),
                                    style: m3e.typeScale.bodySmall.copyWith(
                                      color: scheme.onSurfaceVariant,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                              const SizedBox(height: 16),
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: surfaces.card,
                                  borderRadius: BorderRadius.circular(
                                    EnpriveRadii.md,
                                  ),
                                  border: Border.all(
                                    color: surfaces.hairlineBorder,
                                  ),
                                ),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(top: 2),
                                      child: Icon(
                                        LucideIcons.info,
                                        size: 18,
                                        color: amber.foreground,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        l10n.whatChangedCalibratedNotice,
                                        style: m3e.typeScale.bodySmall.copyWith(
                                          color: scheme.onSurfaceVariant,
                                          height: 1.45,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Divider(height: 1, color: scheme.outlineVariant),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final stackVertically =
                                constraints.maxWidth < 340 || textScale > 1.35;
                            final reviewBtn = FilledButton(
                              key: const Key('what_changed_review_btn'),
                              style: FilledButton.styleFrom(
                                minimumSize: const Size(48, 48),
                                tapTargetSize: MaterialTapTargetSize.padded,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    EnpriveRadii.pill,
                                  ),
                                ),
                              ),
                              onPressed: () => Navigator.of(
                                context,
                              ).pop(WhatChangedAction.reviewApp),
                              child: Text(
                                l10n.whatChangedBtnReviewApp,
                                textAlign: TextAlign.center,
                              ),
                            );
                            final markSeenBtn = OutlinedButton(
                              key: const Key('what_changed_mark_seen_btn'),
                              style: OutlinedButton.styleFrom(
                                minimumSize: const Size(48, 48),
                                tapTargetSize: MaterialTapTargetSize.padded,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(
                                    EnpriveRadii.pill,
                                  ),
                                ),
                              ),
                              onPressed: () => Navigator.of(
                                context,
                              ).pop(WhatChangedAction.markSeen),
                              child: Text(
                                l10n.whatChangedBtnMarkSeen,
                                textAlign: TextAlign.center,
                              ),
                            );

                            if (stackVertically) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  reviewBtn,
                                  const SizedBox(height: 8),
                                  markSeenBtn,
                                ],
                              );
                            }
                            return Row(
                              children: [
                                Expanded(child: markSeenBtn),
                                const SizedBox(width: 12),
                                Expanded(child: reviewBtn),
                              ],
                            );
                          },
                        ),
                      ),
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

class _AppIconMedallion extends StatelessWidget {
  final Uint8List? iconBytes;
  final String initial;

  const _AppIconMedallion({required this.iconBytes, required this.initial});

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    if (iconBytes != null && iconBytes!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Image.memory(
          iconBytes!,
          width: 44,
          height: 44,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _fallback(m3e, scheme),
        ),
      );
    }
    return _fallback(m3e, scheme);
  }

  Widget _fallback(dynamic m3e, dynamic scheme) {
    return Container(
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: scheme.secondaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        initial,
        style: m3e.typeScale.titleLarge.copyWith(
          color: scheme.onSecondaryContainer,
        ),
      ),
    );
  }
}

class _PermissionChangeCard extends StatelessWidget {
  final PermissionChangeItem item;
  final String? baselineDate;
  final String beforeState;
  final String nowState;
  final String headerText;
  final String beforeLabel;
  final String nowLabel;
  final String whatAllowsLabel;

  const _PermissionChangeCard({
    required this.item,
    required this.baselineDate,
    required this.beforeState,
    required this.nowState,
    required this.headerText,
    required this.beforeLabel,
    required this.nowLabel,
    required this.whatAllowsLabel,
  });

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    final surfaces = context.enpriveSurfaces;
    final amber = context.enpriveSemantics.reviewRecommended;
    final textScale = MediaQuery.textScalerOf(context).scale(1.0);
    final resolvedBeforeLabel =
        baselineDate != null ? '$beforeLabel ($baselineDate)' : beforeLabel;

    return Semantics(
      container: true,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: surfaces.card,
          borderRadius: BorderRadius.circular(EnpriveRadii.card),
          border: Border.all(color: surfaces.hairlineBorder),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: amber.background,
                borderRadius: BorderRadius.circular(EnpriveRadii.chip),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    LucideIcons.triangleAlert,
                    size: 16,
                    color: amber.foreground,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      headerText,
                      style: m3e.typeScale.labelLarge.copyWith(
                        color: amber.foreground,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            LayoutBuilder(
              builder: (context, constraints) {
                final stackRows =
                    constraints.maxWidth < 340 || textScale > 1.3;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _BeforeNowRow(
                      label: resolvedBeforeLabel,
                      value: beforeState,
                      isEmphasized: false,
                      stack: stackRows,
                    ),
                    const SizedBox(height: 10),
                    _BeforeNowRow(
                      label: nowLabel,
                      value: nowState,
                      isEmphasized: true,
                      stack: stackRows,
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 12),
            Divider(height: 1, color: scheme.outlineVariant),
            const SizedBox(height: 12),
            Text(
              whatAllowsLabel,
              style: m3e.typeScale.labelMedium.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              item.whatPermissionAllows,
              style: m3e.typeScale.bodyMedium.copyWith(
                color: scheme.onSurface,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BeforeNowRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isEmphasized;
  final bool stack;

  const _BeforeNowRow({
    required this.label,
    required this.value,
    required this.isEmphasized,
    required this.stack,
  });

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    final amber = context.enpriveSemantics.reviewRecommended;

    final labelWidget = Text(
      label,
      style: m3e.typeScale.bodySmall.copyWith(
        color: scheme.onSurfaceVariant,
        fontWeight: FontWeight.w600,
      ),
    );
    final valueWidget = Text(
      value,
      style: m3e.typeScale.bodyMedium.copyWith(
        color: isEmphasized ? amber.foreground : scheme.onSurface,
        fontWeight: isEmphasized ? FontWeight.w700 : FontWeight.w500,
      ),
    );

    if (stack) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          labelWidget,
          const SizedBox(height: 2),
          valueWidget,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 4, child: labelWidget),
        const SizedBox(width: 12),
        Expanded(flex: 6, child: valueWidget),
      ],
    );
  }
}
