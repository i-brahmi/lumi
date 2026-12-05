import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/features/device_setup/data/services/ble_device_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:lume/providers.dart';
import 'package:lume/services/local_storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final storage = LocalStorageService(prefs);

  SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      systemNavigationBarColor: Colors.transparent,
    ),
  );

  runApp(
    RepositoryProvider<BleDeviceService>(
      create: (_) => BleDeviceService(),
      // dispose: (service) => service.dispose(),
      child: Providers(storage: storage),
    ),
  );
}
