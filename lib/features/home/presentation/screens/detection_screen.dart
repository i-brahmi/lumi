import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';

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
    final l10n = AppLocalizations.of(context);

    return LumiPageLayout(
      currentIndex: 1,
      onNavigationTap: onNavigationTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          LumiShared.pageHeader(
            context: context,
            title: l10n.navDetection,
            subtitle: l10n.detectionSubtitle,
          ),
          const SizedBox(height: 24),
          LumiShared.emptyState(
            context: context,
            icon: Icons.sensors_outlined,
            title: l10n.noDetections,
            description: l10n.noDetectionsDescription,
            buttonLabel: l10n.connectDevice,
            onConnect: onConnectDevice,
          ),
        ],
      ),
    );
  }
}
