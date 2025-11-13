import 'package:flutter/material.dart';
import 'package:zeely_test/generated/app_localizations.dart';
import 'package:zeely_test/generated/assets.gen.dart';
import 'package:zeely_test/presentation/app/theme/button_styles.dart';
import 'package:zeely_test/presentation/app/theme/colors.dart';
import 'package:zeely_test/presentation/app/theme/text_styles.dart';

extension BuildContextExtensions on BuildContext {
  AppLocalizations get strings => AppLocalizations.of(this);

  $AssetsIconsGen get icons => Assets.icons;

  $AssetsImagesGen get images => Assets.images;

  AppColors get colors => AppColors.of(this);

  AppTextStyles get textStyles => AppTextStyles.of(this);

  AppButtonStyles get buttonStyles => AppButtonStyles.of(this);
}
