import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/features/device_setup/presentation/models/discovered_device.dart';
import 'package:lume/features/device_setup/presentation/widgets/device_list_tile.dart';
import 'package:lume/features/device_setup/presentation/widgets/device_setup_app_bar.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_buttons.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_heading.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_page_layout.dart';

class SelectDeviceScreen extends StatelessWidget {
  const SelectDeviceScreen({
    super.key,
    required this.devices,
    required this.onDeviceSelected,
    required this.onSearchAgain,
    required this.onCancel,
  });

  final List<DiscoveredDevice> devices;
  final ValueChanged<DiscoveredDevice> onDeviceSelected;
  final VoidCallback onSearchAgain;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return SetupPageLayout(
      appBar: DeviceSetupAppBar(showBack: true, onCancel: onCancel),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SetupHeading(
            title: l10n.selectDeviceTitle,
            subtitle: l10n.selectDeviceSubtitle,
          ),
          const SizedBox(height: 20),
          for (final device in devices)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DeviceListTile(
                device: device,
                onTap: () => onDeviceSelected(device),
              ),
            ),
        ],
      ),
      actions: [
        Text(
          l10n.selectDeviceHint,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 12),
        SetupFilledButton(
          label: l10n.selectDeviceSearchAgain,
          onPressed: onSearchAgain,
        ),
      ],
    );
  }
}
