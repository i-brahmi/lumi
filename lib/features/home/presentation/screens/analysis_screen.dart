import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';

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
    final l10n = AppLocalizations.of(context);

    return LumiPageLayout(
      currentIndex: 2,
      onNavigationTap: onNavigationTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumiShared.pageHeader(
            context: context,
            title: l10n.navAnalysis,
            subtitle: l10n.analysisSubtitle,
          ),
          const SizedBox(height: 24),
          LumiShared.emptyState(
            context: context,
            icon: Icons.analytics_outlined,
            title: l10n.noAnalysis,
            description: l10n.noAnalysisDescription,
            buttonLabel: l10n.connectDevice,
            onConnect: onConnectDevice,
          ),
        ],
      ),
    );
  }
}
