import 'package:lume/features/device_setup/data/services/ble_device_service.dart';
import 'package:lume/features/device_setup/presentation/models/discovered_device.dart';

enum ScanStatus { checking, scanning, done, blocked, error }

class DeviceScanState {
  const DeviceScanState({
    this.status = ScanStatus.checking,
    this.devices = const [],
    this.access = BleAccess.granted,
  });

  final ScanStatus status;
  final List<DiscoveredDevice> devices;

  /// Why scanning is blocked; only meaningful when [status] is `blocked`.
  final BleAccess access;
}
