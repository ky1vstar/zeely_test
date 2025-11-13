import 'package:flutter/material.dart';
import 'package:zeely_test/core/extensions/context_extensions.dart';
import 'package:zeely_test/core/extensions/flutter_gen_extensions.dart';

const _kToolbarHeight = 42.0;
const _kIconSize = 24.0;
const _kLeadingPadding = 20.0;

class DefaultAppBar extends StatelessWidget implements PreferredSizeWidget {
  const DefaultAppBar({super.key, this.title, this.leading, this.actions, this.automaticallyImplyLeading = true});

  final Widget? title;
  final Widget? leading;
  final List<Widget>? actions;
  final bool automaticallyImplyLeading;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final icons = context.icons;

    final parentRoute = ModalRoute.of(context);
    final canPop = parentRoute?.canPop ?? false;
    var leading = this.leading;
    if (automaticallyImplyLeading && (canPop || (parentRoute?.impliesAppBarDismissal ?? false))) {
      leading = Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.only(left: _kLeadingPadding - (_kToolbarHeight - _kIconSize) / 2),
          child: SizedBox.square(
            dimension: _kToolbarHeight,
            child: IconButton(
              onPressed: () => Navigator.maybePop(context),
              tooltip: MaterialLocalizations.of(context).closeButtonTooltip,
              padding: EdgeInsets.zero,
              icon: icons.back.icon(),
            ),
          ),
        ),
      );
    }

    return AppBar(
      title: title,
      leading: leading,
      actions: actions,
      automaticallyImplyLeading: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: colors.background,
      iconTheme: IconThemeData(size: _kIconSize, color: colors.textPrimary),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(_kToolbarHeight);
}
