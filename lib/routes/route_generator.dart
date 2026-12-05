import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lume/features/device_setup/cubit/device_scan_cubit.dart';
import 'package:lume/features/device_setup/data/services/ble_device_service.dart';
import 'package:lume/features/device_setup/presentation/models/discovered_device.dart';
import 'package:lume/features/device_setup/screens/cancel_setup_sheet.dart';
import 'package:lume/features/device_setup/screens/connecting_page.dart';
import 'package:lume/features/device_setup/screens/connection_failed_screen.dart';
import 'package:lume/features/device_setup/screens/device_ready_screen.dart';
import 'package:lume/features/device_setup/screens/select_device_screen.dart';
import 'package:lume/features/device_setup/screens/setup_success_screen.dart';
import 'package:lume/features/onboarding/presentation/models/tour_feature.dart';
import 'package:lume/features/onboarding/presentation/screens/advice_screen.dart';
import 'package:lume/features/onboarding/presentation/screens/analysis_screen.dart';
import 'package:lume/features/onboarding/presentation/screens/detection_screen.dart';
import 'package:lume/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:lume/features/onboarding/presentation/screens/statistics_screen.dart';
import 'package:lume/features/onboarding/presentation/screens/welcome_screen.dart';
import 'package:lume/routes/app_routes.dart';

import 'dart:async';

class RouteGenerator {
  RouteGenerator._();

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return _route(
          settings,
          (context) => SplashScreen(
            onFinished: () =>
                Navigator.pushReplacementNamed(context, AppRoutes.welcome),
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
          (context) => DetectionScreen(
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
          (context) => AnalysisScreen(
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
          (context) => StatisticsScreen(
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
          (context) => AdviceScreen(
            onFeatureSelected: (next) =>
                _selectFeature(context, TourFeature.advice, next),
            onFinish: () => _goToDeviceSetup(context),
            onSkip: () => _goToDeviceSetup(context),
          ),
        );

      case AppRoutes.deviceReady:
        return _route(
          settings,
          (context) => DeviceReadyScreen(
            onConnect: () =>
                Navigator.pushNamed(context, AppRoutes.deviceSelect),
            onSetUpLater: () => _goHome(context),
          ),
        );

      case AppRoutes.deviceSelect:
        return _route(
          settings,
          (context) => BlocProvider(
            create: (context) =>
                DeviceScanCubit(context.read<BleDeviceService>())..start(),
            child: SelectDeviceScreen(
              // Replacing the route closes the scan cubit, which stops scanning.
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
        {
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
        }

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

      case AppRoutes.home:
        return _route(
          settings,
          (_) => const Scaffold(body: Center(child: Text('Home'))),
        );

      default:
        return _route(
          settings,
          (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }

  static MaterialPageRoute<dynamic> _route(
    RouteSettings settings,
    WidgetBuilder builder,
  ) => MaterialPageRoute(settings: settings, builder: builder);

  static void _goHome(BuildContext context) {
    Navigator.pushNamedAndRemoveUntil(context, AppRoutes.home, (_) => false);
  }

  static void _goToDeviceSetup(BuildContext context) {
    Navigator.pushNamed(context, AppRoutes.deviceReady);
  }

  static Future<void> _confirmCancelSetup(BuildContext context) async {
    final endSetup = await showCancelSetupSheet(context);
    if (endSetup != true || !context.mounted) return;

    unawaited(context.read<BleDeviceService>().disconnect());
    _goHome(context);
  }

  /// Tapping/dragging the wheel jumps to that feature's screen.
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
