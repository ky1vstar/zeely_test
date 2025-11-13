import 'package:get/get.dart';
import 'package:zeely_test/domain/models/avatars/age_group.dart';
import 'package:zeely_test/domain/models/avatars/avatar.dart';
import 'package:zeely_test/domain/models/avatars/avatar_pose.dart';
import 'package:zeely_test/domain/models/avatars/gender.dart';
import 'package:zeely_test/domain/use_cases/get_avatars_use_case.dart';

class AvatarsController extends GetxController {
  AvatarsController({GetAvatarsUseCase? getAvatarsUseCase})
    : _getAvatarsUseCase = getAvatarsUseCase ?? Get.find<GetAvatarsUseCase>() {
    _getAvatars();
  }

  final GetAvatarsUseCase _getAvatarsUseCase;

  final RxSet<Gender> filteredGenders = RxSet();
  final RxSet<AgeGroup> filteredAgeGroups = RxSet();
  final RxSet<AvatarPose> filteredPoses = RxSet();
  final RxList<AvatarModel> avatars = <AvatarModel>[].obs;

  void setFilteredGenders(Iterable<Gender> filteredGenders) {
    this.filteredGenders.assignAll(filteredGenders);
    _getAvatars();
  }

  void setFilteredAgeGroups(Iterable<AgeGroup> filteredAgeGroups) {
    this.filteredAgeGroups.assignAll(filteredAgeGroups);
    _getAvatars();
  }

  void setFilteredPoses(Iterable<AvatarPose> filteredPoses) {
    this.filteredPoses.assignAll(filteredPoses);
    _getAvatars();
  }

  void clearAllFilters() {
    filteredGenders.clear();
    filteredAgeGroups.clear();
    filteredPoses.clear();
    _getAvatars();
  }

  void _getAvatars() {
    final fetchedAvatars = _getAvatarsUseCase(
      filteredGenders: filteredGenders,
      filteredAgeGroups: filteredAgeGroups,
      filteredPoses: filteredPoses,
    );
    avatars.assignAll(fetchedAvatars);
  }
}
