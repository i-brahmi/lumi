import 'package:flutter/material.dart';
import 'package:lume/features/onboarding/presentation/models/tour_feature.dart';
import 'package:lume/features/onboarding/widgets/feature_tour_layout.dart';

class AdviceScreen extends StatelessWidget {
  const AdviceScreen({
    super.key,
    required this.onFeatureSelected,
    required this.onFinish,
    required this.onSkip,
  });

  final ValueChanged<TourFeature> onFeatureSelected;
  final VoidCallback onFinish;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return FeatureTourLayout(
      feature: TourFeature.advice,
      isLast: true,
      onFeatureSelected: onFeatureSelected,
      onContinue: onFinish,
      onSkip: onSkip,
    );
  }
}
