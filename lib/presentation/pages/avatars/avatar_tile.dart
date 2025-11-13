import 'package:flutter/material.dart';
import 'package:zeely_test/core/extensions/context_extensions.dart';

const _kContentPadding = EdgeInsets.all(8);
const _kTitleSubtitleSpacing = 1.5;
const _kSubtitleSpacing = 4.0;
const _kSubtitleOpacity = 0.8;
const _kSubtitlePadding = EdgeInsets.zero;
const _kBorderRadius = BorderRadius.all(Radius.circular(8));

class AvatarTile extends StatelessWidget {
  const AvatarTile({
    super.key,
    required this.posterImage,
    required this.name,
    required this.gender,
    required this.age,
    required this.onPressed,
  });

  final ImageProvider posterImage;
  final Widget name;
  final Widget gender;
  final Widget age;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return DecoratedBox(
      decoration: BoxDecoration(
        image: DecorationImage(image: posterImage, fit: BoxFit.cover),
        // borderRadius: _kBorderRadius,
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(gradient: colors.tileGradient, borderRadius: _kBorderRadius),
        child: Material(
          color: Colors.transparent,
          borderRadius: _kBorderRadius,
          child: InkWell(
            onTap: onPressed,
            borderRadius: _kBorderRadius,
            child: Padding(
              padding: _kContentPadding,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: _kTitleSubtitleSpacing,
                children: [
                  DefaultTextStyle.merge(
                    style: textStyles.tileTitle.apply(color: colors.mainWhite),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    child: name,
                  ),
                  Padding(
                    padding: _kSubtitlePadding,
                    child: Opacity(
                      opacity: _kSubtitleOpacity,
                      child: DefaultTextStyle.merge(
                        style: textStyles.tileSubtitle.apply(color: colors.mainWhite),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        child: Row(
                          spacing: _kSubtitleSpacing,
                          children: [
                            Flexible(child: gender),
                            Container(
                              width: 1,
                              height: 1,
                              decoration: BoxDecoration(shape: BoxShape.circle, color: colors.mainWhite),
                            ),
                            age,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
