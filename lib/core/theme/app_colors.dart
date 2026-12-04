import 'package:flutter/material.dart';

/// Lume Design System – Color Tokens
///
/// Built around the Lume brand palette:
/// Night Blue (headers), Lumi Teal (primary elements),
/// Lumi Light Blue (sub-primary), Coral (accent) and ON green.
class AppColors {
  // ─────────────────────────────────────────────────────────────────────────
  // Brand
  // ─────────────────────────────────────────────────────────────────────────

  /// Night Blue – headers & strong emphasis.
  static const Color nightBlue = Color(0xFF2C474D);

  /// Lumi Teal – primary elements (CTAs / active state).
  static const Color primary = Color(0xFF5999A1);

  /// Darker teal for pressed / focused states.
  static const Color primaryDark = Color(0xFF437B83);

  /// Lumi Light Blue – sub-primary, tinted backgrounds & subtle states.
  static const Color primaryLight = Color(0xFFA2C3C7);

  /// Coral – accent color (highlights, badges, attention cues).
  static const Color secondary = Color(0xFFFB918B);

  /// Main button color.
  static const Color primaryButton = Color(0xFF5999A1);

  // ─────────────────────────────────────────────────────────────────────────
  // Surfaces (Light)
  // ─────────────────────────────────────────────────────────────────────────

  static const Color background = Color(0xFFF4F8F8);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFE8F0F1);

  // ─────────────────────────────────────────────────────────────────────────
  // Surfaces (Dark)
  // ─────────────────────────────────────────────────────────────────────────

  static const Color backgroundDark = Color(0xFF111E21);
  static const Color surfaceDark = Color(0xFF1B2F34);
  static const Color surfaceDarkMuted = Color(0xFF2C474D);

  // ─────────────────────────────────────────────────────────────────────────
  // Text
  // ─────────────────────────────────────────────────────────────────────────

  static const Color textPrimary = Color(0xFF2C474D);
  static const Color textSecondary = Color(0xFF5F7A80);
  static const Color textTertiary = Color(0xFF8FA6AB);

  // ─────────────────────────────────────────────────────────────────────────
  // Status
  // ─────────────────────────────────────────────────────────────────────────

  /// ON / success green.
  static const Color success = Color(0xFF5EC981);
  static const Color successLight = Color(0xFFDDF4E6);

  static const Color warning = Color(0xFFF59E0B);
  static const Color warningLight = Color(0xFFFEF3C7);

  static const Color info = Color(0xFF5999A1);
  static const Color infoLight = Color(0xFFE1EEEF);

  static const Color error = Color(0xFFEF4444);
  static const Color errorLight = Color(0xFFFEE2E2);

  // ─────────────────────────────────────────────────────────────────────────
  // Lines / Borders
  // ─────────────────────────────────────────────────────────────────────────

  static const Color border = Color(0xFFDCE7E8);
  static const Color borderDark = Color(0xFF3A5860);

  /// Soft shadow color used across cards & sheets.
  static const Color shadow = Color(0x142C474D);
}

/// Reusable brand gradients used in hero sections, cards & buttons.
class AppGradients {
  static const LinearGradient primary = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF5999A1), Color(0xFFA2C3C7)],
  );

  static const LinearGradient primaryDeep = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2C474D), Color(0xFF5999A1)],
  );

  /// Coral accent gradient.
  static const LinearGradient sunset = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFB918B), Color(0xFFFFB8A8)],
  );

  /// Night Blue gradient for premium / emphasis cards.
  static const LinearGradient royal = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2C474D), Color(0xFF3F6A72)],
  );

  static const LinearGradient subtleLight = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFFFFFF), Color(0xFFF4F8F8)],
  );

  static const LinearGradient subtleDark = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1B2F34), Color(0xFF111E21)],
  );
}

/// Reusable shadow presets giving cards a soft, layered depth.
class AppShadows {
  static List<BoxShadow> sm(Brightness brightness) => [
    BoxShadow(
      color: brightness == Brightness.light
          ? const Color(0x0F2C474D)
          : const Color(0x55000000),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];

  static List<BoxShadow> md(Brightness brightness) => [
    BoxShadow(
      color: brightness == Brightness.light
          ? const Color(0x142C474D)
          : const Color(0x66000000),
      blurRadius: 18,
      spreadRadius: -2,
      offset: const Offset(0, 6),
    ),
  ];

  static List<BoxShadow> lg(Brightness brightness) => [
    BoxShadow(
      color: brightness == Brightness.light
          ? const Color(0x1A2C474D)
          : const Color(0x99000000),
      blurRadius: 28,
      spreadRadius: -4,
      offset: const Offset(0, 14),
    ),
  ];

  /// Glow used for primary CTAs and hero cards.
  static List<BoxShadow> primaryGlow(Color color) => [
    BoxShadow(
      color: color.withValues(alpha: 0.35),
      blurRadius: 24,
      spreadRadius: -4,
      offset: const Offset(0, 10),
    ),
  ];
}
