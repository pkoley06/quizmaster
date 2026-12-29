import 'package:flutter/widgets.dart';

import 'app_theme.dart';

/// Text styles from the reference (Inter). Pages use these instead of
/// building ad-hoc styles, so typography stays consistent.
extension AppTextStyles on BuildContext {
  TextStyle get pageTitle => TextStyle(
      fontSize: 26, fontWeight: FontWeight.w800, height: 1.15, color: appColors.text);
  TextStyle get screenTitle => TextStyle(
      fontSize: 24, fontWeight: FontWeight.w800, height: 1.2, color: appColors.text);
  TextStyle get sectionTitle => TextStyle(
      fontSize: 18, fontWeight: FontWeight.w800, color: appColors.text);
  TextStyle get cardTitle => TextStyle(
      fontSize: 16, fontWeight: FontWeight.w800, height: 1.25, color: appColors.text);
  TextStyle get questionText => TextStyle(
      fontSize: 19, fontWeight: FontWeight.w800, height: 1.4, color: appColors.text);
  TextStyle get body => TextStyle(
      fontSize: 14, fontWeight: FontWeight.w500, height: 1.4, color: appColors.text);
  TextStyle get bodyMuted => TextStyle(
      fontSize: 13, fontWeight: FontWeight.w500, height: 1.4, color: appColors.textMuted);
  TextStyle get caption => TextStyle(
      fontSize: 11.5, fontWeight: FontWeight.w600, color: appColors.textSubtle);
  TextStyle get label => TextStyle(
      fontSize: 12, fontWeight: FontWeight.w700, color: appColors.textMuted);
  TextStyle get stat => TextStyle(
      fontSize: 22, fontWeight: FontWeight.w800, color: appColors.text);
}
