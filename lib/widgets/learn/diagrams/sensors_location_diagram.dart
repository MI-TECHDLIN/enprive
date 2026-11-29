import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../core/theme/enprive_theme.dart';
import '../../deni_animated_mascot.dart';

/// Labels for the location, camera, and microphone diagram
/// (Lesson 10: Location, Camera, and Microphone).
/// All user-facing strings come from this object for localization.
@immutable
class SensorsLocationDiagramLabels {
  const SensorsLocationDiagramLabels({
    required this.locationTitle,
    required this.locationSafer,
    required this.locationWatchFor,
    required this.micTitle,
    required this.micSafer,
    required this.micWatchFor,
    required this.cameraTitle,
    required this.cameraSafer,
    required this.cameraWatchFor,
    required this.honestyNote,
    required this.semanticDescription,
  });

  final String locationTitle;
  final String locationSafer;
  final String locationWatchFor;
  final String micTitle;
  final String micSafer;
  final String micWatchFor;
  final String cameraTitle;
  final String cameraSafer;
  final String cameraWatchFor;
  final String honestyNote;
  final String semanticDescription;
}

/// A three-sensor visual guide comparing tighter Android choices and signals
/// to watch for across Location, Microphone, and Camera, plus a dashed
/// capability-is-not-proof note paired with Deni.
///
/// Built in pure flex flow (no Stack overlap) using Direction A tonal surfaces
/// and distinct icons + solid/dashed outlines so meaning never relies on color
/// alone. Switches cleanly between a 3-column layout on wide screens and a
/// full-width stack on phones and 200% text scale.
class SensorsLocationDiagram extends StatelessWidget {
  const SensorsLocationDiagram({super.key, required this.labels});

  static const Key mascotKey = Key('sensors_location_diagram_mascot');
  static const Key honestyNoteKey = Key('sensors_location_honesty_note');

  static Key sensorTitleKey(int index) =>
      Key('sensors_location_sensor_title_$index');

  static Key sensorSaferKey(int index) =>
      Key('sensors_location_sensor_safer_$index');

  static Key sensorWatchKey(int index) =>
      Key('sensors_location_sensor_watch_$index');

  final SensorsLocationDiagramLabels labels;

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;
    final categoryColors = context.categoryColors;

    final sensors = <_SensorCardData>[
      _SensorCardData(
        index: 0,
        title: labels.locationTitle,
        saferChoice: labels.locationSafer,
        watchFor: labels.locationWatchFor,
        icon: LucideIcons.mapPin,
        containerColor: categoryColors.tracking.container,
        onContainerColor: categoryColors.tracking.onContainer,
        accentColor: categoryColors.tracking.color,
      ),
      _SensorCardData(
        index: 1,
        title: labels.micTitle,
        saferChoice: labels.micSafer,
        watchFor: labels.micWatchFor,
        icon: LucideIcons.mic,
        containerColor: categoryColors.retention.container,
        onContainerColor: categoryColors.retention.onContainer,
        accentColor: categoryColors.retention.color,
      ),
      _SensorCardData(
        index: 2,
        title: labels.cameraTitle,
        saferChoice: labels.cameraSafer,
        watchFor: labels.cameraWatchFor,
        icon: LucideIcons.camera,
        containerColor: categoryColors.dataCollection.container,
        onContainerColor: categoryColors.dataCollection.onContainer,
        accentColor: categoryColors.dataCollection.color,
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
            final useThreeColumns =
                constraints.maxWidth >= 580 && textScale <= 1.25;
            final stackFooter =
                constraints.maxWidth < 340 && textScale > 1.5;

            const mascot = DeniAnimatedMascot(
              key: mascotKey,
              size: 48,
              pose: DeniPose.pointing,
              holdStill: true,
              showAmbientGlow: false,
            );

            final noteInner = Container(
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

            final footer = CustomPaint(
              foregroundPainter: _DashedRRectPainter(
                color: scheme.outline,
                radius: EnpriveRadii.md,
              ),
              child: noteInner,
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
                  if (useThreeColumns)
                    IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (var i = 0; i < sensors.length; i++) ...[
                            if (i > 0) const SizedBox(width: 10),
                            Expanded(child: _SensorCard(sensor: sensors[i])),
                          ],
                        ],
                      ),
                    )
                  else
                    for (var i = 0; i < sensors.length; i++) ...[
                      if (i > 0) const SizedBox(height: 10),
                      _SensorCard(sensor: sensors[i]),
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

class _SensorCardData {
  const _SensorCardData({
    required this.index,
    required this.title,
    required this.saferChoice,
    required this.watchFor,
    required this.icon,
    required this.containerColor,
    required this.onContainerColor,
    required this.accentColor,
  });

  final int index;
  final String title;
  final String saferChoice;
  final String watchFor;
  final IconData icon;
  final Color containerColor;
  final Color onContainerColor;
  final Color accentColor;
}

class _SensorCard extends StatelessWidget {
  const _SensorCard({required this.sensor});

  final _SensorCardData sensor;

  @override
  Widget build(BuildContext context) {
    final m3e = EnpriveM3ETheme.of(context);
    final scheme = m3e.colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: sensor.containerColor,
        borderRadius: BorderRadius.circular(EnpriveRadii.md),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: scheme.surface.withValues(alpha: 0.84),
                  shape: BoxShape.circle,
                  border: Border.all(color: sensor.accentColor, width: 1.8),
                ),
                child: Icon(sensor.icon, size: 18, color: sensor.accentColor),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  sensor.title,
                  key: SensorsLocationDiagram.sensorTitleKey(sensor.index),
                  style: m3e.typography.emphasized.titleSmall.copyWith(
                    color: sensor.onContainerColor,
                    height: 1.28,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: scheme.surface.withValues(alpha: 0.86),
              borderRadius: BorderRadius.circular(EnpriveRadii.sm),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    LucideIcons.checkCircle2,
                    size: 14,
                    color: scheme.secondary,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    sensor.saferChoice,
                    key: SensorsLocationDiagram.sensorSaferKey(sensor.index),
                    style: m3e.typeScale.bodySmall.copyWith(
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                      height: 1.36,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              color: scheme.surface.withValues(alpha: 0.72),
              borderRadius: BorderRadius.circular(EnpriveRadii.sm),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Icon(
                    LucideIcons.eye,
                    size: 14,
                    color: sensor.accentColor,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    sensor.watchFor,
                    key: SensorsLocationDiagram.sensorWatchKey(sensor.index),
                    style: m3e.typeScale.bodySmall.copyWith(
                      fontWeight: FontWeight.w500,
                      color: scheme.onSurface,
                      height: 1.36,
                    ),
                  ),
                ),
              ],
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
