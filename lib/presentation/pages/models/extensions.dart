import 'package:flutter/material.dart';
import 'package:zeely_test/domain/models/avatars/age_group.dart';
import 'package:zeely_test/domain/models/avatars/avatar.dart';
import 'package:zeely_test/domain/models/avatars/avatar_pose.dart';
import 'package:zeely_test/domain/models/avatars/gender.dart';
import 'package:zeely_test/generated/app_localizations.dart';

extension GenderForAvatarsScreen on Gender {
  String displayName(AppLocalizations strings) => switch (this) {
    Gender.male => strings.gender_male,
    Gender.female => strings.gender_female,
  };

  String pickerDisplayName(AppLocalizations strings) => switch (this) {
    Gender.male => strings.gender_men,
    Gender.female => strings.gender_women,
  };
}

extension AgeGroupForAvatarsScreen on AgeGroup {
  String pickerDisplayName(AppLocalizations strings) => switch (this) {
    AgeGroup.youngAdults => strings.age_title,
    AgeGroup.adults => strings.age_adults,
    AgeGroup.middleAged => strings.age_middleAge,
    AgeGroup.olderAdults => strings.age_older,
  };

  String pickerDisplayDescription(AppLocalizations strings) {
    if (maxAge case final maxAge?) {
      return "$minAge–$maxAge";
    } else {
      return "$minAge+";
    }
  }
}

extension AvatarPoseForAvatarsScreen on AvatarPose {
  String pickerDisplayName(AppLocalizations strings) => switch (this) {
    AvatarPose.standing => strings.pose_standing,
    AvatarPose.sitting => strings.pose_sitting,
    AvatarPose.selfie => strings.pose_selfie,
    AvatarPose.carSelfie => strings.pose_carSelfie,
    AvatarPose.walking => strings.pose_walking,
  };
}

extension AvatarModelForAvatarsScreen on AvatarModel {
  ImageProvider get posterImage => AssetImage(posterAssetName);
}
