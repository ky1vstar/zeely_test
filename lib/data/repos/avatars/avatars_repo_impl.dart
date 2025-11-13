import 'dart:math' as math;

import 'package:zeely_test/core/extensions/list_extensions.dart';
import 'package:zeely_test/domain/models/avatars/age_group.dart';
import 'package:zeely_test/domain/models/avatars/avatar.dart';
import 'package:zeely_test/domain/models/avatars/avatar_pose.dart';
import 'package:zeely_test/domain/models/avatars/gender.dart';
import 'package:zeely_test/domain/repos/avatars_repo.dart';
import 'package:zeely_test/generated/assets.gen.dart';

const _kNumberOfAvatars = 100;
final _kMaleAvatarPosters = Assets.images.avatars.male.values.map((e) => e.path).toList();
final _kFemaleAvatarPosters = Assets.images.avatars.female.values.map((e) => e.path).toList();
const _kMaleAvatarNames = ["Liam", "Noah", "Ethan", "Oliver", "Mason", "Logan", "Lucas", "Caleb", "Henry", "Jack"];
const _kFemaleAvatarNames = ["Emma", "Olivia", "Ava", "Sophia", "Isabella", "Mia", "Amelia", "Harper", "Ella", "Grace"];
const _kMinAge = 18;
const _kMaxAge = 64; // So we can trigger empty state

class AvatarsRepoImpl implements AvatarsRepo {
  AvatarsRepoImpl()
    : _allAvatars =
          // TODO: Move avatar generation to a data source
          (() {
            final random = math.Random();
            return List<AvatarModel>.generate(_kNumberOfAvatars, (index) {
              final gender = Gender.values.randomElement(random);

              return AvatarModel(
                id: AvatarId(rawValue: index),
                name: switch (gender) {
                  Gender.male => _kMaleAvatarNames.randomElement(random),
                  Gender.female => _kFemaleAvatarNames.randomElement(random),
                },
                posterAssetName: switch (gender) {
                  Gender.male => _kMaleAvatarPosters.randomElement(random),
                  Gender.female => _kFemaleAvatarPosters.randomElement(random),
                },
                gender: gender,
                age: _kMinAge + random.nextInt(_kMaxAge - _kMinAge + 1),
                pose: AvatarPose.values.randomElement(random),
              );
            });
          })();

  final List<AvatarModel> _allAvatars;

  @override
  List<AvatarModel> getAvatars({
    Set<Gender> filteredGenders = const {},
    Set<AgeGroup> filteredAgeGroups = const {},
    Set<AvatarPose> filteredPoses = const {},
  }) {
    return _allAvatars
        .where((avatar) {
          if (filteredGenders.isNotEmpty && !filteredGenders.contains(avatar.gender)) {
            return false;
          }
          if (filteredAgeGroups.isNotEmpty) {
            final avatarAgeGroup = AgeGroup.fromAge(avatar.age);
            if (!filteredAgeGroups.contains(avatarAgeGroup)) {
              return false;
            }
          }
          if (filteredPoses.isNotEmpty && !filteredPoses.contains(avatar.pose)) {
            return false;
          }
          return true;
        })
        .toList(growable: false);
  }
}
