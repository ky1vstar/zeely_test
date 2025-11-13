// dart format width=120

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart' as _svg;
import 'package:vector_graphics/vector_graphics.dart' as _vg;

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/back.svg
  SvgGenImage get back => const SvgGenImage('assets/icons/back.svg');

  /// File path: assets/icons/checkbox.svg
  SvgGenImage get checkbox => const SvgGenImage('assets/icons/checkbox.svg');

  /// File path: assets/icons/checkbox_filled.svg
  SvgGenImage get checkboxFilled => const SvgGenImage('assets/icons/checkbox_filled.svg');

  /// File path: assets/icons/chevron_down.svg
  SvgGenImage get chevronDown => const SvgGenImage('assets/icons/chevron_down.svg');

  /// File path: assets/icons/clear.svg
  SvgGenImage get clear => const SvgGenImage('assets/icons/clear.svg');

  /// File path: assets/icons/close.svg
  SvgGenImage get close => const SvgGenImage('assets/icons/close.svg');

  /// List of all assets
  List<SvgGenImage> get values => [back, checkbox, checkboxFilled, chevronDown, clear, close];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// Directory path: assets/images/avatars
  $AssetsImagesAvatarsGen get avatars => const $AssetsImagesAvatarsGen();

  /// File path: assets/images/no_content.png
  AssetGenImage get noContent => const AssetGenImage('assets/images/no_content.png');

  /// File path: assets/images/start_logo.png
  AssetGenImage get startLogo => const AssetGenImage('assets/images/start_logo.png');

  /// List of all assets
  List<AssetGenImage> get values => [noContent, startLogo];
}

class $AssetsImagesAvatarsGen {
  const $AssetsImagesAvatarsGen();

  /// Directory path: assets/images/avatars/female
  $AssetsImagesAvatarsFemaleGen get female => const $AssetsImagesAvatarsFemaleGen();

  /// Directory path: assets/images/avatars/male
  $AssetsImagesAvatarsMaleGen get male => const $AssetsImagesAvatarsMaleGen();
}

class $AssetsImagesAvatarsFemaleGen {
  const $AssetsImagesAvatarsFemaleGen();

  /// File path: assets/images/avatars/female/female_1.png
  AssetGenImage get female1 => const AssetGenImage('assets/images/avatars/female/female_1.png');

  /// File path: assets/images/avatars/female/female_2.png
  AssetGenImage get female2 => const AssetGenImage('assets/images/avatars/female/female_2.png');

  /// File path: assets/images/avatars/female/female_3.png
  AssetGenImage get female3 => const AssetGenImage('assets/images/avatars/female/female_3.png');

  /// File path: assets/images/avatars/female/female_4.png
  AssetGenImage get female4 => const AssetGenImage('assets/images/avatars/female/female_4.png');

  /// File path: assets/images/avatars/female/female_5.png
  AssetGenImage get female5 => const AssetGenImage('assets/images/avatars/female/female_5.png');

  /// List of all assets
  List<AssetGenImage> get values => [female1, female2, female3, female4, female5];
}

class $AssetsImagesAvatarsMaleGen {
  const $AssetsImagesAvatarsMaleGen();

  /// File path: assets/images/avatars/male/male_1.png
  AssetGenImage get male1 => const AssetGenImage('assets/images/avatars/male/male_1.png');

  /// File path: assets/images/avatars/male/male_2.png
  AssetGenImage get male2 => const AssetGenImage('assets/images/avatars/male/male_2.png');

  /// File path: assets/images/avatars/male/male_3.png
  AssetGenImage get male3 => const AssetGenImage('assets/images/avatars/male/male_3.png');

  /// List of all assets
  List<AssetGenImage> get values => [male1, male2, male3];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName, {this.size, this.flavors = const {}, this.animation});

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({required this.isAnimation, required this.duration, required this.frames});

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

class SvgGenImage {
  const SvgGenImage(this._assetName, {this.size, this.flavors = const {}}) : _isVecFormat = false;

  const SvgGenImage.vec(this._assetName, {this.size, this.flavors = const {}}) : _isVecFormat = true;

  final String _assetName;
  final Size? size;
  final Set<String> flavors;
  final bool _isVecFormat;

  _svg.SvgPicture svg({
    Key? key,
    bool matchTextDirection = false,
    AssetBundle? bundle,
    String? package,
    double? width,
    double? height,
    BoxFit fit = BoxFit.contain,
    AlignmentGeometry alignment = Alignment.center,
    bool allowDrawingOutsideViewBox = false,
    WidgetBuilder? placeholderBuilder,
    String? semanticsLabel,
    bool excludeFromSemantics = false,
    _svg.SvgTheme? theme,
    _svg.ColorMapper? colorMapper,
    ColorFilter? colorFilter,
    Clip clipBehavior = Clip.hardEdge,
    @deprecated Color? color,
    @deprecated BlendMode colorBlendMode = BlendMode.srcIn,
    @deprecated bool cacheColorFilter = false,
  }) {
    final _svg.BytesLoader loader;
    if (_isVecFormat) {
      loader = _vg.AssetBytesLoader(_assetName, assetBundle: bundle, packageName: package);
    } else {
      loader = _svg.SvgAssetLoader(
        _assetName,
        assetBundle: bundle,
        packageName: package,
        theme: theme,
        colorMapper: colorMapper,
      );
    }
    return _svg.SvgPicture(
      loader,
      key: key,
      matchTextDirection: matchTextDirection,
      width: width,
      height: height,
      fit: fit,
      alignment: alignment,
      allowDrawingOutsideViewBox: allowDrawingOutsideViewBox,
      placeholderBuilder: placeholderBuilder,
      semanticsLabel: semanticsLabel,
      excludeFromSemantics: excludeFromSemantics,
      colorFilter: colorFilter ?? (color == null ? null : ColorFilter.mode(color, colorBlendMode)),
      clipBehavior: clipBehavior,
      cacheColorFilter: cacheColorFilter,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
