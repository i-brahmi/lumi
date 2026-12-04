import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/app.dart';
import 'package:lume/core/localization/locale_cubit/locale_cubit.dart';
import 'package:lume/core/theme/theme_cubit.dart';
import 'package:lume/services/local_storage_service.dart';

class Providers extends StatelessWidget {
  final LocalStorageService storage;

  const Providers({super.key, required this.storage});

  @override
  Widget build(BuildContext context) {
    
    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(create: (_) => ThemeCubit(storage)),
        BlocProvider<LocaleCubit>(create: (_) => LocaleCubit(storage)),
      ],
      child: const MyApp(),
    );
  }
}
