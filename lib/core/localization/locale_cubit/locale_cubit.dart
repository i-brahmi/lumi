import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/services/local_storage_service.dart';

class LocaleCubit extends Cubit<Locale> {
  final LocalStorageService localStorage;

  LocaleCubit(this.localStorage) : super(_initialLocale(localStorage));

  static Locale _initialLocale(LocalStorageService storage) {
    final languageCode = storage.getLanguage();

    return Locale(languageCode);
  }

  void changeLanguage(Locale locale) {
    if (state.languageCode == locale.languageCode) return;

    localStorage.setLanguage(locale.languageCode);

    emit(locale);
  }
}
