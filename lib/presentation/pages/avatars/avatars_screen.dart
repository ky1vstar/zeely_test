import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sliver_tools/sliver_tools.dart';
import 'package:zeely_test/core/extensions/context_extensions.dart';
import 'package:zeely_test/core/extensions/flutter_gen_extensions.dart';
import 'package:zeely_test/domain/models/avatars/age_group.dart';
import 'package:zeely_test/domain/models/avatars/avatar_pose.dart';
import 'package:zeely_test/domain/models/avatars/gender.dart';
import 'package:zeely_test/presentation/pages/avatars/avatar_tile.dart';
import 'package:zeely_test/presentation/pages/avatars/controller/avatars_controller.dart';
import 'package:zeely_test/presentation/pages/avatars/filter_button.dart';
import 'package:zeely_test/presentation/pages/avatars/filter_multiselect_sheet.dart';
import 'package:zeely_test/presentation/pages/models/extensions.dart';
import 'package:zeely_test/presentation/widgets/default_app_bar.dart';
import 'package:zeely_test/presentation/widgets/modals/bottom_sheet.dart';

const _kHeaderPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 12);
const _kHeaderVerticalSpacing = 12.0;
const _kFilterHorizontalSpacing = 8.0;
const _kGridSafeAreaPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 12);
const _kGridSpacing = 8.0;
const _kGridAspectRatio = 112 / 152;
const _kMaxGridCrossAxisExtent = 160.0;
const _kGridAnimationDuration = Duration(milliseconds: 150);
const _kNoContentMaxWidth = 252.0;
const _kGenderUiValues = Gender.values;
const _kAgeGroupUiValues = AgeGroup.values;
const _kPoseUiValues = AvatarPose.values;

class AvatarsScreen extends StatefulWidget {
  const AvatarsScreen({super.key});

  @override
  State<AvatarsScreen> createState() => _AvatarsScreenState();
}

class _AvatarsScreenState extends State<AvatarsScreen> {
  final AvatarsController _controller = Get.find();

  Future<void> _onPickGenders() async {
    final filters = await showAppBottomSheet<List<Gender>>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        final strings = context.strings;

        return FilterMultiselectSheet<Gender>(
          title: Text(strings.gender_title),
          options: _kGenderUiValues,
          selectedOptions: _controller.filteredGenders,
          optionTitleBuilder: (option) => Text(option.pickerDisplayName(strings)),
        );
      },
    );

    if (filters != null && mounted) {
      _controller.setFilteredGenders(filters);
    }
  }

  Future<void> _onPickAges() async {
    final filters = await showAppBottomSheet<List<AgeGroup>>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        final strings = context.strings;

        return FilterMultiselectSheet<AgeGroup>(
          title: Text(strings.age_title),
          options: _kAgeGroupUiValues,
          selectedOptions: _controller.filteredAgeGroups,
          optionTitleBuilder: (option) => Text(option.pickerDisplayName(strings)),
          optionSubtitleBuilder: (option) => Text(option.pickerDisplayDescription(strings)),
        );
      },
    );

    if (filters != null && mounted) {
      _controller.setFilteredAgeGroups(filters);
    }
  }

  Future<void> _onPickPoses() async {
    final filters = await showAppBottomSheet<List<AvatarPose>>(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        final strings = context.strings;

        return FilterMultiselectSheet<AvatarPose>(
          title: Text(strings.pose_title),
          options: _kPoseUiValues,
          selectedOptions: _controller.filteredPoses,
          optionTitleBuilder: (option) => Text(option.pickerDisplayName(strings)),
        );
      },
    );

    if (filters != null && mounted) {
      _controller.setFilteredPoses(filters);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const DefaultAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [_buildHeader(), Expanded(child: _buildScrollBody())],
      ),
    );
  }

  Widget _buildHeader() {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final buttonStyles = context.buttonStyles;
    final strings = context.strings;
    final icons = context.icons;

    return SafeArea(
      bottom: false,
      minimum: _kHeaderPadding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: _kHeaderVerticalSpacing,
        children: [
          Text(
            strings.avatars_title,
            style: textStyles.largeTitle.apply(color: colors.textPrimary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Obx(
            () => Wrap(
              spacing: _kFilterHorizontalSpacing,
              runSpacing: _kHeaderVerticalSpacing,
              children: [
                if (_controller.filteredGenders.isNotEmpty ||
                    _controller.filteredAgeGroups.isNotEmpty ||
                    _controller.filteredPoses.isNotEmpty)
                  OutlinedButton(
                    style: buttonStyles.clearFilter,
                    onPressed: _controller.clearAllFilters,
                    child: icons.clear.icon(),
                  ),
                FilterButton(
                  title: Text(strings.gender_title),
                  count: _controller.filteredGenders.length,
                  onPressed: _onPickGenders,
                ),
                FilterButton(
                  title: Text(strings.age_title),
                  count: _controller.filteredAgeGroups.length,
                  onPressed: _onPickAges,
                ),
                FilterButton(
                  title: Text(strings.pose_title),
                  count: _controller.filteredPoses.length,
                  onPressed: _onPickPoses,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScrollBody() {
    return Scrollbar(
      child: CustomScrollView(
        slivers: [
          Obx(
            () => SliverAnimatedSwitcher(
              duration: _kGridAnimationDuration,
              child: KeyedSubtree(
                // TODO: Optimize by using a more specific key
                key: ValueKey(_controller.avatars.length),
                child: _controller.avatars.isEmpty ? _buildNoContentSliver() : _buildBoundAvatarsSliver(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBoundAvatarsSliver() {
    final strings = context.strings;

    return SliverSafeArea(
      top: false,
      minimum: _kGridSafeAreaPadding,
      sliver: SliverGrid.builder(
        itemCount: _controller.avatars.length,
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: _kMaxGridCrossAxisExtent,
          mainAxisSpacing: _kGridSpacing,
          crossAxisSpacing: _kGridSpacing,
          childAspectRatio: _kGridAspectRatio,
        ),
        itemBuilder: (_, index) {
          final avatar = _controller.avatars[index];
          return AvatarTile(
            key: ValueKey(avatar.id),
            posterImage: avatar.posterImage,
            name: Text(avatar.name),
            gender: Text(avatar.gender.displayName(strings)),
            age: Text(avatar.age.toString()),
            onPressed: () {},
          );
        },
      ),
    );
  }

  Widget _buildNoContentSliver() {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final buttonStyles = context.buttonStyles;
    final strings = context.strings;
    final images = context.images;

    return SliverFillRemaining(
      hasScrollBody: false,
      child: SafeArea(
        minimum: _kGridSafeAreaPadding,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: _kNoContentMaxWidth),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Expanded(flex: 164 - 24, child: SizedBox()),
                images.noContent.image(height: 165),
                Text(
                  strings.avatars_noContentTitle,
                  style: textStyles.noContentTitle.apply(color: colors.textPrimary),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                OutlinedButton(
                  style: buttonStyles.noContentClearFilters,
                  onPressed: _controller.clearAllFilters,
                  child: Text(strings.avatars_clearFilters),
                ),
                const Expanded(flex: 164, child: SizedBox()),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
