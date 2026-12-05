import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/constants/app_assets.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/localization/locale_cubit/locale_cubit.dart';
import 'package:lume/core/theme/app_colors.dart';
import 'package:lume/core/theme/theme_cubit.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';
import 'package:lume/features/home/cubit/device_session_cubit.dart';
import 'package:lume/features/home/cubit/device_session_state.dart';
import 'package:lume/features/home/presentation/widgets/download_session_pdf_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onNavigationTap,
    required this.onConnectDevice,
    required this.onOpenFeature,
  });

  final ValueChanged<int> onNavigationTap;
  final VoidCallback onConnectDevice;
  final ValueChanged<int> onOpenFeature;

  static const _languages = [
    (code: 'en', label: 'English'),
    (code: 'fr', label: 'Français'),
    (code: 'ar', label: 'العربية'),
  ];

  String _languageLabel(String code) {
    return _languages
        .firstWhere((lang) => lang.code == code, orElse: () => _languages.first)
        .label;
  }

  void _showLanguageSheet(BuildContext context) {
    final currentCode = context.read<LocaleCubit>().state.languageCode;
    final theme = Theme.of(context);

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Language',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                for (final lang in _languages)
                  _SheetOptionTile(
                    icon: Icons.language_rounded,
                    label: lang.label,
                    selected: lang.code == currentCode,
                    onTap: () {
                      context.read<LocaleCubit>().changeLanguage(
                        Locale(lang.code),
                      );
                      Navigator.pop(sheetContext);
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showThemeSheet(BuildContext context) {
    final currentMode = context.read<ThemeCubit>().state;
    final theme = Theme.of(context);

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Appearance',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                _SheetOptionTile(
                  icon: Icons.light_mode_outlined,
                  label: 'Light',
                  selected: currentMode == ThemeMode.light,
                  onTap: () {
                    context.read<ThemeCubit>().changeTheme(ThemeMode.light);
                    Navigator.pop(sheetContext);
                  },
                ),
                _SheetOptionTile(
                  icon: Icons.dark_mode_outlined,
                  label: 'Dark',
                  selected: currentMode == ThemeMode.dark,
                  onTap: () {
                    context.read<ThemeCubit>().changeTheme(ThemeMode.dark);
                    Navigator.pop(sheetContext);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final currentLocale = context.watch<LocaleCubit>().state;
    final currentThemeMode = context.watch<ThemeCubit>().state;
    final session = context.watch<DeviceSessionCubit>().state;
    final isDark = currentThemeMode == ThemeMode.dark;

    return LumiPageLayout(
      currentIndex: 0,
      onNavigationTap: onNavigationTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumiShared.pageHeader(
            context: context,
            title: l10n.home,
            subtitle: session.isConnected
                ? l10n.homeSessionSubtitle
                : l10n.homeSubtitle,
          ),
          const SizedBox(height: 20),
          if (!session.isConnected) ...[
            LumiShared.sectionCard(
              context: context,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LumiShared.iconContainer(
                    context: context,
                    icon: Icons.bluetooth_searching_rounded,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    l10n.deviceSetup,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    l10n.connectDeviceDescription,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(
                        alpha: 0.65,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  LumiShared.primaryButton(
                    context: context,
                    label: l10n.connectDevice,
                    onPressed: onConnectDevice,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _FeatureTile(
              icon: Icons.monitor_heart_outlined,
              title: l10n.bodySignals,
              onTap: () => onOpenFeature(1),
            ),
            _FeatureTile(
              icon: Icons.show_chart_rounded,
              title: l10n.feeding,
              onTap: () => onOpenFeature(2),
            ),
            _FeatureTile(
              icon: Icons.bar_chart_rounded,
              title: l10n.sampleResults,
              onTap: () => onOpenFeature(3),
            ),
            _FeatureTile(
              icon: Icons.chat_bubble_outline_rounded,
              title: l10n.navAdvice,
              onTap: () => onOpenFeature(4),
            ),
          ] else ...[
            _ConnectedDevicePill(session: session),
            const SizedBox(height: 12),
            if (session.isCollecting)
              LumiShared.collectingBanner(
                context: context,
                title: l10n.collectingResultsTitle,
                subtitle: l10n.collectingResultsCountdown(
                  session.remainingSeconds,
                ),
                progress: session.collectionProgress,
              )
            else ...[
              _SessionSummaryCard(
                onExplore: () => onOpenFeature(1),
                onRunAgain: () =>
                    context.read<DeviceSessionCubit>().runNewSample(),
              ),
              const SizedBox(height: 12),
              DownloadSessionPdfButton(session: session),
            ],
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
              onTap: () => onOpenFeature(1),
            ),
            _MeasurementTile(
              icon: Icons.show_chart_rounded,
              title: l10n.feeding,
              subtitle: l10n.feedingDescription,
              onTap: () => onOpenFeature(2),
            ),
            _MeasurementTile(
              icon: Icons.bar_chart_rounded,
              title: l10n.sampleResults,
              subtitle: l10n.sampleResultsDescription,
              onTap: () => onOpenFeature(3),
            ),
            _MeasurementTile(
              icon: Icons.chat_bubble_outline_rounded,
              title: l10n.navAdvice,
              subtitle: l10n.adviceHeaderSubtitle,
              onTap: () => onOpenFeature(4),
            ),
          ],
          const Divider(height: 24),
          _FeatureTile(
            icon: Icons.language_rounded,
            title: 'Language',
            trailingText: _languageLabel(currentLocale.languageCode),
            onTap: () => _showLanguageSheet(context),
          ),
          _FeatureTile(
            icon: isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
            title: 'Theme',
            trailingText: isDark ? 'Dark' : 'Light',
            onTap: () => _showThemeSheet(context),
          ),
        ],
      ),
    );
  }
}

class _ConnectedDevicePill extends StatelessWidget {
  const _ConnectedDevicePill({required this.session});

  final DeviceSessionState session;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final deviceName = session.connectedDevice?.name ?? l10n.deviceDefaultName;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.16)),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              '$deviceName · ${l10n.deviceConnectedLabel}',
              style: theme.textTheme.labelLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: () => context.read<DeviceSessionCubit>().disconnect(),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              l10n.disconnectDevice,
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.secondary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SessionSummaryCard extends StatelessWidget {
  const _SessionSummaryCard({
    required this.onExplore,
    required this.onRunAgain,
  });

  final VoidCallback onExplore;
  final VoidCallback onRunAgain;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.primary.withValues(alpha: 0.32)
            : AppColors.primaryLight.withValues(alpha: 0.65),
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
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(l10n.justNow, style: theme.textTheme.bodySmall),
                Text(
                  l10n.defaultSessionDuration,
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 14,
                  runSpacing: 6,
                  children: [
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
                    InkWell(
                      onTap: onRunAgain,
                      child: Text(
                        l10n.runNewSample,
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Image.asset(
              Assets.babyWithPacifier,
              width: 72,
              height: 72,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => LumiShared.iconContainer(
                context: context,
                icon: Icons.child_care_rounded,
                size: 64,
              ),
            ),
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

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.trailingText,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final String? trailingText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
            const SizedBox(width: 12),
            Expanded(child: Text(title, style: theme.textTheme.bodyMedium)),
            if (trailingText != null) ...[
              Text(
                trailingText!,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(width: 4),
            ],
            Icon(
              Icons.chevron_right_rounded,
              size: 18,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _SheetOptionTile extends StatelessWidget {
  const _SheetOptionTile({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final activeColor = theme.colorScheme.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        decoration: BoxDecoration(
          color: selected ? activeColor.withValues(alpha: 0.1) : null,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 20,
              color: selected
                  ? activeColor
                  : theme.colorScheme.onSurface.withValues(alpha: 0.7),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                  color: selected ? activeColor : null,
                ),
              ),
            ),
            if (selected)
              Icon(Icons.check_rounded, size: 20, color: activeColor),
          ],
        ),
      ),
    );
  }
}
