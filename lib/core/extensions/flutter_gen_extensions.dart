import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:zeely_test/generated/assets.gen.dart';
import 'package:zeely_test/presentation/widgets/svg_icon.dart';

extension AssetGenIcon on AssetGenImage {
  ImageIcon icon({Key? key, AssetBundle? bundle, String? package, double? size, Color? color, String? semanticLabel}) =>
      ImageIcon(
        key: key,
        provider(bundle: bundle, package: package),
        size: size,
        color: color,
        semanticLabel: semanticLabel,
      );
}

extension SvgGenIcon on SvgGenImage {
  SvgIcon icon({
    Key? key,
    AssetBundle? bundle,
    String? package,
    double? size,
    SvgTheme theme = const SvgTheme(),
    Color? color,
    BlendMode colorBlendMode = BlendMode.srcIn,
    List<Shadow>? shadows,
    String? semanticLabel,
  }) => SvgIcon.asset(
    key: key,
    keyName,
    bundle: bundle,
    package: package,
    size: size,
    theme: theme,
    color: color,
    colorBlendMode: colorBlendMode,
    shadows: shadows,
    semanticLabel: semanticLabel,
  );
}
