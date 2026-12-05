import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/theme/app_colors.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';
import 'package:lume/features/home/cubit/device_session_cubit.dart';

class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({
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
    final phCardColor = isDark
        ? AppColors.primary.withValues(alpha: 0.35)
        : AppColors.primaryLight.withValues(alpha: 0.85);

    return LumiPageLayout(
      currentIndex: 2,
      onNavigationTap: onNavigationTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumiShared.pageHeader(
            context: context,
            title: l10n.feeding,
            subtitle: l10n.feedingHeaderSubtitle,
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
            padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        l10n.suckingPattern,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Icon(
                      Icons.monitor_heart_outlined,
                      size: 20,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  session.hasResults
                      ? l10n.latestSessionWaveform
                      : l10n.exampleActivityWaveform,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                  ),
                ),
                const SizedBox(height: 18),
                _SuckingWaveformChart(phaseSeed: session.sessionCount),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: phCardColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.salivaryPh,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  session.salivaryPh.toStringAsFixed(1),
                  style: theme.textTheme.headlineLarge?.copyWith(
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  session.hasResults
                      ? l10n.latestSessionPhReading
                      : l10n.exampleSessionReading,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
                  ),
                ),
              ],
            ),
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

class _SuckingWaveformChart extends StatelessWidget {
  const _SuckingWaveformChart({required this.phaseSeed});

  final int phaseSeed;

  static const _labels = ['0 s', '10 s', '20 s', '30 s'];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: [
          SizedBox(
            height: 108,
            width: double.infinity,
            child: CustomPaint(
              painter: _SuckingWaveformPainter(
                waveColor: AppColors.secondary,
                axisColor: theme.dividerColor.withValues(alpha: 0.35),
                phaseOffset: phaseSeed * 0.6,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final label in _labels)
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

class _SuckingWaveformPainter extends CustomPainter {
  _SuckingWaveformPainter({
    required this.waveColor,
    required this.axisColor,
    required this.phaseOffset,
  });

  final Color waveColor;
  final Color axisColor;
  final double phaseOffset;

  @override
  void paint(Canvas canvas, Size size) {
    final midY = size.height / 2;

    final axisPaint = Paint()
      ..color = axisColor
      ..strokeWidth = 1;
    canvas.drawLine(Offset(0, midY), Offset(size.width, midY), axisPaint);

    final path = Path();
    const samples = 140;

    for (var i = 0; i <= samples; i++) {
      final t = i / samples;
      final x = t * size.width;

      // Create 3 rhythmic sucking bursts separated by calm pauses, matching the mockup.
      final burstEnvelope =
          (math.sin(t * math.pi * 5.2 - 0.5).clamp(0.0, 1.0)) * 0.78 + 0.14;
      final edgeFade = math.sin(t * math.pi).clamp(0.15, 1.0);
      final oscillation = math.sin(t * math.pi * 34 + phaseOffset);
      final harmonic = math.cos(t * math.pi * 19 + phaseOffset * 0.5) * 0.3;
      final amplitude =
          (size.height * 0.34) *
          burstEnvelope *
          edgeFade *
          (oscillation + harmonic) /
          1.3;
      final y = midY - amplitude;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    final wavePaint = Paint()
      ..color = waveColor
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, wavePaint);
  }

  @override
  bool shouldRepaint(covariant _SuckingWaveformPainter oldDelegate) {
    return oldDelegate.phaseOffset != phaseOffset ||
        oldDelegate.waveColor != waveColor;
  }
}
