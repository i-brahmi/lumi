import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';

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

    return LumiPageLayout(
      currentIndex: 3,
      onNavigationTap: onNavigationTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumiShared.pageHeader(
            context: context,
            title: l10n.navStatistics,
            subtitle: l10n.statisticsSubtitle,
          ),
          const SizedBox(height: 24),
          LumiShared.emptyState(
            context: context,
            icon: Icons.bar_chart_rounded,
            title: l10n.noStatistics,
            description: l10n.noStatisticsDescription,
            buttonLabel: l10n.connectDevice,
            onConnect: onConnectDevice,
          ),
        ],
      ),
    );
  }
}
