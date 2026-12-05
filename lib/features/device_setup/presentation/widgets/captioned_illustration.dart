import 'package:flutter/material.dart';

class CaptionedIllustration extends StatelessWidget {
  const CaptionedIllustration({
    super.key,
    required this.imageAsset,
    required this.caption,
    this.imageHeight = 110,
  });

  final String imageAsset;
  final String caption;
  final double imageHeight;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            color: scheme.surfaceContainerHighest,
            padding: const EdgeInsets.all(12),
            child: Image.asset(
              imageAsset,
              height: imageHeight,
              fit: BoxFit.contain,
            ),
          ),
          Container(
            width: double.infinity,
            color: scheme.primaryContainer,
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Text(
              caption,
              textAlign: TextAlign.center,
              style: theme.textTheme.labelSmall?.copyWith(
                color: scheme.onPrimaryContainer,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
