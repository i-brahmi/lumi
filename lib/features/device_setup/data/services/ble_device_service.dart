import 'dart:async';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_reactive_ble/flutter_reactive_ble.dart' as ble;
import 'package:lume/features/device_setup/presentation/models/discovered_device.dart';
import 'package:permission_handler/permission_handler.dart';

enum BleAccess {
  granted,
  permissionDenied,
  permissionPermanentlyDenied,
  bluetoothOff,
  locationOff,
  unsupported,
}

class BleConnectionException implements Exception {
  const BleConnectionException([this.message]);

  final String? message;

  @override
  String toString() => 'BleConnectionException: ${message ?? 'unknown'}';
}

/// App-wide singleton: owns permissions, scanning and the active connection.
class BleDeviceService {
  BleDeviceService({
    ble.FlutterReactiveBle? reactiveBle,
    this.enableDummyDevice = true,
  }) : _bleInstance = reactiveBle;

  static const DiscoveredDevice dummyDevice = DiscoveredDevice(
    id: 'lumi-dummy-001',
    name: 'Lumi Pacifier (Demo)',
    rssi: -42,
  );

  static bool isDummyDevice(String deviceId) => deviceId == dummyDevice.id;

  ble.FlutterReactiveBle? _bleInstance;
  final bool enableDummyDevice;

  ble.FlutterReactiveBle? get _ble {
    if (_bleInstance != null) return _bleInstance;
    if (enableDummyDevice && !Platform.isAndroid && !Platform.isIOS) {
      return null;
    }
    try {
      return _bleInstance ??= ble.FlutterReactiveBle();
    } catch (_) {
      return null;
    }
  }

  StreamSubscription<ble.ConnectionStateUpdate>? _connection;
  Completer<void>? _pendingConnect;

  // ---------------------------------------------------------------- access

  /// Emits whether Bluetooth (and location, where required) is usable.
  Stream<bool> get readiness {
    if (enableDummyDevice) {
      return Stream<bool>.value(true);
    }
    final instance = _ble;
    if (instance == null) {
      return Stream<bool>.value(false);
    }
    return instance.statusStream.map((status) => status == ble.BleStatus.ready);
  }

  /// Requests runtime permissions, then checks the Bluetooth/location state.
  Future<BleAccess> ensureAccess() async {
    if (enableDummyDevice) {
      return BleAccess.granted;
    }

    final permissions = await _requiredPermissions();
    final statuses = await permissions.request();

    if (statuses.values.any((s) => s.isPermanentlyDenied)) {
      return BleAccess.permissionPermanentlyDenied;
    }
    if (!statuses.values.every((s) => s.isGranted)) {
      return BleAccess.permissionDenied;
    }

    return switch (await _currentStatus()) {
      ble.BleStatus.ready => BleAccess.granted,
      ble.BleStatus.poweredOff => BleAccess.bluetoothOff,
      ble.BleStatus.locationServicesDisabled => BleAccess.locationOff,
      ble.BleStatus.unsupported => BleAccess.unsupported,
      // On Android the permissions were just granted above, so a cached
      // "unauthorized" is stale. On iOS it means the user denied Bluetooth.
      ble.BleStatus.unauthorized =>
        Platform.isIOS
            ? BleAccess.permissionPermanentlyDenied
            : BleAccess.granted,
      ble.BleStatus.unknown => BleAccess.bluetoothOff,
    };
  }

  Future<void> openSettings() => openAppSettings();

  Future<List<Permission>> _requiredPermissions() async {
    if (Platform.isIOS) return [Permission.bluetooth];

    final sdkInt = (await DeviceInfoPlugin().androidInfo).version.sdkInt;
    return sdkInt >= 31
        ? [Permission.bluetoothScan, Permission.bluetoothConnect]
        : [Permission.locationWhenInUse];
  }

  Future<ble.BleStatus> _currentStatus() async {
    final instance = _ble;
    if (instance == null) return ble.BleStatus.unsupported;

    final current = instance.status;
    if (current == ble.BleStatus.ready) return current;

    return instance.statusStream
        .firstWhere((s) => s != ble.BleStatus.unknown)
        .timeout(const Duration(seconds: 2), onTimeout: () => instance.status);
  }

  // ------------------------------------------------------------------ scan

  /// Streams every named BLE device in range (and the demo Lumi device when
  /// [enableDummyDevice] is enabled) until the subscription is cancelled.
  Stream<DiscoveredDevice> scan() {
    late final StreamController<DiscoveredDevice> controller;
    Timer? dummyTimer;
    StreamSubscription<ble.DiscoveredDevice>? bleSub;

    controller = StreamController<DiscoveredDevice>(
      onListen: () {
        if (enableDummyDevice) {
          dummyTimer = Timer(const Duration(milliseconds: 500), () {
            if (!controller.isClosed) {
              controller.add(dummyDevice);
            }
          });
        }

        final instance = _ble;
        if (instance != null &&
            (!enableDummyDevice || Platform.isAndroid || Platform.isIOS)) {
          try {
            if (!enableDummyDevice || instance.status == ble.BleStatus.ready) {
              bleSub = instance
                  .scanForDevices(
                    withServices: const [],
                    scanMode: ble.ScanMode.lowLatency,
                  )
                  .where((d) => d.name.trim().isNotEmpty)
                  .listen(
                    (d) {
                      if (!controller.isClosed) {
                        controller.add(
                          DiscoveredDevice(
                            id: d.id,
                            name: d.name.trim(),
                            rssi: d.rssi,
                          ),
                        );
                      }
                    },
                    onError: (Object error) {
                      if (!enableDummyDevice && !controller.isClosed) {
                        controller.addError(error);
                      }
                    },
                  );
            }
          } catch (error) {
            if (!enableDummyDevice && !controller.isClosed) {
              controller.addError(error);
            }
          }
        }
      },
      onCancel: () async {
        dummyTimer?.cancel();
        await bleSub?.cancel();
      },
    );

    return controller.stream;
  }

  // --------------------------------------------------------------- connect

  /// Completes when connected; throws [BleConnectionException] on failure,
  /// timeout or cancellation. The connection stays open until [disconnect].
  Future<void> connect(
    String deviceId, {
    Duration timeout = const Duration(seconds: 15),
  }) async {
    await disconnect();

    final pending = Completer<void>();
    _pendingConnect = pending;

    if (isDummyDevice(deviceId)) {
      final timer = Timer(const Duration(milliseconds: 1400), () {
        if (!pending.isCompleted) {
          pending.complete();
        }
      });

      try {
        await pending.future;
      } catch (_) {
        timer.cancel();
        await disconnect();
        rethrow;
      }
      return;
    }

    final instance = _ble;
    if (instance == null) {
      throw const BleConnectionException('BLE unavailable on this platform');
    }

    _connection = instance
        .connectToDevice(id: deviceId, connectionTimeout: timeout)
        .listen(
          (update) {
            if (pending.isCompleted) return;
            switch (update.connectionState) {
              case ble.DeviceConnectionState.connected:
                pending.complete();
              case ble.DeviceConnectionState.disconnected:
                pending.completeError(
                  BleConnectionException(update.failure?.message),
                );
              case ble.DeviceConnectionState.connecting:
              case ble.DeviceConnectionState.disconnecting:
                break;
            }
          },
          onError: (Object error) {
            if (!pending.isCompleted) {
              pending.completeError(BleConnectionException('$error'));
            }
          },
        );

    try {
      await pending.future;
    } catch (_) {
      await disconnect();
      rethrow;
    }
  }

  Future<void> disconnect() async {
    final pending = _pendingConnect;
    _pendingConnect = null;
    if (pending != null && !pending.isCompleted) {
      pending.completeError(const BleConnectionException('cancelled'));
    }

    final connection = _connection;
    _connection = null;
    await connection?.cancel();
  }
}
