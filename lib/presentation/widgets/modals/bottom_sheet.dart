import 'package:flutter/material.dart';
import 'package:zeely_test/core/extensions/context_extensions.dart';
import 'package:zeely_test/core/extensions/flutter_gen_extensions.dart';

const _kContainerMargin = EdgeInsets.all(16);
const _kContainerPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 32);
const _kContainerBorderRadius = BorderRadius.all(Radius.circular(28));
const _kCloseIconDimension = 24.0;
const _kTitleContentSpacing = 20.0;
const _kContentActionsSpacing = 20.0;
const _kActionsSpacing = 12.0;

class AppBottomSheet extends StatelessWidget {
  const AppBottomSheet({super.key, this.title, this.content, this.actions = const []});

  final Widget? title;
  final Widget? content;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final mediaQuery = MediaQuery.of(context);
    final colors = context.colors;
    final textStyles = context.textStyles;
    final buttonStyles = context.buttonStyles;
    final icons = context.icons;

    return Material(
      color: colors.background,
      borderRadius: _kContainerBorderRadius,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Stack(
            fit: StackFit.passthrough,
            clipBehavior: Clip.none,
            children: [
              Padding(
                padding:
                    _kContainerPadding.copyWith(bottom: 0) + const EdgeInsets.only(right: kMinInteractiveDimension),
                child: DefaultTextStyle.merge(
                  style: textStyles.largeTitle.apply(color: colors.textPrimary),
                  child: title ?? const SizedBox(height: _kCloseIconDimension),
                ),
              ),
              Positioned(
                top: _kContainerPadding.top - (kMinInteractiveDimension - _kCloseIconDimension) / 2,
                right: _kContainerPadding.right - (kMinInteractiveDimension - _kCloseIconDimension) / 2,
                child: SizedBox.square(
                  dimension: kMinInteractiveDimension,
                  child: IconButton(
                    iconSize: _kCloseIconDimension,
                    color: colors.textPrimary,
                    onPressed: () => Navigator.maybePop(context),
                    icon: icons.close.icon(),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: _kTitleContentSpacing),
          if (content != null) ...[
            Flexible(
              // Provide padding as safe area
              child: MediaQuery(
                data: mediaQuery.copyWith(padding: _kContainerPadding.copyWith(top: 0, bottom: 0)),
                child: content!,
              ),
            ),
            const SizedBox(height: _kContentActionsSpacing),
          ],
          Padding(
            padding: _kContainerPadding.copyWith(top: 0),
            child: Theme(
              data: theme.copyWith(elevatedButtonTheme: ElevatedButtonThemeData(style: buttonStyles.modalElevated)),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: _kActionsSpacing,
                children: actions,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

Future<T?> showAppBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
  bool isScrollControlled = false,
  bool useRootNavigator = false,
}) {
  final colors = context.colors;

  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: isScrollControlled,
    useRootNavigator: useRootNavigator,
    backgroundColor: Colors.transparent,
    barrierColor: colors.dimmingColor,
    clipBehavior: Clip.none,
    builder: (context) => SafeArea(minimum: _kContainerMargin, child: Builder(builder: builder)),
  );
}
