import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/features/device_setup/presentation/widgets/setup_buttons.dart';

/// Resolves to `true` when the user ends setup, `false` or `null` otherwise.
Future<bool?> showCancelSetupSheet(BuildContext context) {
  return showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    builder: (_) => const CancelSetupSheet(),
  );
}

class CancelSetupSheet extends StatelessWidget {
  const CancelSetupSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              l10n.cancelSheetTitle,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.cancelSheetMessage,
              style: theme.textTheme.bodySmall?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 20),
            SetupFilledButton(
              label: l10n.cancelSheetKeep,
              onPressed: () => Navigator.of(context).pop(false),
            ),
            const SizedBox(height: 10),
            SetupFilledButton(
              label: l10n.cancelSheetEnd,
              backgroundColor: scheme.secondary,
              foregroundColor: scheme.onSecondary,
              onPressed: () => Navigator.of(context).pop(true),
            ),
          ],
        ),
      ),
    );
  }
}
