import 'package:flutter/material.dart';

import 'app_tokens.dart';

export 'app_tokens.dart';

extension AppThemeContext on BuildContext {
  ColorScheme get scheme => Theme.of(this).colorScheme;
  TextTheme get text => Theme.of(this).textTheme;
  AppColors get appColors => Theme.of(this).extension<AppColors>()!;
}

/// Builds the light and dark [ThemeData] from the tokens in `app_tokens.dart`.
class AppTheme {
  static const fontFamily = 'Inter';

  static ThemeData light() => _build(AppColors.light);
  static ThemeData dark() => _build(AppColors.dark);

  static ThemeData _build(AppColors c) {
    final scheme = ColorScheme(
      brightness: c.brightness,
      primary: c.brand,
      onPrimary: Colors.white,
      primaryContainer: c.brandSoft,
      onPrimaryContainer: c.onBrandSoft,
      secondary: AppBrand.violet,
      onSecondary: Colors.white,
      secondaryContainer: c.brandSoft,
      onSecondaryContainer: c.onBrandSoft,
      tertiary: AppBrand.emeraldDeep,
      onTertiary: Colors.white,
      error: c.danger,
      onError: Colors.white,
      errorContainer: c.dangerContainer,
      onErrorContainer: c.onDanger,
      surface: c.background,
      onSurface: c.text,
      onSurfaceVariant: c.textMuted,
      surfaceContainerLowest: c.card,
      surfaceContainerLow: c.card,
      surfaceContainer: c.card,
      surfaceContainerHigh: c.cardAlt,
      surfaceContainerHighest: c.cardAlt,
      outline: c.textSubtle,
      outlineVariant: c.border,
      shadow: c.shadow,
      scrim: c.scrim,
    );

    final base = ThemeData(
      useMaterial3: true,
      brightness: c.brightness,
      fontFamily: fontFamily,
      colorScheme: scheme,
    );

    return base.copyWith(
      scaffoldBackgroundColor: c.background,
      extensions: [c],
      splashFactory: InkRipple.splashFactory,
      textTheme: base.textTheme.apply(
        fontFamily: fontFamily,
        bodyColor: c.text,
        displayColor: c.text,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: c.background,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      ),
      dividerTheme: DividerThemeData(color: c.border, space: 1, thickness: 1),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: c.brand,
        linearTrackColor: c.border,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.light.text,
        contentTextStyle: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w700, fontFamily: fontFamily),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.md)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: c.card,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xxl))),
      ),
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
            color: c.text, borderRadius: BorderRadius.circular(AppRadius.sm)),
        textStyle: TextStyle(color: c.background, fontFamily: fontFamily),
      ),
    );
  }
}
