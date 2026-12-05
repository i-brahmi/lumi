import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/theme/app_colors.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';
import 'package:lume/features/home/cubit/device_session_cubit.dart';

class DetectionScreen extends StatelessWidget {
  const DetectionScreen({
    super.key,
    required this.onNavigationTap,
    required this.onConnectDevice,
  });

  final ValueChanged<int> onNavigationTap;
  final VoidCallback onConnectDevice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final session = context.watch<DeviceSessionCubit>().state;
    final isDark = theme.brightness == Brightness.dark;
    final mutedCardColor = isDark
        ? AppColors.surfaceDarkMuted
        : AppColors.surfaceMuted;

    return LumiPageLayout(
      currentIndex: 1,
      onNavigationTap: onNavigationTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumiShared.pageHeader(
            context: context,
            title: l10n.bodySignals,
            subtitle: l10n.bodySignalsHeaderSubtitle,
          ),
          if (session.isCollecting) ...[
            const SizedBox(height: 16),
            LumiShared.collectingBanner(
              context: context,
              title: l10n.collectingResultsTitle,
              subtitle: l10n.collectingResultsCountdown(
                session.remainingSeconds,
              ),
              progress: session.collectionProgress,
            ),
          ],
          const SizedBox(height: 18),
          LumiShared.sectionCard(
            context: context,
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.heartRate,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.favorite_border_rounded,
                      size: 20,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '${session.heartRateBpm}',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: AppColors.secondary,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.bpmUnit,
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: AppColors.secondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _HeartRateAreaChart(
                  values: session.heartRateSeries,
                  timeLabels: session.heartRateTimes,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _SignalMetricCard(
            icon: Icons.thermostat_outlined,
            title: l10n.temperature,
            subtitle: session.hasResults
                ? l10n.latestSessionReading
                : l10n.latestExampleReading,
            value: '${session.temperatureC.toStringAsFixed(1)} °C',
            backgroundColor: mutedCardColor,
          ),
          const SizedBox(height: 12),
          _SignalMetricCard(
            icon: Icons.air_rounded,
            title: l10n.breathingRhythm,
            subtitle: session.hasResults
                ? l10n.averageInLatestSession
                : l10n.averageInThisExample,
            value: '${session.breathingRpm} ${l10n.breathsPerMinUnit}',
            backgroundColor: mutedCardColor,
          ),
          const SizedBox(height: 14),
          Text(
            session.hasResults
                ? l10n.simulatedDeviceNote
                : l10n.illustrativeReadingsNote,
            style: theme.textTheme.bodySmall?.copyWith(
              fontSize: 11.5,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
            ),
          ),
        ],
      ),
    );
  }
}

class _SignalMetricCard extends StatelessWidget {
  const _SignalMetricCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.backgroundColor,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String value;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 22,
            color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    fontSize: 12,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            value,
            style: theme.textTheme.titleSmall?.copyWith(
              color: AppColors.secondary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _HeartRateAreaChart extends StatelessWidget {
  const _HeartRateAreaChart({required this.values, required this.timeLabels});

  final List<double> values;
  final List<String> timeLabels;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final lineColor = isDark ? AppColors.primaryLight : AppColors.nightBlue;
    final fillColor = isDark ? AppColors.primaryLight : AppColors.primaryLight;

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: [
          SizedBox(
            height: 112,
            width: double.infinity,
            child: CustomPaint(
              painter: _HeartRateAreaPainter(
                values: values,
                lineColor: lineColor,
                fillColor: fillColor,
                baselineColor: theme.dividerColor.withValues(alpha: 0.45),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final label in timeLabels)
                Text(
                  label,
                  style: theme.textTheme.labelSmall?.copyWith(
                    fontSize: 10.5,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeartRateAreaPainter extends CustomPainter {
  _HeartRateAreaPainter({
    required this.values,
    required this.lineColor,
    required this.fillColor,
    required this.baselineColor,
  });

  final List<double> values;
  final Color lineColor;
  final Color fillColor;
  final Color baselineColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    final minVal = values.reduce(math.min) - 8;
    final maxVal = values.reduce(math.max) + 6;
    final range = math.max(1.0, maxVal - minVal);
    final bottomY = size.height - 2;
    final topPad = 8.0;
    final usableHeight = bottomY - topPad;

    final linePath = Path();
    final fillPath = Path();

    for (var i = 0; i < values.length; i++) {
      final x = (i / (values.length - 1)) * size.width;
      final normalized = (values[i] - minVal) / range;
      final y = bottomY - normalized * usableHeight;

      if (i == 0) {
        linePath.moveTo(x, y);
        fillPath.moveTo(x, bottomY);
        fillPath.lineTo(x, y);
      } else {
        linePath.lineTo(x, y);
        fillPath.lineTo(x, y);
      }
    }

    fillPath.lineTo(size.width, bottomY);
    fillPath.close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          fillColor.withValues(alpha: 0.55),
          fillColor.withValues(alpha: 0.12),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, bottomY));

    canvas.drawPath(fillPath, fillPaint);

    final baselinePaint = Paint()
      ..color = baselineColor
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(0, bottomY),
      Offset(size.width, bottomY),
      baselinePaint,
    );

    final linePaint = Paint()
      ..color = lineColor
      ..strokeWidth = 1.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(linePath, linePaint);
  }

  @override
  bool shouldRepaint(covariant _HeartRateAreaPainter oldDelegate) {
    return oldDelegate.values != values ||
        oldDelegate.lineColor != lineColor ||
        oldDelegate.fillColor != fillColor;
  }
}
