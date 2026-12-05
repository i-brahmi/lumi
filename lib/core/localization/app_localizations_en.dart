// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'LUMI';

  @override
  String get launchTagline => 'Your baby\'s well-being companion';

  @override
  String get welcomeTitle => 'Your companion to your baby\'s well-being';

  @override
  String get welcomeSubtitle =>
      'Easily monitor their health and watch them grow happily.';

  @override
  String get welcomeCaption => 'A little more peace of mind.';

  @override
  String get welcomeGetStarted => 'Get started';

  @override
  String get tourAppBarTitle => 'Getting started';

  @override
  String get tourTitle => 'Discover our features';

  @override
  String get tourHint => 'Drag the wheel or tap a feature.';

  @override
  String get featureDetectionTitle => 'Detection';

  @override
  String get featureDetectionDescription =>
      'See the signals Lumi captures while your baby uses the pacifier.';

  @override
  String get featureAnalysisTitle => 'Analysis';

  @override
  String get featureAnalysisDescription =>
      'Review recorded activity in one place.';

  @override
  String get featureStatisticsTitle => 'Statistics';

  @override
  String get featureStatisticsDescription =>
      'Follow changes in your baby\'s activity over time.';

  @override
  String get featureAdviceTitle => 'Advice';

  @override
  String get featureAdviceDescription =>
      'Find context for what you see in Lumi.';

  @override
  String get tourContinue => 'Continue';

  @override
  String get tourSkip => 'Skip tour';

  @override
  String get tourFinish => 'Finish tour';
}
