import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';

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
    final l10n = AppLocalizations.of(context);

    return LumiPageLayout(
      currentIndex: 4,
      onNavigationTap: onNavigationTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumiShared.pageHeader(
            context: context,
            title: l10n.navAdvice,
            subtitle: l10n.adviceSubtitle,
          ),
          const SizedBox(height: 24),
          LumiShared.emptyState(
            context: context,
            icon: Icons.lightbulb_outline_rounded,
            title: l10n.noInsights,
            description: l10n.noInsightsDescription,
            buttonLabel: l10n.connectDevice,
            onConnect: onConnectDevice,
          ),
        ],
      ),
    );
  }
}
