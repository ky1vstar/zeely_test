import 'package:flutter/material.dart';
import 'package:zeely_test/presentation/app/theme/colors.dart';
import 'package:zeely_test/presentation/app/theme/text_styles.dart';

class AppButtonStyles extends ThemeExtension<AppButtonStyles> {
  AppButtonStyles({required AppColors colors, required AppTextStyles textStyles})
    : filter = OutlinedButton.styleFrom(
        iconColor: colors.textPrimary,
        iconSize: 12,
        foregroundColor: colors.textPrimary,
        textStyle: textStyles.filterButton,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        minimumSize: const Size(36, 36),
        side: BorderSide(color: colors.grayLight),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
        visualDensity: VisualDensity.standard,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
      clearFilter = OutlinedButton.styleFrom(
        iconColor: colors.textPrimary,
        iconSize: 24,
        foregroundColor: colors.textPrimary,
        textStyle: textStyles.filterButton,
        padding: const EdgeInsets.all(6),
        minimumSize: const Size(36, 36),
        side: BorderSide(color: colors.grayLight),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(8))),
        visualDensity: VisualDensity.standard,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
      noContentClearFilters = OutlinedButton.styleFrom(
        backgroundColor: colors.mainWhite,
        foregroundColor: colors.textPrimary,
        textStyle: textStyles.noContentFilterButton,
        padding: const EdgeInsets.fromLTRB(35, 21, 35, 19),
        minimumSize: const Size(62, 62),
        side: BorderSide(color: colors.grayLight),
        shape: const StadiumBorder(),
        visualDensity: VisualDensity.standard,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        elevation: 0,
        shadowColor: Colors.transparent,
      ),
      modalElevated = ElevatedButton.styleFrom(
        shape: const StadiumBorder(),
        visualDensity: VisualDensity.standard,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        elevation: 0,
        shadowColor: Colors.transparent,
        overlayColor: Colors.transparent,
      ).copyWith(
        backgroundColor: WidgetStateProperty.fromMap({
          WidgetState.pressed: colors.textPrimary.withValues(alpha: 0.85),
          WidgetState.any: colors.textPrimary,
        }),
        foregroundColor: WidgetStateProperty.fromMap({
          WidgetState.pressed: colors.mainWhite.withValues(alpha: 0.85),
          WidgetState.any: colors.mainWhite,
        }),
        textStyle: WidgetStateProperty.fromMap({
          WidgetState.pressed: textStyles.modalElevatedButton.apply(fontSizeFactor: 0.95),
          WidgetState.any: textStyles.modalElevatedButton,
        }),
        minimumSize: WidgetStateProperty.fromMap({
          WidgetState.pressed: const Size.square(62) * 0.95,
          WidgetState.any: const Size.square(62),
        }),
      );

  factory AppButtonStyles.of(BuildContext context) => Theme.of(context).extension()!;

  final ButtonStyle filter;
  final ButtonStyle clearFilter;
  final ButtonStyle noContentClearFilters;
  final ButtonStyle modalElevated;

  @override
  ThemeExtension<AppButtonStyles> copyWith() {
    // TODO: implement copyWith
    return this;
  }

  @override
  ThemeExtension<AppButtonStyles> lerp(covariant ThemeExtension<AppButtonStyles>? other, double t) {
    // TODO: implement lerp
    return this;
  }
}
