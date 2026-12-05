import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/theme/app_colors.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';
import 'package:lume/features/home/cubit/device_session_cubit.dart';
import 'package:lume/features/home/cubit/device_session_state.dart';

class AdviceScreen extends StatelessWidget {
  const AdviceScreen({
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
    final bannerColor = isDark
        ? AppColors.primary.withValues(alpha: 0.35)
        : AppColors.primaryLight.withValues(alpha: 0.85);

    final (bannerTitle, bannerSubtitle) = switch (session.phase) {
      SessionPhase.disconnected => (
        l10n.noSampleResultsYet,
        l10n.noTestWasRunDescription,
      ),
      SessionPhase.collecting => (
        l10n.analyzingSampleTitle,
        l10n.analyzingSampleDescription(session.remainingSeconds),
      ),
      SessionPhase.ready => (
        l10n.sampleResultsReadyTitle,
        l10n.sampleResultsReadyDescription,
      ),
    };

    return LumiPageLayout(
      currentIndex: 4,
      onNavigationTap: onNavigationTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumiShared.pageHeader(
            context: context,
            title: l10n.navAdvice,
            subtitle: l10n.adviceHeaderSubtitle,
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: bannerColor,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.chat_bubble_outline_rounded,
                  size: 20,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.75),
                ),
                const SizedBox(height: 12),
                Text(
                  bannerTitle,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  bannerSubtitle,
                  style: theme.textTheme.bodySmall?.copyWith(
                    height: 1.4,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.8),
                  ),
                ),
                if (session.isCollecting) ...[
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: session.collectionProgress,
                      minHeight: 4,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          LumiShared.sectionCard(
            context: context,
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.whenResultAvailable,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 14),
                _ResultGuideItem(
                  dotColor: AppColors.secondary,
                  title: l10n.statusDetected,
                  description: l10n.detectedDescription,
                ),
                const SizedBox(height: 14),
                _ResultGuideItem(
                  dotColor: AppColors.success,
                  title: l10n.statusNotDetected,
                  description: l10n.notDetectedDescription,
                ),
                const SizedBox(height: 14),
                _ResultGuideItem(
                  dotColor: AppColors.warning,
                  title: l10n.statusInconclusive,
                  description: l10n.inconclusiveDescription,
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          LumiShared.footnoteWithDot(context, l10n.unwellPediatricianNote),
          const SizedBox(height: 16),
          LumiShared.primaryButton(
            context: context,
            label: l10n.viewSampleResults,
            onPressed: () => onNavigationTap(3),
          ),
        ],
      ),
    );
  }
}

class _ResultGuideItem extends StatelessWidget {
  const _ResultGuideItem({
    required this.dotColor,
    required this.title,
    required this.description,
  });

  final Color dotColor;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 6),
          child: Container(
            width: 7,
            height: 7,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
        ),
        const SizedBox(width: 10),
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
                description,
                style: theme.textTheme.bodySmall?.copyWith(
                  height: 1.45,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.72),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
