// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'LUMI';

  @override
  String get launchTagline => 'Le compagnon du bien-être de votre bébé';

  @override
  String get welcomeTitle => 'Votre compagnon pour le bien-être de votre bébé';

  @override
  String get welcomeSubtitle =>
      'Suivez facilement sa santé et regardez-le grandir heureux.';

  @override
  String get welcomeCaption => 'Un peu plus de tranquillité d\'esprit.';

  @override
  String get welcomeGetStarted => 'Commencer';

  @override
  String get tourAppBarTitle => 'Premiers pas';

  @override
  String get tourTitle => 'Découvrez nos fonctionnalités';

  @override
  String get tourHint =>
      'Faites glisser la roue ou touchez une fonctionnalité.';

  @override
  String get featureDetectionTitle => 'Détection';

  @override
  String get featureDetectionDescription =>
      'Voyez les signaux que Lumi capte pendant que votre bébé utilise la sucette.';

  @override
  String get featureAnalysisTitle => 'Analyse';

  @override
  String get featureAnalysisDescription =>
      'Consultez l\'activité enregistrée au même endroit.';

  @override
  String get featureStatisticsTitle => 'Statistiques';

  @override
  String get featureStatisticsDescription =>
      'Suivez l\'évolution de l\'activité de votre bébé au fil du temps.';

  @override
  String get featureAdviceTitle => 'Conseils';

  @override
  String get featureAdviceDescription =>
      'Trouvez du contexte pour ce que vous observez dans Lumi.';

  @override
  String get tourContinue => 'Continuer';

  @override
  String get tourSkip => 'Passer la visite';

  @override
  String get tourFinish => 'Terminer la visite';
}
