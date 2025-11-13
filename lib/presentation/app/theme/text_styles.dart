import 'package:flutter/material.dart';
import 'package:zeely_test/generated/fonts.gen.dart';

const _kRegularWeight = FontWeight.w400;
const _kDemiboldWeight = FontWeight.w600;
const _kBoldWeight = FontWeight.w700;

class AppTextStyles extends ThemeExtension<AppTextStyles> {
  factory AppTextStyles.of(BuildContext context) => Theme.of(context).extension()!;

  const AppTextStyles.standard()
    : largeTitle = const TextStyle(
        fontFamily: FontFamily.italianPlateNo2Expanded,
        fontWeight: _kBoldWeight,
        fontSize: 26,
        height: 1.2,
        letterSpacing: 0,
      ),
      tileTitle = const TextStyle(
        fontFamily: FontFamily.italianPlateNo2Expanded,
        fontWeight: _kDemiboldWeight,
        fontSize: 14,
        height: 1.2,
        letterSpacing: 0,
      ),
      tileSubtitle = const TextStyle(
        fontFamily: FontFamily.italianPlateNo2Expanded,
        fontWeight: _kRegularWeight,
        fontSize: 10,
        // Auto
        height: 1,
        letterSpacing: 0,
      ),
      filterButton = const TextStyle(
        fontFamily: FontFamily.italianPlateNo2Expanded,
        fontWeight: _kDemiboldWeight,
        fontSize: 12,
        // Auto
        height: 1,
        letterSpacing: 0,
      ),
      noContentFilterButton = const TextStyle(
        fontFamily: FontFamily.italianPlateNo2Expanded,
        fontWeight: _kDemiboldWeight,
        fontSize: 16,
        height: 1.35,
        letterSpacing: 0,
      ),
      modalElevatedButton = const TextStyle(
        fontFamily: FontFamily.italianPlateNo2Expanded,
        fontWeight: _kDemiboldWeight,
        fontSize: 16,
        // Auto
        height: 1,
        letterSpacing: 0,
      ),
      filterOptionTitle = const TextStyle(
        fontFamily: FontFamily.italianPlateNo2Expanded,
        fontWeight: _kDemiboldWeight,
        fontSize: 14,
        height: 1.1,
        letterSpacing: 0,
      ),
      filterOptionSubtitle = const TextStyle(
        fontFamily: FontFamily.italianPlateNo2Expanded,
        fontWeight: _kRegularWeight,
        fontSize: 14,
        height: 1.4,
        letterSpacing: 0,
      ),
      filterBadge = const TextStyle(
        fontFamily: FontFamily.italianPlateNo2Expanded,
        fontWeight: _kBoldWeight,
        fontSize: 12,
        height: 1.4,
        letterSpacing: 0,
      ),
      noContentTitle = const TextStyle(
        fontFamily: FontFamily.italianPlateNo2Expanded,
        fontWeight: _kBoldWeight,
        fontSize: 22,
        height: 1.2,
        letterSpacing: 0,
      );

  final TextStyle largeTitle;
  final TextStyle tileTitle;
  final TextStyle tileSubtitle;
  final TextStyle filterButton;
  final TextStyle noContentFilterButton;
  final TextStyle modalElevatedButton;
  final TextStyle filterOptionTitle;
  final TextStyle filterOptionSubtitle;
  final TextStyle filterBadge;
  final TextStyle noContentTitle;

  @override
  ThemeExtension<AppTextStyles> copyWith() {
    // TODO: implement copyWith
    return this;
  }

  @override
  ThemeExtension<AppTextStyles> lerp(covariant ThemeExtension<AppTextStyles>? other, double t) {
    // TODO: implement lerp
    return this;
  }
}
