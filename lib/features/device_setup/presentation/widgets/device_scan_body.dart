import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/features/device_setup/cubit/device_scan_cubit.dart';
import 'package:lume/features/device_setup/cubit/device_scan_state.dart';
import 'package:lume/features/device_setup/data/services/ble_device_service.dart';
import 'package:lume/features/device_setup/presentation/models/discovered_device.dart';
import 'package:lume/features/device_setup/presentation/widgets/device_list_tile.dart';
import 'package:lume/features/device_setup/presentation/widgets/scan_status_card.dart';

class DeviceScanBody extends StatelessWidget {
  const DeviceScanBody({
    super.key,
    required this.state,
    required this.onDeviceSelected,
  });

  final DeviceScanState state;
  final ValueChanged<DiscoveredDevice> onDeviceSelected;

  @override
  Widget build(BuildContext context) {
    return switch (state.status) {
      ScanStatus.blocked => BlockedScanCard(access: state.access),
      ScanStatus.error => const ScanErrorCard(),
      ScanStatus.checking || ScanStatus.scanning || ScanStatus.done =>
        DeviceResults(state: state, onDeviceSelected: onDeviceSelected),
    };
  }
}

class DeviceResults extends StatelessWidget {
  const DeviceResults({
    super.key,
    required this.state,
    required this.onDeviceSelected,
  });

  final DeviceScanState state;
  final ValueChanged<DiscoveredDevice> onDeviceSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final isSearching = state.status != ScanStatus.done;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (isSearching) const ScanProgressRow(),
        for (final device in state.devices)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: DeviceListTile(
              device: device,
              onTap: () => onDeviceSelected(device),
            ),
          ),
        if (!isSearching && state.devices.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              l10n.scanNoDevices,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          ),
      ],
    );
  }
}

class ScanProgressRow extends StatelessWidget {
  const ScanProgressRow({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: [
          const SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
          const SizedBox(width: 10),
          Text(
            l10n.scanSearching,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class BlockedScanCard extends StatelessWidget {
  const BlockedScanCard({super.key, required this.access});

  final BleAccess access;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cubit = context.read<DeviceScanCubit>();

    return switch (access) {
      BleAccess.permissionDenied || BleAccess.granted => ScanStatusCard(
        icon: Icons.bluetooth_disabled_rounded,
        title: l10n.scanPermissionTitle,
        message: l10n.scanPermissionMessage,
        actionLabel: l10n.scanPermissionGrant,
        onAction: cubit.scan,
      ),
      BleAccess.permissionPermanentlyDenied => ScanStatusCard(
        icon: Icons.bluetooth_disabled_rounded,
        title: l10n.scanPermissionTitle,
        message: l10n.scanPermissionMessage,
        actionLabel: l10n.scanOpenSettings,
        onAction: cubit.openSettings,
      ),
      BleAccess.bluetoothOff => ScanStatusCard(
        icon: Icons.bluetooth_disabled_rounded,
        title: l10n.scanBluetoothOffTitle,
        message: l10n.scanBluetoothOffMessage,
      ),
      BleAccess.locationOff => ScanStatusCard(
        icon: Icons.location_off_rounded,
        title: l10n.scanLocationOffTitle,
        message: l10n.scanLocationOffMessage,
      ),
      BleAccess.unsupported => ScanStatusCard(
        icon: Icons.error_outline_rounded,
        title: l10n.scanErrorTitle,
        message: l10n.scanUnsupportedMessage,
      ),
    };
  }
}

class ScanErrorCard extends StatelessWidget {
  const ScanErrorCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ScanStatusCard(
      icon: Icons.error_outline_rounded,
      title: l10n.scanErrorTitle,
      message: l10n.scanErrorMessage,
    );
  }
}
