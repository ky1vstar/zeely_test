import 'package:flutter/material.dart';
import 'package:zeely_test/core/extensions/context_extensions.dart';
import 'package:zeely_test/presentation/widgets/modals/bottom_sheet.dart';

const _kOptionPadding = EdgeInsets.symmetric(vertical: 12);
const _kOptionTitleSubtitleSpacing = 5.0;
const _kOptionHorizontalSpacing = 12.0;
const _kCheckboxSize = 18.0;
const _kAnimationDuration = Duration(milliseconds: 200);

/// Pops `List<T>` via Navigator
class FilterMultiselectSheet<T> extends StatefulWidget {
  const FilterMultiselectSheet({
    super.key,
    required this.title,
    required this.options,
    required this.selectedOptions,
    required this.optionTitleBuilder,
    this.optionSubtitleBuilder,
  });

  final Widget title;
  final List<T> options;
  final Iterable<T> selectedOptions;
  final Widget Function(T option) optionTitleBuilder;
  final Widget Function(T option)? optionSubtitleBuilder;

  @override
  State<StatefulWidget> createState() => _FilterMultiselectSheetState<T>();
}

class _FilterMultiselectSheetState<T> extends State<FilterMultiselectSheet<T>> {
  late final Set<T> _selectedOptions;

  @override
  void initState() {
    super.initState();
    _selectedOptions = widget.selectedOptions.toSet();
  }

  void _onOptionTap(T option) {
    setState(() {
      if (_selectedOptions.contains(option)) {
        _selectedOptions.remove(option);
      } else {
        _selectedOptions.add(option);
      }
    });
  }

  void _onSaveTap() {
    Navigator.of(context).pop(_selectedOptions.toList(growable: false));
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;

    return AppBottomSheet(
      title: widget.title,
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final option in widget.options)
              _FilterMultiselectTile(
                title: widget.optionTitleBuilder(option),
                subtitle: widget.optionSubtitleBuilder?.call(option),
                selected: _selectedOptions.contains(option),
                onTap: () => _onOptionTap(option),
              ),
          ],
        ),
      ),
      actions: [ElevatedButton(onPressed: _onSaveTap, child: Text(strings.saveAction))],
    );
  }
}

class _FilterMultiselectTile extends StatelessWidget {
  const _FilterMultiselectTile({
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final Widget title;
  final Widget? subtitle;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;
    final icons = context.icons;

    return InkWell(
      onTap: onTap,
      child: SafeArea(
        minimum: _kOptionPadding,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: _kOptionHorizontalSpacing,
          children: [
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: _kOptionTitleSubtitleSpacing,
                children: [
                  DefaultTextStyle.merge(
                    style: textStyles.filterOptionTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    child: title,
                  ),
                  if (subtitle != null)
                    DefaultTextStyle.merge(
                      style: textStyles.filterOptionSubtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      child: subtitle!,
                    ),
                ],
              ),
            ),
            AnimatedSwitcher(
              duration: _kAnimationDuration,
              child:
                  selected
                      ? icons.checkboxFilled.svg(key: ValueKey(selected), width: _kCheckboxSize, height: _kCheckboxSize)
                      : icons.checkbox.svg(key: ValueKey(selected), width: _kCheckboxSize, height: _kCheckboxSize),
            ),
          ],
        ),
      ),
    );
  }
}
