import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:lume/constants/app_assets.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/features/onboarding/presentation/models/tour_feature.dart';

class FeatureWheel extends StatefulWidget {
  const FeatureWheel({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final TourFeature selected;
  final ValueChanged<TourFeature> onSelected;

  @override
  State<FeatureWheel> createState() => _FeatureWheelState();
}

class _FeatureWheelState extends State<FeatureWheel> {
  static const double _dragThreshold = 32;
  double _drag = 0;

  void _onDragUpdate(DragUpdateDetails details) {
    _drag += details.delta.dy;
    if (_drag.abs() < _dragThreshold) return;

    final next = widget.selected.index + (_drag < 0 ? 1 : -1);
    _drag = 0;
    if (next < 0 || next >= TourFeature.values.length) return;
    widget.onSelected(TourFeature.values[next]);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: ColoredBox(
          color: scheme.primaryContainer,
          child: AspectRatio(
            aspectRatio: 1.6,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onVerticalDragUpdate: _onDragUpdate,
              onVerticalDragEnd: (_) => _drag = 0,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return TweenAnimationBuilder<double>(
                    tween: Tween<double>(end: widget.selected.index.toDouble()),
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeOutCubic,
                    builder: (context, position, _) => _WheelContent(
                      size: constraints.biggest,
                      position: position,
                      onSelected: widget.onSelected,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WheelContent extends StatelessWidget {
  const _WheelContent({
    required this.size,
    required this.position,
    required this.onSelected,
  });

  final Size size;
  final double position;
  final ValueChanged<TourFeature> onSelected;

  static const double _step = 0.45;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    final center = Offset(size.width * 0.83, size.height / 2);
    final itemRadius = size.width * 0.47;
    final discRadius = size.width * 0.40;
    final pacifierSize = size.width * 0.13;

    Offset positionOf(int index) {
      final phi = (index - position) * _step;
      return Offset(
        center.dx - itemRadius * math.cos(phi),
        center.dy + itemRadius * math.sin(phi),
      );
    }

    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _WheelPainter(
              center: center,
              radius: discRadius,
              rotation: position * _step,
              connectorStartX: center.dx - itemRadius,
              discColor: scheme.surface.withValues(alpha: 0.45),
              tickColor: scheme.surface.withValues(alpha: 0.8),
              connectorColor: scheme.secondary,
            ),
          ),
        ),
        Positioned(
          left: center.dx - pacifierSize / 2,
          top: center.dy - pacifierSize / 2,
          width: pacifierSize,
          height: pacifierSize,
          child: Image.asset(Assets.pacifier, fit: BoxFit.contain),
        ),
        for (final feature in TourFeature.values)
          Positioned(
            left: positionOf(feature.index).dx,
            top: positionOf(feature.index).dy,
            child: FractionalTranslation(
              translation: const Offset(-0.5, -0.5),
              child: GestureDetector(
                onTap: () => onSelected(feature),
                child: (feature.index - position).abs() < 0.5
                    ? WheelFeaturePill(feature: feature)
                    : WheelFeatureBubble(feature: feature),
              ),
            ),
          ),
      ],
    );
  }
}

class WheelFeaturePill extends StatelessWidget {
  const WheelFeaturePill({super.key, required this.feature});

  final TourFeature feature;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.secondary,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            feature.iconAsset,
            width: 14,
            height: 14,
            color: scheme.onSecondary,
          ),
          const SizedBox(width: 6),
          Text(
            feature.title(l10n),
            style: theme.textTheme.labelSmall?.copyWith(
              color: scheme.onSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class WheelFeatureBubble extends StatelessWidget {
  const WheelFeatureBubble({super.key, required this.feature});

  final TourFeature feature;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Container(
      width: 30,
      height: 30,
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: scheme.surface,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withValues(alpha: 0.15),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Image.asset(feature.iconAsset, color: scheme.primary),
    );
  }
}

class _WheelPainter extends CustomPainter {
  const _WheelPainter({
    required this.center,
    required this.radius,
    required this.rotation,
    required this.connectorStartX,
    required this.discColor,
    required this.tickColor,
    required this.connectorColor,
  });

  final Offset center;
  final double radius;
  final double rotation;
  final double connectorStartX;
  final Color discColor;
  final Color tickColor;
  final Color connectorColor;

  static const int _tickCount = 48;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(center, radius, Paint()..color = discColor);

    final tickPaint = Paint()
      ..color = tickColor
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    for (var k = 0; k < _tickCount; k++) {
      final angle = rotation + k * 2 * math.pi / _tickCount;
      final direction = Offset(math.cos(angle), math.sin(angle));
      canvas.drawLine(
        center + direction * (radius * 0.88),
        center + direction * (radius * 0.95),
        tickPaint,
      );
    }

    canvas.drawLine(
      Offset(connectorStartX, center.dy),
      center,
      Paint()
        ..color = connectorColor
        ..strokeWidth = 2,
    );
  }

  @override
  bool shouldRepaint(_WheelPainter old) =>
      old.rotation != rotation ||
      old.center != center ||
      old.radius != radius ||
      old.discColor != discColor ||
      old.tickColor != tickColor ||
      old.connectorColor != connectorColor;
}
