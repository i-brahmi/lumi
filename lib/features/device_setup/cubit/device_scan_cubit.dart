import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/features/device_setup/cubit/device_scan_state.dart';
import 'package:lume/features/device_setup/data/services/ble_device_service.dart';
import 'package:lume/features/device_setup/presentation/models/discovered_device.dart';

class DeviceScanCubit extends Cubit<DeviceScanState> {
  DeviceScanCubit(this._service) : super(const DeviceScanState());

  static const Duration _scanDuration = Duration(seconds: 15);

  final BleDeviceService _service;
  final Map<String, DiscoveredDevice> _found = {};

  StreamSubscription<DiscoveredDevice>? _scanSub;
  StreamSubscription<bool>? _readySub;
  Timer? _scanTimer;
  int _token = 0;

  void start() {
    _readySub ??= _service.readiness.listen(_onReadinessChanged);
    unawaited(scan());
  }

  /// Used by both the first scan and "Search again".
  Future<void> scan() async {
    final token = ++_token;
    await _stopScan();
    _found.clear();
    emit(const DeviceScanState(status: ScanStatus.checking));

    final access = await _service.ensureAccess();
    if (isClosed || token != _token) return;

    if (access != BleAccess.granted) {
      emit(DeviceScanState(status: ScanStatus.blocked, access: access));
      return;
    }

    emit(const DeviceScanState(status: ScanStatus.scanning));
    _scanSub = _service.scan().listen(
      _onDeviceFound,
      onError: (Object _) async {
        await _stopScan();
        if (!isClosed) emit(const DeviceScanState(status: ScanStatus.error));
      },
    );
    _scanTimer = Timer(_scanDuration, _finishScan);
  }

  Future<void> openSettings() => _service.openSettings();

  void _onDeviceFound(DiscoveredDevice device) {
    final isNew = !_found.containsKey(device.id);
    _found[device.id] = device;
    if (!isNew) return; // avoid rebuilding on every advertisement packet

    final sorted = _found.values.toList()
      ..sort((a, b) => b.rssi.compareTo(a.rssi));
    emit(DeviceScanState(status: ScanStatus.scanning, devices: sorted));
  }

  Future<void> _finishScan() async {
    await _stopScan();
    if (isClosed) return;
    emit(DeviceScanState(status: ScanStatus.done, devices: state.devices));
  }

  void _onReadinessChanged(bool ready) {
    final blockedByRadio =
        state.status == ScanStatus.blocked &&
        (state.access == BleAccess.bluetoothOff ||
            state.access == BleAccess.locationOff);

    if (ready && blockedByRadio) {
      unawaited(scan()); // user turned Bluetooth/location on
    } else if (!ready && state.status == ScanStatus.scanning) {
      unawaited(_stopScan());
      emit(
        const DeviceScanState(
          status: ScanStatus.blocked,
          access: BleAccess.bluetoothOff,
        ),
      );
    }
  }

  Future<void> _stopScan() async {
    _scanTimer?.cancel();
    _scanTimer = null;
    final sub = _scanSub;
    _scanSub = null;
    await sub?.cancel();
  }

  @override
  Future<void> close() async {
    _token++;
    await _stopScan();
    await _readySub?.cancel();
    return super.close();
  }
}
