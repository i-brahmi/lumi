import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/app.dart';
import 'package:lume/core/localization/locale_cubit/locale_cubit.dart';
import 'package:lume/core/theme/theme_cubit.dart';
import 'package:lume/features/device_setup/data/services/ble_device_service.dart';
import 'package:lume/features/home/cubit/device_session_cubit.dart';
import 'package:lume/services/local_storage_service.dart';

class Providers extends StatelessWidget {
  final LocalStorageService storage;

  const Providers({super.key, required this.storage});

  BleDeviceService _resolveBleService(BuildContext context) {
    try {
      return context.read<BleDeviceService>();
    } catch (_) {
      return BleDeviceService();
    }
  }

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<LocalStorageService>.value(
      value: storage,
      child: MultiBlocProvider(
        providers: [
          BlocProvider<ThemeCubit>(create: (_) => ThemeCubit(storage)),
          BlocProvider<LocaleCubit>(create: (_) => LocaleCubit(storage)),
          BlocProvider<DeviceSessionCubit>(
            create: (ctx) => DeviceSessionCubit(_resolveBleService(ctx)),
          ),
        ],
        child: const MyApp(),
      ),
    );
  }
}
