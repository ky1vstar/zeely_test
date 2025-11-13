import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgIcon extends StatelessWidget {
  /// Creates an SVG icon.
  ///
  /// The [size] and [color] default to the value given by the current [IconTheme].
  const SvgIcon(
    this.bytesLoader, {
    super.key,
    this.size,
    this.color,
    this.colorBlendMode = BlendMode.srcIn,
    this.shadows,
    this.semanticLabel,
  });

  SvgIcon.asset(
    String assetName, {
    super.key,
    AssetBundle? bundle,
    String? package,
    this.size,
    SvgTheme theme = const SvgTheme(),
    this.color,
    this.colorBlendMode = BlendMode.srcIn,
    this.shadows,
    this.semanticLabel,
  }) : bytesLoader = SvgAssetLoader(
          assetName,
          packageName: package,
          assetBundle: bundle,
          theme: theme,
        );

  /// The [BytesLoader] used to resolve the SVG.
  final BytesLoader? bytesLoader;

  /// The size of the icon in logical pixels.
  ///
  /// Icons occupy a square with width and height equal to size.
  ///
  /// Defaults to the current [IconTheme] size, if any. If there is no
  /// [IconTheme], or it does not specify an explicit size, then it defaults to
  /// 24.0.
  final double? size;

  /// The color to use when drawing the icon.
  ///
  /// Defaults to the current [IconTheme] color, if any. If there is
  /// no [IconTheme], then it defaults to not recolorizing the image.
  ///
  /// The image will be additionally adjusted by the opacity of the current
  /// [IconTheme], if any.
  final Color? color;

  final BlendMode colorBlendMode;

  /// A list of [Shadow]s that will be painted underneath the icon.
  ///
  /// Multiple shadows are supported to replicate lighting from multiple light
  /// sources.
  ///
  /// Shadows must be in the same order for [Icon] to be considered as
  /// equivalent as order produces differing transparency.
  ///
  /// Defaults to the nearest [IconTheme]'s [IconThemeData.shadows].
  final List<Shadow>? shadows;

  /// Semantic label for the icon.
  ///
  /// Announced in accessibility modes (e.g TalkBack/VoiceOver).
  /// This label does not show in the UI.
  ///
  ///  * [SemanticsProperties.label], which is set to [semanticLabel] in the
  ///    underlying	 [Semantics] widget.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final IconThemeData iconTheme = IconTheme.of(context);
    final double? iconSize = size ?? iconTheme.size;
    final List<Shadow>? iconShadows = shadows ?? iconTheme.shadows;

    if (bytesLoader == null) {
      return Semantics(
        label: semanticLabel,
        child: SizedBox(width: iconSize, height: iconSize),
      );
    }

    final double? iconOpacity = iconTheme.opacity;
    Color iconColor = color ?? iconTheme.color!;

    if (iconOpacity != null && iconOpacity != 1.0) {
      iconColor = iconColor.withValues(alpha: iconColor.a * iconOpacity);
    }

    return Semantics(
      label: semanticLabel,
      child: SizedBox.square(
        dimension: iconSize,
        child: Stack(
          fit: StackFit.passthrough,
          children: [
            if (iconShadows != null)
              for (final shadow in iconShadows)
                if (shadow.color.a > 0)
                  // TODO: Add support for spread radius
                  Transform.translate(
                    key: ValueKey(shadow),
                    offset: shadow.offset,
                    child: ImageFiltered(
                      imageFilter: ui.ImageFilter.blur(
                        sigmaX: shadow.blurRadius,
                        sigmaY: shadow.blurRadius,
                        tileMode: TileMode.decal,
                      ),
                      child: SvgPicture(
                        bytesLoader!,
                        width: iconSize,
                        height: iconSize,
                        colorFilter: ColorFilter.mode(shadow.color, BlendMode.srcIn),
                        // fit: BoxFit.scaleDown,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
            SvgPicture(
              key: const ValueKey("icon"),
              bytesLoader!,
              width: iconSize,
              height: iconSize,
              colorFilter: ColorFilter.mode(iconColor, colorBlendMode),
              // fit: BoxFit.scaleDown,
              excludeFromSemantics: true,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties.add(DiagnosticsProperty<BytesLoader>('bytesLoader', bytesLoader, ifNull: '<empty>', showName: false));
    properties.add(DoubleProperty('size', size, defaultValue: null));
    properties.add(ColorProperty('color', color, defaultValue: null));
    properties.add(IterableProperty<Shadow>('shadows', shadows, defaultValue: null));
    properties.add(StringProperty('semanticLabel', semanticLabel, defaultValue: null));
  }
}
