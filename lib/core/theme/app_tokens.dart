import 'package:flutter/material.dart';

/// Design tokens derived from the reference prototype. Every colour, radius,
/// spacing step and shadow used by the UI is defined here (or in
/// [AppColors], which holds the light/dark palettes) and nowhere else.

/// Spacing scale (logical pixels).
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  /// Horizontal screen padding used by every page.
  static const double page = 20;
}

/// Corner radii.
class AppRadius {
  static const double sm = 12; // letter boxes, small tiles
  static const double md = 16; // buttons, option tiles, count tiles
  static const double lg = 20; // cards
  static const double xl = 24; // big cards, dialogs' inner blocks
  static const double xxl = 28; // hero, dialog, result card
  static const double pill = 999;
}

/// Brand colours that do not change between themes.
class AppBrand {
  static const indigo = Color(0xFF4F46E5);
  static const violet = Color(0xFF7C3AED);
  static const emerald = Color(0xFF10B981);
  static const emeraldDeep = Color(0xFF059669);
  static const amber = Color(0xFFF59E0B);
  static const rose = Color(0xFFE11D48);
}

/// Semantic palette. Light and dark are separate instances so widgets never
/// check the brightness themselves.
@immutable
class AppColors extends ThemeExtension<AppColors> {
  const AppColors({
    required this.brightness,
    required this.background,
    required this.card,
    required this.cardAlt,
    required this.border,
    required this.text,
    required this.textMuted,
    required this.textSubtle,
    required this.brand,
    required this.brandSoft,
    required this.onBrandSoft,
    required this.gradientStart,
    required this.gradientEnd,
    required this.success,
    required this.onSuccess,
    required this.successContainer,
    required this.successBorder,
    required this.danger,
    required this.onDanger,
    required this.dangerContainer,
    required this.dangerBorder,
    required this.warning,
    required this.onWarning,
    required this.warningContainer,
    required this.warningBorder,
    required this.scrim,
    required this.shadow,
  });

  final Brightness brightness;
  final Color background, card, cardAlt, border;
  final Color text, textMuted, textSubtle;
  final Color brand, brandSoft, onBrandSoft;
  final Color gradientStart, gradientEnd;
  final Color success, onSuccess, successContainer, successBorder;
  final Color danger, onDanger, dangerContainer, dangerBorder;
  final Color warning, onWarning, warningContainer, warningBorder;
  final Color scrim, shadow;

  bool get isDark => brightness == Brightness.dark;

  /// Indigo → violet, used for buttons, hero, progress and icon tiles.
  /// Directional so it flips in right-to-left layouts.
  LinearGradient get gradient => LinearGradient(
        begin: AlignmentDirectional.centerStart,
        end: AlignmentDirectional.centerEnd,
        colors: [gradientStart, gradientEnd],
      );

  LinearGradient get heroGradient => LinearGradient(
        begin: AlignmentDirectional.topStart,
        end: AlignmentDirectional.bottomEnd,
        colors: [gradientStart, gradientEnd],
      );

  /// Emerald tile gradient (General Knowledge in the mock).
  LinearGradient get emeraldGradient => const LinearGradient(
        begin: AlignmentDirectional.topStart,
        end: AlignmentDirectional.bottomEnd,
        colors: [Color(0xFF10B981), Color(0xFF059669)],
      );

  LinearGradient get amberGradient => const LinearGradient(
        begin: AlignmentDirectional.topStart,
        end: AlignmentDirectional.bottomEnd,
        colors: [Color(0xFFFBBF24), Color(0xFFD97706)],
      );

  /// Soft card shadow.
  List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: shadow.withValues(alpha: isDark ? .35 : .05),
          blurRadius: 14,
          offset: const Offset(0, 4),
        ),
      ];

  /// Coloured glow under primary buttons / the Quick FAB.
  List<BoxShadow> get brandShadow => [
        BoxShadow(
          color: gradientStart.withValues(alpha: isDark ? .35 : .30),
          blurRadius: 16,
          offset: const Offset(0, 6),
        ),
      ];

  static const light = AppColors(
    brightness: Brightness.light,
    background: Color(0xFFF8FAFC),
    card: Color(0xFFFFFFFF),
    cardAlt: Color(0xFFF1F5F9),
    border: Color(0xFFE2E8F0),
    text: Color(0xFF0F172A),
    textMuted: Color(0xFF64748B),
    textSubtle: Color(0xFF94A3B8),
    brand: AppBrand.indigo,
    brandSoft: Color(0xFFEEF2FF),
    onBrandSoft: AppBrand.indigo,
    gradientStart: AppBrand.indigo,
    gradientEnd: AppBrand.violet,
    success: AppBrand.emeraldDeep,
    onSuccess: Color(0xFF047857),
    successContainer: Color(0xFFECFDF5),
    successBorder: Color(0xFFA7F3D0),
    danger: AppBrand.rose,
    onDanger: Color(0xFFBE123C),
    dangerContainer: Color(0xFFFFF1F2),
    dangerBorder: Color(0xFFFECDD3),
    warning: Color(0xFFD97706),
    onWarning: Color(0xFFB45309),
    warningContainer: Color(0xFFFFFBEB),
    warningBorder: Color(0xFFFDE68A),
    scrim: Color(0xFF0F172A),
    shadow: Color(0xFF0F172A),
  );

  static const dark = AppColors(
    brightness: Brightness.dark,
    background: Color(0xFF0B1120),
    card: Color(0xFF151E32),
    cardAlt: Color(0xFF1E293B),
    border: Color(0xFF2B3750),
    text: Color(0xFFF1F5F9),
    textMuted: Color(0xFF94A3B8),
    textSubtle: Color(0xFF64748B),
    brand: Color(0xFF818CF8),
    brandSoft: Color(0xFF232A57),
    onBrandSoft: Color(0xFFA5B4FC),
    gradientStart: Color(0xFF5B52F0),
    gradientEnd: Color(0xFF8B4BF0),
    success: Color(0xFF34D399),
    onSuccess: Color(0xFF6EE7B7),
    successContainer: Color(0xFF0C2E27),
    successBorder: Color(0xFF14624F),
    danger: Color(0xFFFB7185),
    onDanger: Color(0xFFFDA4AF),
    dangerContainer: Color(0xFF3A1522),
    dangerBorder: Color(0xFF7A2640),
    warning: Color(0xFFFBBF24),
    onWarning: Color(0xFFFCD34D),
    warningContainer: Color(0xFF33260C),
    warningBorder: Color(0xFF6B4E12),
    scrim: Color(0xFF000000),
    shadow: Color(0xFF000000),
  );

  @override
  AppColors copyWith() => this;

  @override
  AppColors lerp(AppColors? other, double t) => t < .5 ? this : (other ?? this);
}
