import 'package:zeely_test/domain/models/avatars/age_group.dart';
import 'package:zeely_test/domain/models/avatars/avatar.dart';
import 'package:zeely_test/domain/models/avatars/avatar_pose.dart';
import 'package:zeely_test/domain/models/avatars/gender.dart';
import 'package:zeely_test/domain/repos/avatars_repo.dart';

class GetAvatarsUseCase {
  GetAvatarsUseCase(this._avatarsRepo);

  final AvatarsRepo _avatarsRepo;

  List<AvatarModel> call({
    Set<Gender> filteredGenders = const {},
    Set<AgeGroup> filteredAgeGroups = const {},
    Set<AvatarPose> filteredPoses = const {},
  }) => _avatarsRepo.getAvatars(
    filteredGenders: filteredGenders,
    filteredAgeGroups: filteredAgeGroups,
    filteredPoses: filteredPoses,
  );
}
