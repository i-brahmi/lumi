import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';
import 'package:lume/features/home/cubit/device_session_cubit.dart';
import 'package:lume/features/home/presentation/widgets/download_session_pdf_button.dart';

class HomeSessionScreen extends StatelessWidget {
  const HomeSessionScreen({
    super.key,
    required this.onNavigationTap,
    required this.onOpenMeasurement,
    this.sessionImageAsset,
    this.sessionTime,
    this.sessionDuration,
  });

  final ValueChanged<int> onNavigationTap;
  final ValueChanged<int> onOpenMeasurement;
  final String? sessionImageAsset;
  final String? sessionTime;
  final String? sessionDuration;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return LumiPageLayout(
      currentIndex: 0,
      onNavigationTap: onNavigationTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumiShared.pageHeader(
            context: context,
            title: l10n.home,
            subtitle: l10n.homeSessionSubtitle,
          ),

          const SizedBox(height: 20),

          _LatestSessionCard(
            imageAsset: sessionImageAsset,
            time: sessionTime ?? l10n.defaultSessionTime,
            duration: sessionDuration ?? l10n.defaultSessionDuration,
            onExplore: () => onOpenMeasurement(0),
          ),

          const SizedBox(height: 12),

          DownloadSessionPdfButton(
            session: context.watch<DeviceSessionCubit>().state,
          ),

          const SizedBox(height: 20),

          Text(
            l10n.measurements,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 10),

          _MeasurementTile(
            icon: Icons.monitor_heart_outlined,
            title: l10n.bodySignals,
            subtitle: l10n.bodySignalsDescription,
            onTap: () => onOpenMeasurement(0),
          ),

          _MeasurementTile(
            icon: Icons.restaurant_outlined,
            title: l10n.feeding,
            subtitle: l10n.feedingDescription,
            onTap: () => onOpenMeasurement(1),
          ),

          _MeasurementTile(
            icon: Icons.assignment_outlined,
            title: l10n.sampleResults,
            subtitle: l10n.sampleResultsDescription,
            onTap: () => onOpenMeasurement(2),
          ),
        ],
      ),
    );
  }
}

class _LatestSessionCard extends StatelessWidget {
  const _LatestSessionCard({
    required this.time,
    required this.duration,
    required this.onExplore,
    this.imageAsset,
  });

  final String time;
  final String duration;
  final VoidCallback onExplore;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.30),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.latestSession,
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(time, style: theme.textTheme.bodySmall),
                Text(duration, style: theme.textTheme.bodySmall),
                const SizedBox(height: 12),
                InkWell(
                  onTap: onExplore,
                  child: Text(
                    l10n.exploreSession,
                    style: theme.textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          if (imageAsset != null)
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                imageAsset!,
                width: 76,
                height: 76,
                fit: BoxFit.contain,
              ),
            )
          else
            LumiShared.iconContainer(
              context: context,
              icon: Icons.child_care_rounded,
              size: 64,
            ),
        ],
      ),
    );
  }
}

class _MeasurementTile extends StatelessWidget {
  const _MeasurementTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
            child: Row(
              children: [
                LumiShared.iconContainer(
                  context: context,
                  icon: icon,
                  size: 36,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 19,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
