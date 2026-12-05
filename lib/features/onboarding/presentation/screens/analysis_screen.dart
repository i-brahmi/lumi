import 'package:flutter/material.dart';
import 'package:lume/features/onboarding/presentation/models/tour_feature.dart';
import 'package:lume/features/onboarding/widgets/feature_tour_layout.dart';

class AnalysisScreen extends StatelessWidget {
  const AnalysisScreen({
    super.key,
    required this.onFeatureSelected,
    required this.onContinue,
    required this.onSkip,
  });

  final ValueChanged<TourFeature> onFeatureSelected;
  final VoidCallback onContinue;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return FeatureTourLayout(
      feature: TourFeature.analysis,
      onFeatureSelected: onFeatureSelected,
      onContinue: onContinue,
      onSkip: onSkip,
    );
  }
}
