import 'package:zeely_test/domain/models/avatars/age_group.dart';
import 'package:zeely_test/domain/models/avatars/avatar.dart';
import 'package:zeely_test/domain/models/avatars/avatar_pose.dart';
import 'package:zeely_test/domain/models/avatars/gender.dart';

abstract class AvatarsRepo {
  /// Returns a list of avatars filtered by the provided criteria.
  /// Empty sets mean no filtering on that criterion.
  /// Basically, `filteredGenders: {}` has the same behavior as
  /// `filteredGenders: Gender.values.toSet()`
  List<AvatarModel> getAvatars({
    Set<Gender> filteredGenders = const {},
    Set<AgeGroup> filteredAgeGroups = const {},
    Set<AvatarPose> filteredPoses = const {},
  });
}
