import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/features/device_setup/data/services/ble_device_service.dart';

enum ConnectionStatus { connecting, connected, failed }

class DeviceConnectionCubit extends Cubit<ConnectionStatus> {
  DeviceConnectionCubit(this._service) : super(ConnectionStatus.connecting);

  final BleDeviceService _service;

  Future<void> connect(String deviceId) async {
    try {
      await _service.connect(deviceId);
      if (!isClosed) emit(ConnectionStatus.connected);
    } catch (_) {
      if (!isClosed) emit(ConnectionStatus.failed);
    }
  }

  @override
  Future<void> close() {
    // Leaving the screen before success (back/cancel) aborts the attempt.
    // On success the connection is kept alive in the service.
    if (state != ConnectionStatus.connected) _service.disconnect();
    return super.close();
  }
}
