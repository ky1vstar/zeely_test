import 'package:flutter/material.dart';
import 'package:zeely_test/core/extensions/context_extensions.dart';
import 'package:zeely_test/core/extensions/flutter_gen_extensions.dart';

const _kCountBadgeSize = Size(16, 16);

class FilterButton extends StatelessWidget {
  const FilterButton({super.key, required this.title, required this.count, required this.onPressed});

  final Widget title;
  final int count;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final buttonStyles = context.buttonStyles;
    final icons = context.icons;

    return OutlinedButton(
      style: buttonStyles.filter,
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          Flexible(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                Flexible(child: title),
                if (count > 0)
                  Container(
                    width: _kCountBadgeSize.width,
                    height: _kCountBadgeSize.height,
                    decoration: BoxDecoration(color: colors.textPrimary, shape: BoxShape.circle),
                    child: Center(
                      child: Baseline(
                        baseline: 10,
                        baselineType: TextBaseline.alphabetic,
                        child: Text(count.toString(), style: textStyles.filterBadge.apply(color: colors.mainWhite)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          icons.chevronDown.icon(),
        ],
      ),
    );
  }
}
