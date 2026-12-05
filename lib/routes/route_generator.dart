import 'package:flutter/material.dart';
import 'package:lume/routes/app_routes.dart';
import 'package:lume/screens/onboarding/presentation/models/tour_feature.dart';
import 'package:lume/screens/onboarding/presentation/screens/advice_screen.dart';
import 'package:lume/screens/onboarding/presentation/screens/analysis_screen.dart';
import 'package:lume/screens/onboarding/presentation/screens/detection_screen.dart';
import 'package:lume/screens/onboarding/presentation/screens/splash_screen.dart';
import 'package:lume/screens/onboarding/presentation/screens/statistics_screen.dart';
import 'package:lume/screens/onboarding/presentation/screens/welcome_screen.dart';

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
            onSkip: () => _goHome(context),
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
            onSkip: () => _goHome(context),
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
            onSkip: () => _goHome(context),
          ),
        );

      case AppRoutes.tourAdvice:
        return _route(
          settings,
          (context) => AdviceScreen(
            onFeatureSelected: (next) =>
                _selectFeature(context, TourFeature.advice, next),
            onFinish: () => _goHome(context),
            onSkip: () => _goHome(context),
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

  /// Tapping/dragging the wheel jumps to that feature's screen.
  /// Replaces the current route so "back" still returns to the previous step.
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
