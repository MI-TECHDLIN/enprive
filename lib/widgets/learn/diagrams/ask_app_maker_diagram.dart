import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/enprive_theme.dart';
import '../../deni_animated_mascot.dart';

/// Labels for the asking an app maker diagram
/// (Lesson 11: Asking an App Maker a Question).
/// All user-facing strings come from this object for localization.
@immutable
class AskAppMakerDiagramLabels {
  const AskAppMakerDiagramLabels({
    required this.step1Title,
    required this.step1Detail,
    required this.step2Title,
    required this.step2Detail,
    required this.step3Title,
    required this.step3Detail,
    required this.leaveOutTitle,
    required this.leaveOutDetail,
    required this.honestyNote,
    required this.semanticDescription,
  });

  final String step1Title;
  final String step1Detail;
  final String step2Title;
  final String step2Detail;
  final String step3Title;
  final String step3Detail;
  final String leaveOutTitle;
  final String leaveOutDetail;
  final String honestyNote;
  final String semanticDescription;
}

/// A 3-step vertical flow diagram showing how to turn an exact policy quote or
/// phone permission into a clear question for an app maker, followed by a
/// dashed reminder of private child details to leave out and a reserved Deni
/// honesty footer.
///
/// Uses a start-aligned vertical icon rail with auto-stretching arrow
/// connectors (mirroring automatically in Arabic RTL), compact circular
/// step badges (`heightFactor: 1`), and zero Stack overlap.
class AskAppMakerDiagram extends StatelessWidget {
  const AskAppMakerDiagram({super.key, required this.labels});

  static const Key mascotKey = Key('ask_app_maker_diagram_mascot');
  static const Key leaveOutTitleKey = Key('ask_app_maker_leave_out_title');
  static const Key leaveOutDetailKey = Key('ask_app_maker_leave_out_detail');
  static const Key honestyNoteKey = Key('ask_app_maker_honesty_note');

  static Key stepNodeKey(int index) => Key('ask_app_maker_step_node_$index');

  static Key stepBadgeKey(int index) => Key('ask_app_maker_step_badge_$index');

  static Key stepTitleKey(int index) => Key('ask_app_maker_step_title_$index');

  static Key stepDetailKey(int index) =>
      Key('ask_app_maker_step_detail_$index');

  final AskAppMakerDiagramLabels labels;

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    final categoryColors = context.categoryColors;
    final reviewAmber = EnpriveStaticColors.reviewAmber(
      Theme.of(context).brightness,
    );

    final steps = <_AskStepData>[
      _AskStepData(
        index: 0,
        title: labels.step1Title,
        detail: labels.step1Detail,
        icon: LucideIcons.quote,
        containerColor: categoryColors.dataCollection.container,
        onContainerColor: categoryColors.dataCollection.onContainer,
        accentColor: categoryColors.dataCollection.color,
      ),
      _AskStepData(
        index: 1,
        title: labels.step2Title,
        detail: labels.step2Detail,
        icon: LucideIcons.mailQuestion,
        containerColor: categoryColors.parentalConsent.container,
        onContainerColor: categoryColors.parentalConsent.onContainer,
        accentColor: categoryColors.parentalConsent.color,
      ),
      _AskStepData(
        index: 2,
        title: labels.step3Title,
        detail: labels.step3Detail,
        icon: LucideIcons.mail,
        containerColor: scheme.secondaryContainer,
        onContainerColor: scheme.onSecondaryContainer,
        accentColor: scheme.secondary,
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
            final stackFooter =
                constraints.maxWidth < 340 && textScale > 1.5;

            final leaveOutInner = Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: reviewAmber.container,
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
                        width: 32,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: scheme.surface.withValues(alpha: 0.82),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          LucideIcons.shieldOff,
                          size: 16,
                          color: reviewAmber.color,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          labels.leaveOutTitle,
                          key: leaveOutTitleKey,
                          style: m3e.typography.emphasized.titleSmall.copyWith(
                            color: reviewAmber.onContainer,
                            height: 1.28,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    labels.leaveOutDetail,
                    key: leaveOutDetailKey,
                    style: m3e.typeScale.bodySmall.copyWith(
                      fontWeight: FontWeight.w500,
                      color: reviewAmber.onContainer,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            );

            final leaveOutCard = CustomPaint(
              foregroundPainter: _DashedRRectPainter(
                color: reviewAmber.color,
                radius: EnpriveRadii.md,
              ),
              child: leaveOutInner,
            );

            const mascot = DeniAnimatedMascot(
              key: mascotKey,
              size: 48,
              pose: DeniPose.carryReceipt,
              holdStill: true,
              showAmbientGlow: false,
            );

            final footer = Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
                          labels.honestyNote,
                          key: honestyNoteKey,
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
                            labels.honestyNote,
                            key: honestyNoteKey,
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
                  for (var i = 0; i < steps.length; i++)
                    _AskStepRow(
                      step: steps[i],
                      isLast: i == steps.length - 1,
                    ),
                  const SizedBox(height: 12),
                  leaveOutCard,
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

class _AskStepData {
  const _AskStepData({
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

class _AskStepRow extends StatelessWidget {
  const _AskStepRow({required this.step, required this.isLast});

  final _AskStepData step;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;

    final nodeCircle = Container(
      key: AskAppMakerDiagram.stepNodeKey(step.index),
      width: 44,
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: step.containerColor,
        shape: BoxShape.circle,
        border: Border.all(color: step.accentColor, width: 2),
      ),
      child: Icon(step.icon, size: 20, color: step.onContainerColor),
    );

    final cardContent = Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: scheme.surfaceContainer,
        borderRadius: BorderRadius.circular(EnpriveRadii.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            constraints: const BoxConstraints(minWidth: 24, minHeight: 24),
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: step.containerColor,
              borderRadius: BorderRadius.circular(EnpriveRadii.pill),
            ),
            child: Center(
              widthFactor: 1,
              heightFactor: 1,
              child: Text(
                '${step.index + 1}',
                key: AskAppMakerDiagram.stepBadgeKey(step.index),
                style: m3e.typography.emphasized.labelSmall.copyWith(
                  color: step.onContainerColor,
                  height: 1.15,
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  step.title,
                  key: AskAppMakerDiagram.stepTitleKey(step.index),
                  style: m3e.typography.emphasized.titleSmall.copyWith(
                    color: scheme.onSurface,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  step.detail,
                  key: AskAppMakerDiagram.stepDetailKey(step.index),
                  style: m3e.typeScale.bodySmall.copyWith(
                    fontWeight: FontWeight.w500,
                    color: scheme.onSurfaceVariant,
                    height: 1.38,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 44,
            child: Column(
              children: [
                nodeCircle,
                if (!isLast)
                  Expanded(
                    child: CustomPaint(
                      painter: _VerticalArrowConnectorPainter(
                        color: step.accentColor,
                      ),
                      child: const SizedBox(width: 44, height: 14),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 10),
              child: cardContent,
            ),
          ),
        ],
      ),
    );
  }
}

class _VerticalArrowConnectorPainter extends CustomPainter {
  const _VerticalArrowConnectorPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.height <= 4) return;
    final centerX = size.width / 2;
    const topGap = 3.0;
    const bottomGap = 3.0;
    final startY = topGap;
    final endY = math.max(startY + 2, size.height - bottomGap);

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawLine(Offset(centerX, startY), Offset(centerX, endY - 3), paint);

    const headSize = 4.5;
    final head = Path()
      ..moveTo(centerX - headSize, endY - headSize - 1)
      ..lineTo(centerX, endY)
      ..lineTo(centerX + headSize, endY - headSize - 1);
    canvas.drawPath(head, paint);
  }

  @override
  bool shouldRepaint(covariant _VerticalArrowConnectorPainter oldDelegate) =>
      oldDelegate.color != color;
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
      ..strokeWidth = 1.6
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
