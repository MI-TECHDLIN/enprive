import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/enprive_theme.dart';
import '../../deni_animated_mascot.dart';

/// Labels for the children's accounts and privacy protections diagram
/// (Lesson 9: Children's Accounts and Privacy Protections).
/// All user-facing strings come from this object for localization.
@immutable
class ChildrensPrivacyDiagramLabels {
  const ChildrensPrivacyDiagramLabels({
    required this.pillar1Title,
    required this.pillar1Detail,
    required this.pillar2Title,
    required this.pillar2Detail,
    required this.pillar3Title,
    required this.pillar3Detail,
    required this.pillar4Title,
    required this.pillar4Detail,
    required this.disclaimerNote,
    required this.semanticDescription,
  });

  final String pillar1Title;
  final String pillar1Detail;
  final String pillar2Title;
  final String pillar2Detail;
  final String pillar3Title;
  final String pillar3Detail;
  final String pillar4Title;
  final String pillar4Detail;
  final String disclaimerNote;
  final String semanticDescription;
}

/// A 4-pillar tonal grid showing core privacy questions families and teachers
/// check for children's apps worldwide, followed by a dashed informational
/// disclaimer paired with Deni.
///
/// Built in pure flex flow (no Stack overlap) using Direction A tonal surfaces,
/// compact circular step badges (`heightFactor: 1`), distinct icons + tints so
/// meaning never relies on color alone, and clean reflow from 320dp widths up
/// to wide screens, dark mode, RTL, and 200% text scale.
class ChildrensPrivacyDiagram extends StatelessWidget {
  const ChildrensPrivacyDiagram({super.key, required this.labels});

  static const Key mascotKey = Key('childrens_privacy_diagram_mascot');
  static const Key disclaimerNoteKey = Key('childrens_privacy_disclaimer_note');

  static Key pillarBadgeKey(int index) =>
      Key('childrens_privacy_pillar_badge_$index');

  static Key pillarTitleKey(int index) =>
      Key('childrens_privacy_pillar_title_$index');

  static Key pillarDetailKey(int index) =>
      Key('childrens_privacy_pillar_detail_$index');

  final ChildrensPrivacyDiagramLabels labels;

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    final categoryColors = context.categoryColors;

    final pillars = <_PillarData>[
      _PillarData(
        index: 0,
        title: labels.pillar1Title,
        detail: labels.pillar1Detail,
        icon: LucideIcons.users,
        containerColor: categoryColors.parentalConsent.container,
        onContainerColor: categoryColors.parentalConsent.onContainer,
        accentColor: categoryColors.parentalConsent.color,
      ),
      _PillarData(
        index: 1,
        title: labels.pillar2Title,
        detail: labels.pillar2Detail,
        icon: LucideIcons.lock,
        containerColor: categoryColors.dataCollection.container,
        onContainerColor: categoryColors.dataCollection.onContainer,
        accentColor: categoryColors.dataCollection.color,
      ),
      _PillarData(
        index: 2,
        title: labels.pillar3Title,
        detail: labels.pillar3Detail,
        icon: LucideIcons.shieldCheck,
        containerColor: categoryColors.retention.container,
        onContainerColor: categoryColors.retention.onContainer,
        accentColor: categoryColors.retention.color,
      ),
      _PillarData(
        index: 3,
        title: labels.pillar4Title,
        detail: labels.pillar4Detail,
        icon: LucideIcons.trash2,
        containerColor: categoryColors.sharing.container,
        onContainerColor: categoryColors.sharing.onContainer,
        accentColor: categoryColors.sharing.color,
      ),
    ];

    return Semantics(
      container: true,
      excludeSemantics: true,
      label: labels.semanticDescription,
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final textScale = MediaQuery.textScalerOf(context).scale(1.0);
            final useTwoByTwo =
                constraints.maxWidth >= 460 && textScale <= 1.25;
            final stackFooter =
                constraints.maxWidth < 340 && textScale > 1.5;

            const mascot = DeniAnimatedMascot(
              key: mascotKey,
              size: 48,
              pose: DeniPose.raiseHand,
              holdStill: true,
              showAmbientGlow: false,
            );

            final disclaimerInner = Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: scheme.surfaceContainer,
                borderRadius: BorderRadius.circular(EnpriveRadii.md),
              ),
              child: stackFooter
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        mascot,
                        const SizedBox(height: 8),
                        Text(
                          labels.disclaimerNote,
                          key: disclaimerNoteKey,
                          style: m3e.typeScale.bodySmall.copyWith(
                            fontWeight: FontWeight.w600,
                            color: scheme.onSurface,
                            height: 1.4,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        mascot,
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            labels.disclaimerNote,
                            key: disclaimerNoteKey,
                            style: m3e.typeScale.bodySmall.copyWith(
                              fontWeight: FontWeight.w600,
                              color: scheme.onSurface,
                              height: 1.4,
                            ),
                          ),
                        ),
                      ],
                    ),
            );

            final footer = CustomPaint(
              foregroundPainter: _DashedRRectPainter(
                color: scheme.outline,
                radius: EnpriveRadii.md,
              ),
              child: disclaimerInner,
            );

            final diagramBody = Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: scheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(EnpriveRadii.card),
                border: Theme.of(context).brightness == Brightness.dark
                    ? null
                    : Border.all(color: scheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (useTwoByTwo) ...[
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: _PillarCard(pillar: pillars[0])),
                          const SizedBox(width: 10),
                          Expanded(child: _PillarCard(pillar: pillars[1])),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: _PillarCard(pillar: pillars[2])),
                          const SizedBox(width: 10),
                          Expanded(child: _PillarCard(pillar: pillars[3])),
                        ],
                      ),
                    ),
                  ] else
                    for (var i = 0; i < pillars.length; i++) ...[
                      if (i > 0) const SizedBox(height: 10),
                      _PillarCard(pillar: pillars[i]),
                    ],
                  const SizedBox(height: 12),
                  footer,
                ],
              ),
            );

            return constraints.maxHeight.isFinite
                ? SingleChildScrollView(primary: false, child: diagramBody)
                : diagramBody;
          },
        ),
      ),
    );
  }
}

class _PillarData {
  const _PillarData({
    required this.index,
    required this.title,
    required this.detail,
    required this.icon,
    required this.containerColor,
    required this.onContainerColor,
    required this.accentColor,
  });

  final int index;
  final String title;
  final String detail;
  final IconData icon;
  final Color containerColor;
  final Color onContainerColor;
  final Color accentColor;
}

class _PillarCard extends StatelessWidget {
  const _PillarCard({required this.pillar});

  final _PillarData pillar;

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: pillar.containerColor,
        borderRadius: BorderRadius.circular(EnpriveRadii.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 34,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.82),
                  shape: BoxShape.circle,
                  border: Border.all(color: pillar.accentColor, width: 1.6),
                ),
                child: Icon(pillar.icon, size: 17, color: pillar.accentColor),
              ),
              const SizedBox(width: 8),
              Container(
                constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.82),
                  borderRadius: BorderRadius.circular(EnpriveRadii.pill),
                ),
                child: Center(
                  widthFactor: 1,
                  heightFactor: 1,
                  child: Text(
                    '${pillar.index + 1}',
                    key: ChildrensPrivacyDiagram.pillarBadgeKey(pillar.index),
                    style: m3e.typography.emphasized.labelSmall.copyWith(
                      color: pillar.onContainerColor,
                      height: 1.15,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  pillar.title,
                  key: ChildrensPrivacyDiagram.pillarTitleKey(pillar.index),
                  style: m3e.typography.emphasized.titleSmall.copyWith(
                    color: pillar.onContainerColor,
                    height: 1.28,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: scheme.surface.withValues(alpha: 0.82),
              borderRadius: BorderRadius.circular(EnpriveRadii.sm),
            ),
            child: Text(
              pillar.detail,
              key: ChildrensPrivacyDiagram.pillarDetailKey(pillar.index),
              style: m3e.typeScale.bodySmall.copyWith(
                fontWeight: FontWeight.w500,
                color: scheme.onSurface,
                height: 1.38,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DashedRRectPainter extends CustomPainter {
  const _DashedRRectPainter({required this.color, required this.radius});

  final Color color;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rrect = RRect.fromRectAndRadius(
      (Offset.zero & size).deflate(1.0),
      Radius.circular(radius),
    );
    final path = Path()..addRRect(rrect);
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final dashPath = Path();
    for (final metric in path.computeMetrics()) {
      double dist = 0;
      while (dist < metric.length) {
        final next = math.min(dist + 6.0, metric.length);
        dashPath.addPath(metric.extractPath(dist, next), Offset.zero);
        dist = next + 4.5;
      }
    }
    canvas.drawPath(dashPath, paint);
  }

  @override
  bool shouldRepaint(covariant _DashedRRectPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.radius != radius;
}
