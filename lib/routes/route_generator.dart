import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:lume/features/device_setup/cubit/device_scan_cubit.dart';
import 'package:lume/features/device_setup/data/services/ble_device_service.dart';
import 'package:lume/features/device_setup/presentation/models/discovered_device.dart';
import 'package:lume/features/device_setup/presentation/screens/device_setup_later_screen.dart';

import 'package:lume/features/device_setup/screens/cancel_setup_sheet.dart';
import 'package:lume/features/device_setup/screens/connecting_page.dart';
import 'package:lume/features/device_setup/screens/connection_failed_screen.dart';
import 'package:lume/features/device_setup/screens/device_ready_screen.dart';
import 'package:lume/features/device_setup/screens/select_device_screen.dart';
import 'package:lume/features/device_setup/screens/setup_success_screen.dart';

// Device setup screens
import 'package:lume/features/home/presentation/screens/home_latest_session_screen.dart';

// Onboarding
import 'package:lume/features/onboarding/presentation/models/tour_feature.dart';
import 'package:lume/features/onboarding/presentation/screens/advice_screen.dart'
    as onboarding;
import 'package:lume/features/onboarding/presentation/screens/analysis_screen.dart'
    as onboarding;
import 'package:lume/features/onboarding/presentation/screens/detection_screen.dart'
    as onboarding;
import 'package:lume/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:lume/features/onboarding/presentation/screens/statistics_screen.dart'
    as onboarding;
import 'package:lume/features/onboarding/presentation/screens/welcome_screen.dart';

// Main application screens
import 'package:lume/features/home/presentation/screens/home_screen.dart';
import 'package:lume/features/home/presentation/screens/detection_screen.dart';
import 'package:lume/features/home/presentation/screens/analysis_screen.dart';
import 'package:lume/features/home/presentation/screens/statistics_screen.dart';
import 'package:lume/features/home/presentation/screens/advice_screen.dart';

import 'package:lume/routes/app_routes.dart';
import 'package:lume/services/local_storage_service.dart';

class RouteGenerator {
  RouteGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      // --------------------------------------------------
      // ONBOARDING
      // --------------------------------------------------

      case AppRoutes.splash:
        return _route(
          settings,
          (context) => SplashScreen(
            onFinished: () {
              final completed =
                  _storage(context)?.isOnboardingCompleted() ?? false;
              Navigator.pushReplacementNamed(
                context,
                completed ? AppRoutes.home : AppRoutes.welcome,
              );
            },
          ),
        );

      case AppRoutes.welcome:
        return _route(
          settings,
          (context) => WelcomeScreen(
            onGetStarted: () =>
                Navigator.pushNamed(context, AppRoutes.tourDetection),
          ),
        );

      case AppRoutes.tourDetection:
        return _route(
          settings,
          (context) => onboarding.DetectionScreen(
            onFeatureSelected: (next) =>
                _selectFeature(context, TourFeature.detection, next),
            onContinue: () =>
                Navigator.pushNamed(context, AppRoutes.tourAnalysis),
            onSkip: () => _goToDeviceSetup(context),
          ),
        );

      case AppRoutes.tourAnalysis:
        return _route(
          settings,
          (context) => onboarding.AnalysisScreen(
            onFeatureSelected: (next) =>
                _selectFeature(context, TourFeature.analysis, next),
            onContinue: () =>
                Navigator.pushNamed(context, AppRoutes.tourStatistics),
            onSkip: () => _goToDeviceSetup(context),
          ),
        );

      case AppRoutes.tourStatistics:
        return _route(
          settings,
          (context) => onboarding.StatisticsScreen(
            onFeatureSelected: (next) =>
                _selectFeature(context, TourFeature.statistics, next),
            onContinue: () =>
                Navigator.pushNamed(context, AppRoutes.tourAdvice),
            onSkip: () => _goToDeviceSetup(context),
          ),
        );

      case AppRoutes.tourAdvice:
        return _route(
          settings,
          (context) => onboarding.AdviceScreen(
            onFeatureSelected: (next) =>
                _selectFeature(context, TourFeature.advice, next),
            onFinish: () => _goToDeviceSetup(context),
            onSkip: () => _goToDeviceSetup(context),
          ),
        );

      // --------------------------------------------------
      // DEVICE SETUP
      // --------------------------------------------------

      case AppRoutes.deviceReady:
        return _route(
          settings,
          (context) => DeviceReadyScreen(
            onConnect: () =>
                Navigator.pushNamed(context, AppRoutes.deviceSelect),
            onSetUpLater: () =>
                Navigator.pushNamed(context, AppRoutes.deviceSetupLater),
          ),
        );

      case AppRoutes.deviceSetupLater:
        return _route(
          settings,
          (context) => SetUpLaterScreen(
            onGoHome: () => _goHome(context),
            onRestartSetup: () => _restartDeviceSetup(context),
          ),
        );

      case AppRoutes.deviceSelect:
        return _route(
          settings,
          (context) => BlocProvider(
            create: (context) =>
                DeviceScanCubit(context.read<BleDeviceService>())..start(),
            child: SelectDeviceScreen(
              // Replacing this route closes the scan cubit.
              onDeviceSelected: (device) => Navigator.pushReplacementNamed(
                context,
                AppRoutes.deviceConnecting,
                arguments: device,
              ),
              onCancel: () => _confirmCancelSetup(context),
            ),
          ),
        );

      case AppRoutes.deviceConnecting:
        final device = settings.arguments as DiscoveredDevice;

        return _route(
          settings,
          (context) => ConnectingPage(
            device: device,
            onConnected: () => Navigator.pushReplacementNamed(
              context,
              AppRoutes.deviceSuccess,
            ),
            onFailed: () => Navigator.pushReplacementNamed(
              context,
              AppRoutes.deviceFailed,
              arguments: device,
            ),
            onCancel: () => _confirmCancelSetup(context),
          ),
        );

      case AppRoutes.deviceSuccess:
        return _route(
          settings,
          (context) => SetupSuccessScreen(onOpenLumi: () => _goHome(context)),
        );

      case AppRoutes.deviceFailed:
        return _route(
          settings,
          (context) => ConnectionFailedScreen(
            onTryAgain: () => Navigator.pushReplacementNamed(
              context,
              AppRoutes.deviceConnecting,
              arguments: settings.arguments,
            ),
            onChooseDifferentDevice: () =>
                Navigator.pushReplacementNamed(context, AppRoutes.deviceSelect),
            onCancel: () => _confirmCancelSetup(context),
          ),
        );

      // --------------------------------------------------
      // MAIN APPLICATION - HOME
      // --------------------------------------------------

      case AppRoutes.home:
        return _route(
          settings,
          (context) => HomeScreen(
            onNavigationTap: (index) => _goToHomeTab(context, index),
            onConnectDevice: () =>
                Navigator.pushNamed(context, AppRoutes.deviceSelect),
            onOpenFeature: (index) => _goToHomeTab(context, index),
          ),
        );

      case AppRoutes.homeSession:
        return _route(
          settings,
          (context) => HomeSessionScreen(
            onNavigationTap: (index) =>
                _goToHomeTab(context, index, sessionHome: true),
            onOpenMeasurement: (index) => _goToHomeTab(context, index + 1),
          ),
        );

      // --------------------------------------------------
      // MAIN APPLICATION - FEATURE TABS
      // --------------------------------------------------

      case AppRoutes.detection:
        return _route(
          settings,
          (context) => DetectionScreen(
            onNavigationTap: (index) => _goToHomeTab(context, index),
            onConnectDevice: () =>
                Navigator.pushNamed(context, AppRoutes.deviceSelect),
          ),
        );

      case AppRoutes.analysis:
        return _route(
          settings,
          (context) => AnalysisScreen(
            onNavigationTap: (index) => _goToHomeTab(context, index),
            onConnectDevice: () =>
                Navigator.pushNamed(context, AppRoutes.deviceSelect),
          ),
        );

      case AppRoutes.statistics:
        return _route(
          settings,
          (context) => StatisticsScreen(
            onNavigationTap: (index) => _goToHomeTab(context, index),
            onConnectDevice: () =>
                Navigator.pushNamed(context, AppRoutes.deviceSelect),
          ),
        );

      case AppRoutes.advice:
        return _route(
          settings,
          (context) => AdviceScreen(
            onNavigationTap: (index) => _goToHomeTab(context, index),
            onConnectDevice: () =>
                Navigator.pushNamed(context, AppRoutes.deviceSelect),
          ),
        );

      // --------------------------------------------------
      // UNKNOWN ROUTE
      // --------------------------------------------------

      default:
        return _route(
          settings,
          (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }

  // --------------------------------------------------
  // ROUTE HELPER
  // --------------------------------------------------

  static MaterialPageRoute<dynamic> _route(
    RouteSettings settings,
    WidgetBuilder builder,
  ) {
    return MaterialPageRoute(settings: settings, builder: builder);
  }

  // --------------------------------------------------
  // HOME NAVIGATION
  // --------------------------------------------------

  static LocalStorageService? _storage(BuildContext context) {
    try {
      return context.read<LocalStorageService>();
    } catch (_) {
      return null;
    }
  }

  static void _markOnboardingCompleted(BuildContext context) {
    final storage = _storage(context);
    if (storage != null) {
      unawaited(storage.setOnboardingCompleted(true));
    }
  }

  static void _goHome(BuildContext context) {
    _markOnboardingCompleted(context);
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false);
  }

  static void _goToHomeTab(
    BuildContext context,
    int index, {
    bool sessionHome = false,
  }) {
    final route = switch (index) {
      0 => sessionHome ? AppRoutes.homeSession : AppRoutes.home,
      1 => AppRoutes.detection,
      2 => AppRoutes.analysis,
      3 => AppRoutes.statistics,
      4 => AppRoutes.advice,
      _ => AppRoutes.home,
    };

    if (ModalRoute.of(context)?.settings.name == route) {
      return;
    }

    Navigator.pushReplacementNamed(context, route);
  }

  // --------------------------------------------------
  // DEVICE SETUP NAVIGATION
  // --------------------------------------------------

  static void _goToDeviceSetup(BuildContext context) {
    _markOnboardingCompleted(context);
    Navigator.pushNamed(context, AppRoutes.deviceReady);
  }

  static void _restartDeviceSetup(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.deviceSelect,
      (_) => false,
    );
  }

  static Future<void> _confirmCancelSetup(BuildContext context) async {
    final endSetup = await showCancelSetupSheet(context);

    if (endSetup != true || !context.mounted) return;

    unawaited(context.read<BleDeviceService>().disconnect());

    _goHome(context);
  }

  // --------------------------------------------------
  // ONBOARDING FEATURE WHEEL
  // --------------------------------------------------

  static void _selectFeature(
    BuildContext context,
    TourFeature current,
    TourFeature next,
  ) {
    if (next == current) return;

    Navigator.pushReplacementNamed(context, _routeFor(next));
  }

  static String _routeFor(TourFeature feature) => switch (feature) {
    TourFeature.detection => AppRoutes.tourDetection,
    TourFeature.analysis => AppRoutes.tourAnalysis,
    TourFeature.statistics => AppRoutes.tourStatistics,
    TourFeature.advice => AppRoutes.tourAdvice,
  };
}
