import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/core/widgets/lumi_shared_widgets.dart';

class SetUpLaterScreen extends StatelessWidget {
  const SetUpLaterScreen({
    super.key,
    required this.onGoHome,
    required this.onRestartSetup,
  });

  final VoidCallback onGoHome;
  final VoidCallback onRestartSetup;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 20),

              Text(l10n.deviceSetup, style: theme.textTheme.titleSmall),

              const Spacer(),

              LumiShared.iconContainer(
                context: context,
                icon: Icons.pause_circle_outline_rounded,
                size: 68,
              ),

              const SizedBox(height: 24),

              Text(
                l10n.setUpLaterTitle,
                textAlign: TextAlign.center,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                l10n.setUpLaterDescription,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  height: 1.5,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.65),
                ),
              ),

              const Spacer(),

              LumiShared.primaryButton(
                context: context,
                label: l10n.goToHome,
                onPressed: onGoHome,
              ),

              const SizedBox(height: 14),

              TextButton(
                onPressed: onRestartSetup,
                child: Text(
                  l10n.restartSetup,
                  style: theme.textTheme.labelLarge,
                ),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
