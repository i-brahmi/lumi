import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/features/device_setup/presentation/widgets/device_setup_app_bar.dart';
import 'package:lume/features/device_setup/presentation/widgets/device_status_icon.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_buttons.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_heading.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_page_layout.dart';

class SetupSuccessScreen extends StatelessWidget {
  const SetupSuccessScreen({super.key, required this.onOpenLumi});

  final VoidCallback onOpenLumi;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return SetupPageLayout(
      appBar: const DeviceSetupAppBar(),
      centerBody: true,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DeviceStatusIcon(icon: Icons.check_rounded, color: scheme.primary),
          const SizedBox(height: 20),
          SetupHeading(
            title: l10n.successTitle,
            subtitle: l10n.successSubtitle,
            centered: true,
          ),
        ],
      ),
      actions: [
        SetupFilledButton(label: l10n.successOpenLumi, onPressed: onOpenLumi),
      ],
    );
  }
}
