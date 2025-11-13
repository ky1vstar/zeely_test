import 'package:flutter/material.dart';

class AppColors extends ThemeExtension<AppColors> {
  const AppColors.light()
    : background = const Color(0xFFFFFFFF),
      mainWhite = const Color(0xFFFFFFFF),
      textPrimary = const Color(0xFF000000),
      tileGradient = const LinearGradient(
        colors: [Color(0x00000000), Color(0xCC000000)],
        stops: [0.5, 1.0],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ),
      grayLight = const Color(0xFFF2F4F6),
      dimmingColor = const Color(0x80000000);

  factory AppColors.of(BuildContext context) => Theme.of(context).extension()!;

  final Color background;
  final Color textPrimary;
  final Color mainWhite;
  final LinearGradient tileGradient;
  final Color grayLight;
  final Color dimmingColor;

  @override
  ThemeExtension<AppColors> copyWith() {
    // TODO: implement copyWith
    return this;
  }

  @override
  ThemeExtension<AppColors> lerp(covariant ThemeExtension<AppColors>? other, double t) {
    // TODO: implement lerp
    return this;
  }
}
