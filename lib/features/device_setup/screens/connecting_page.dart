import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/features/device_setup/cubit/device_connection_cubit.dart';
import 'package:lume/features/device_setup/data/services/ble_device_service.dart';
import 'package:lume/features/device_setup/presentation/models/discovered_device.dart';
import 'package:lume/features/device_setup/screens/connecting_screen.dart';
import 'package:lume/features/home/cubit/device_session_cubit.dart';

class ConnectingPage extends StatelessWidget {
  const ConnectingPage({
    super.key,
    required this.device,
    required this.onConnected,
    required this.onFailed,
    required this.onCancel,
  });

  final DiscoveredDevice device;
  final VoidCallback onConnected;
  final VoidCallback onFailed;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          DeviceConnectionCubit(context.read<BleDeviceService>())
            ..connect(device.id),
      child: BlocListener<DeviceConnectionCubit, ConnectionStatus>(
        listener: (context, status) {
          switch (status) {
            case ConnectionStatus.connected:
              context.read<DeviceSessionCubit>().startSessionWithDevice(device);
              onConnected();
            case ConnectionStatus.failed:
              onFailed();
            case ConnectionStatus.connecting:
              break;
          }
        },
        child: ConnectingScreen(onCancel: onCancel),
      ),
    );
  }
}
