import 'package:lume/constants/app_assets.dart';
import 'package:lume/core/localization/app_localizations.dart';

enum TourFeature {
  detection(Assets.iconDetection),
  analysis(Assets.iconAnalysis),
  statistics(Assets.iconStatistics),
  advice(Assets.iconAdvice);

  const TourFeature(this.iconAsset);

  final String iconAsset;

  String title(AppLocalizations l10n) => switch (this) {
    TourFeature.detection => l10n.featureDetectionTitle,
    TourFeature.analysis => l10n.featureAnalysisTitle,
    TourFeature.statistics => l10n.featureStatisticsTitle,
    TourFeature.advice => l10n.featureAdviceTitle,
  };

  String description(AppLocalizations l10n) => switch (this) {
    TourFeature.detection => l10n.featureDetectionDescription,
    TourFeature.analysis => l10n.featureAnalysisDescription,
    TourFeature.statistics => l10n.featureStatisticsDescription,
    TourFeature.advice => l10n.featureAdviceDescription,
  };
}
