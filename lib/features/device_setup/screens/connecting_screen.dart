import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/features/device_setup/presentation/widgets/device_setup_app_bar.dart';
import 'package:lume/features/device_setup/presentation/widgets/pairing_card.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_buttons.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_heading.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_page_layout.dart';

class ConnectingScreen extends StatelessWidget {
  const ConnectingScreen({super.key, required this.onCancel});

  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SetupPageLayout(
      appBar: DeviceSetupAppBar(showBack: true, onCancel: onCancel),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SetupHeading(
            title: l10n.connectingTitle,
            subtitle: l10n.connectingSubtitle,
          ),
          const SizedBox(height: 20),
          const PairingCard(),
        ],
      ),
      actions: [
        SetupOutlinedButton(
          label: l10n.connectingCancelSetup,
          onPressed: onCancel,
        ),
      ],
    );
  }
}
