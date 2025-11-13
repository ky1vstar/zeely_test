import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:zeely_test/domain/models/avatars/avatar_pose.dart';
import 'package:zeely_test/domain/models/avatars/gender.dart';
import 'package:zeely_test/domain/models/common/model_id.dart';

part 'avatar.freezed.dart';

class AvatarId = ModelId<AvatarModel, int> with ModelIdMixin;

@freezed
abstract class AvatarModel with _$AvatarModel {
  const factory AvatarModel({
    required AvatarId id,
    required String name,
    required String posterAssetName,
    required Gender gender,
    required int age,
    required AvatarPose pose,
  }) = _AvatarModel;
}
