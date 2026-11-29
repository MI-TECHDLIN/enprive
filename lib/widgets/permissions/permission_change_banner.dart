import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/theme/enprive_theme.dart';
import '../../domain/permissions/watched_app_change_detector.dart';
import '../../l10n/app_localizations.dart';

/// Calm amber in-app banner surfacing unseen sensitive-permission changes on
/// saved watched apps. Shown on the Check and Receipts tabs.
class PermissionChangeBanner extends StatelessWidget {
  final List<WatchedAppChangeAlert> alerts;
  final ValueChanged<WatchedAppChangeAlert> onViewChanges;
  final ValueChanged<WatchedAppChangeAlert> onMarkAsSeen;

  const PermissionChangeBanner({
    super.key,
    required this.alerts,
    required this.onViewChanges,
    required this.onMarkAsSeen,
  });

  String _summaryFor(AppLocalizations l10n, WatchedAppChangeAlert alert) {
    final total = alert.reportableItems.length;
    final first = alert.reportableItems.isNotEmpty
        ? alert.reportableItems.first
        : null;
    final permName = first?.friendlyName ?? '';
    if (total <= 1 && alert.newlyRequested.isNotEmpty) {
      return l10n.changeAlertBannerSingleAsked(alert.appName, permName);
    }
    if (total <= 1 && alert.newlyGranted.isNotEmpty) {
      return l10n.changeAlertBannerSingleAllowed(permName, alert.appName);
    }
    return l10n.changeAlertBannerMultiple(alert.appName, total, permName);
  }

  @override
  Widget build(BuildContext context) {
    if (alerts.isEmpty) return const SizedBox.shrink();

    final l10n = AppLocalizations.of(context)!;
    final m3e = EnpriveM3ETheme.of(context);
    final amber = context.enpriveSemantics.reviewRecommended;
    final textScale = MediaQuery.textScalerOf(context).scale(1.0);
    final lead = alerts.first;
    final summaryText = _summaryFor(l10n, lead);

    return Semantics(
      container: true,
      liveRegion: true,
      child: Material(
        key: const Key('permission_change_banner'),
        color: amber.background,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(EnpriveRadii.card),
          side: BorderSide(color: amber.foreground.withValues(alpha: 0.22)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Icon(
                      LucideIcons.shieldAlert,
                      size: 20,
                      color: amber.foreground,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                l10n.changeAlertBannerTitle(alerts.length),
                                style: m3e.typeScale.titleMedium.copyWith(
                                  color: amber.foreground,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 9,
                                vertical: 2,
                              ),
                              decoration: BoxDecoration(
                                color: amber.foreground.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(
                                  EnpriveRadii.pill,
                                ),
                              ),
                              child: Text(
                                '${alerts.length}',
                                style: m3e.typeScale.labelMedium.copyWith(
                                  color: amber.foreground,
                                  fontWeight: FontWeight.w800,
                                  fontFeatures: const [
                                    FontFeature.tabularFigures(),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          summaryText,
                          style: m3e.typeScale.bodyMedium.copyWith(
                            color: amber.foreground,
                            height: 1.38,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (alerts.length > 1) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: alerts.skip(1).map((extra) {
                    return ActionChip(
                      backgroundColor: amber.foreground.withValues(alpha: 0.10),
                      side: BorderSide(
                        color: amber.foreground.withValues(alpha: 0.25),
                      ),
                      label: Text(
                        extra.appName,
                        style: m3e.typeScale.labelMedium.copyWith(
                          color: amber.foreground,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      onPressed: () => onViewChanges(extra),
                    );
                  }).toList(growable: false),
                ),
              ],
              const SizedBox(height: 14),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stackButtons =
                      constraints.maxWidth < 320 || textScale > 1.35;
                  final viewBtn = FilledButton(
                    key: const Key('change_alert_banner_view_btn'),
                    style: FilledButton.styleFrom(
                      backgroundColor: amber.foreground,
                      foregroundColor: amber.background,
                      minimumSize: const Size(48, 48),
                      tapTargetSize: MaterialTapTargetSize.padded,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(EnpriveRadii.pill),
                      ),
                    ),
                    onPressed: () => onViewChanges(lead),
                    child: Text(
                      l10n.changeAlertBtnViewChanges,
                      textAlign: TextAlign.center,
                    ),
                  );
                  final markSeenBtn = OutlinedButton(
                    key: const Key('change_alert_banner_mark_seen_btn'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: amber.foreground,
                      side: BorderSide(
                        color: amber.foreground.withValues(alpha: 0.45),
                      ),
                      minimumSize: const Size(48, 48),
                      tapTargetSize: MaterialTapTargetSize.padded,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(EnpriveRadii.pill),
                      ),
                    ),
                    onPressed: () => onMarkAsSeen(lead),
                    child: Text(
                      l10n.whatChangedBtnMarkSeen,
                      textAlign: TextAlign.center,
                    ),
                  );

                  if (stackButtons) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        viewBtn,
                        const SizedBox(height: 8),
                        markSeenBtn,
                      ],
                    );
                  }
                  return Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [viewBtn, markSeenBtn],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
