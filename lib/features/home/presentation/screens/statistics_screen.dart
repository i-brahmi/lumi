import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/theme/app_colors.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';
import 'package:lume/features/home/cubit/device_session_cubit.dart';
import 'package:lume/features/home/cubit/device_session_state.dart';
import 'package:lume/features/home/presentation/widgets/download_session_pdf_button.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({
    super.key,
    required this.onNavigationTap,
    required this.onConnectDevice,
  });

  final ValueChanged<int> onNavigationTap;
  final VoidCallback onConnectDevice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final session = context.watch<DeviceSessionCubit>().state;

    return LumiPageLayout(
      currentIndex: 3,
      onNavigationTap: onNavigationTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumiShared.pageHeader(
            context: context,
            title: l10n.sampleResults,
            subtitle: l10n.sampleResultsHeaderSubtitle,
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
          _SampleCategoryCard(
            title: l10n.respiratoryViruses,
            items: [
              (label: l10n.rsvLabel, status: session.rsv),
              (label: l10n.influenzaLabel, status: session.influenza),
              (label: l10n.covid19Label, status: session.covid19),
            ],
          ),
          const SizedBox(height: 12),
          _SampleCategoryCard(
            title: l10n.bacteria,
            items: [(label: l10n.strepLabel, status: session.strep)],
          ),
          const SizedBox(height: 12),
          _SampleCategoryCard(
            title: l10n.complexProteins,
            items: [
              (label: l10n.crpLabel, status: session.crp),
              (label: l10n.cytokinesLabel, status: session.cytokines),
            ],
          ),
          const SizedBox(height: 14),
          LumiShared.footnoteWithDot(
            context,
            session.hasResults
                ? l10n.simulatedResultsFootnote
                : l10n.noTestResultsShownNote,
          ),
          if (session.hasResults) ...[
            const SizedBox(height: 16),
            DownloadSessionPdfButton(session: session),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () =>
                  context.read<DeviceSessionCubit>().runNewSample(),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: Text(l10n.runNewSample),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                shape: const StadiumBorder(),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SampleCategoryCard extends StatelessWidget {
  const _SampleCategoryCard({required this.title, required this.items});

  final String title;
  final List<({String label, SampleMarkerStatus status})> items;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return LumiShared.sectionCard(
      context: context,
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 12),
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(
                    items[i].label,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontSize: 13.5,
                      color: theme.colorScheme.onSurface.withValues(
                        alpha: 0.85,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                _StatusText(status: items[i].status, l10n: l10n),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _StatusText extends StatelessWidget {
  const _StatusText({required this.status, required this.l10n});

  final SampleMarkerStatus status;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return switch (status) {
      SampleMarkerStatus.notTested => Text(
        l10n.statusNotTested,
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.55),
          fontWeight: FontWeight.w500,
        ),
      ),
      SampleMarkerStatus.notDetected => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.successLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          l10n.statusNotDetected,
          style: theme.textTheme.labelSmall?.copyWith(
            color: AppColors.nightBlue,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      SampleMarkerStatus.detected => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.errorLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          l10n.statusDetected,
          style: theme.textTheme.labelSmall?.copyWith(
            color: AppColors.error,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      SampleMarkerStatus.inconclusive => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.warningLight,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          l10n.statusInconclusive,
          style: theme.textTheme.labelSmall?.copyWith(
            color: AppColors.nightBlue,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    };
  }
}
