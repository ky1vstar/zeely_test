// ignore_for_file: avoid_classes_with_only_static_members

import 'package:flutter/material.dart';
import 'package:zeely_test/presentation/app/theme/button_styles.dart';
import 'package:zeely_test/presentation/app/theme/colors.dart';
import 'package:zeely_test/presentation/app/theme/text_styles.dart';

class AppTheme {
  static ThemeData get light {
    const colors = AppColors.light();
    const textStyles = AppTextStyles.standard();
    final buttonStyles = AppButtonStyles(colors: colors, textStyles: textStyles);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: colors.background,
      extensions: [colors, textStyles, buttonStyles],
    );
  }
}
