import 'package:flutter/material.dart';
import 'package:lume/core/localization/app_localizations.dart';

class DeviceSetupAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DeviceSetupAppBar({
    super.key,
    this.title,
    this.showBack = false,
    this.onCancel,
  });

  /// Defaults to the localized "Device setup".
  final String? title;
  final bool showBack;

  /// When null, no Cancel action is shown.
  final VoidCallback? onCancel;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AppBar(
      centerTitle: true,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      leading: showBack
          ? IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
              onPressed: () => Navigator.of(context).maybePop(),
            )
          : null,
      title: Text(
        title ?? l10n.deviceSetupTitle,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
      actions: [
        if (onCancel != null)
          Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: TextButton(onPressed: onCancel, child: Text(l10n.cancel)),
          ),
      ],
    );
  }
}
