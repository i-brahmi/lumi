import 'package:flutter/material.dart';
import 'package:lume/constants/app_assets.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/features/device_setup/presentation/widgets/captioned_illustration.dart';
import 'package:lume/features/device_setup/presentation/widgets/device_setup_app_bar.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_buttons.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_heading.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_page_layout.dart';

class DeviceReadyScreen extends StatelessWidget {
  const DeviceReadyScreen({
    super.key,
    required this.onConnect,
    required this.onSetUpLater,
  });

  final VoidCallback onConnect;
  final VoidCallback onSetUpLater;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return SetupPageLayout(
      appBar: DeviceSetupAppBar(title: l10n.tourAppBarTitle, showBack: true),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CaptionedIllustration(
            imageAsset: Assets.babyWithPacifier,
            caption: l10n.readyIllustrationCaption,
          ),
          const SizedBox(height: 24),
          SetupHeading(
            title: l10n.readyTitle,
            subtitle: l10n.readySubtitle,
            large: true,
          ),
        ],
      ),
      actions: [
        SetupFilledButton(label: l10n.readyConnectDevice, onPressed: onConnect),
        TextButton(onPressed: onSetUpLater, child: Text(l10n.readySetUpLater)),
      ],
    );
  }
}
