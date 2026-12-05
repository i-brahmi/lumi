import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/features/device_setup/presentation/widgets/device_setup_app_bar.dart';
import 'package:lume/features/device_setup/presentation/widgets/device_status_icon.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_buttons.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_heading.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_page_layout.dart';

class ConnectionFailedScreen extends StatelessWidget {
  const ConnectionFailedScreen({
    super.key,
    required this.onTryAgain,
    required this.onChooseDifferentDevice,
    required this.onCancel,
  });

  final VoidCallback onTryAgain;
  final VoidCallback onChooseDifferentDevice;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return SetupPageLayout(
      appBar: DeviceSetupAppBar(onCancel: onCancel),
      centerBody: true,
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DeviceStatusIcon(
            icon: Icons.error_outline_rounded,
            color: scheme.secondary,
          ),
          const SizedBox(height: 20),
          SetupHeading(
            title: l10n.failedTitle,
            subtitle: l10n.failedSubtitle,
            centered: true,
          ),
        ],
      ),
      actions: [
        SetupFilledButton(label: l10n.failedTryAgain, onPressed: onTryAgain),
        TextButton(
          onPressed: onChooseDifferentDevice,
          child: Text(l10n.failedChooseDifferent),
        ),
      ],
    );
  }
}
