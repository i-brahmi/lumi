import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';
import 'package:lume/features/device_setup/presentation/widgets/device_status_icon.dart';

class PairingCard extends StatelessWidget {
  const PairingCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final l10n = AppLocalizations.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DeviceStatusIcon(
            icon: Icons.bluetooth_rounded,
            color: scheme.primary,
            size: 48,
          ),
          const SizedBox(height: 12),
          Text(
            l10n.connectingPairingTitle,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.connectingPairingHint,
            style: theme.textTheme.bodySmall?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          const PairingDots(),
        ],
      ),
    );
  }
}

class PairingDots extends StatefulWidget {
  const PairingDots({super.key});

  @override
  State<PairingDots> createState() => _PairingDotsState();
}

class _PairingDotsState extends State<PairingDots>
    with SingleTickerProviderStateMixin {
  static const int _count = 3;

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final active = (_controller.value * _count).floor().clamp(
          0,
          _count - 1,
        );

        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(_count, (index) {
            final isActive = index == active;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              width: isActive ? 16 : 6,
              height: 6,
              decoration: BoxDecoration(
                color: isActive
                    ? scheme.primary
                    : scheme.primary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        );
      },
    );
  }
}
