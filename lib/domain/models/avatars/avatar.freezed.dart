// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'avatar.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$AvatarModel {
  AvatarId get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get posterAssetName => throw _privateConstructorUsedError;
  Gender get gender => throw _privateConstructorUsedError;
  int get age => throw _privateConstructorUsedError;
  AvatarPose get pose => throw _privateConstructorUsedError;

  /// Create a copy of AvatarModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AvatarModelCopyWith<AvatarModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AvatarModelCopyWith<$Res> {
  factory $AvatarModelCopyWith(
    AvatarModel value,
    $Res Function(AvatarModel) then,
  ) = _$AvatarModelCopyWithImpl<$Res, AvatarModel>;
  @useResult
  $Res call({
    AvatarId id,
    String name,
    String posterAssetName,
    Gender gender,
    int age,
    AvatarPose pose,
  });
}

/// @nodoc
class _$AvatarModelCopyWithImpl<$Res, $Val extends AvatarModel>
    implements $AvatarModelCopyWith<$Res> {
  _$AvatarModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AvatarModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? posterAssetName = null,
    Object? gender = null,
    Object? age = null,
    Object? pose = null,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as AvatarId,
            name:
                null == name
                    ? _value.name
                    : name // ignore: cast_nullable_to_non_nullable
                        as String,
            posterAssetName:
                null == posterAssetName
                    ? _value.posterAssetName
                    : posterAssetName // ignore: cast_nullable_to_non_nullable
                        as String,
            gender:
                null == gender
                    ? _value.gender
                    : gender // ignore: cast_nullable_to_non_nullable
                        as Gender,
            age:
                null == age
                    ? _value.age
                    : age // ignore: cast_nullable_to_non_nullable
                        as int,
            pose:
                null == pose
                    ? _value.pose
                    : pose // ignore: cast_nullable_to_non_nullable
                        as AvatarPose,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AvatarModelImplCopyWith<$Res>
    implements $AvatarModelCopyWith<$Res> {
  factory _$$AvatarModelImplCopyWith(
    _$AvatarModelImpl value,
    $Res Function(_$AvatarModelImpl) then,
  ) = __$$AvatarModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    AvatarId id,
    String name,
    String posterAssetName,
    Gender gender,
    int age,
    AvatarPose pose,
  });
}

/// @nodoc
class __$$AvatarModelImplCopyWithImpl<$Res>
    extends _$AvatarModelCopyWithImpl<$Res, _$AvatarModelImpl>
    implements _$$AvatarModelImplCopyWith<$Res> {
  __$$AvatarModelImplCopyWithImpl(
    _$AvatarModelImpl _value,
    $Res Function(_$AvatarModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AvatarModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? posterAssetName = null,
    Object? gender = null,
    Object? age = null,
    Object? pose = null,
  }) {
    return _then(
      _$AvatarModelImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as AvatarId,
        name:
            null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                    as String,
        posterAssetName:
            null == posterAssetName
                ? _value.posterAssetName
                : posterAssetName // ignore: cast_nullable_to_non_nullable
                    as String,
        gender:
            null == gender
                ? _value.gender
                : gender // ignore: cast_nullable_to_non_nullable
                    as Gender,
        age:
            null == age
                ? _value.age
                : age // ignore: cast_nullable_to_non_nullable
                    as int,
        pose:
            null == pose
                ? _value.pose
                : pose // ignore: cast_nullable_to_non_nullable
                    as AvatarPose,
      ),
    );
  }
}

/// @nodoc

class _$AvatarModelImpl implements _AvatarModel {
  const _$AvatarModelImpl({
    required this.id,
    required this.name,
    required this.posterAssetName,
    required this.gender,
    required this.age,
    required this.pose,
  });

  @override
  final AvatarId id;
  @override
  final String name;
  @override
  final String posterAssetName;
  @override
  final Gender gender;
  @override
  final int age;
  @override
  final AvatarPose pose;

  @override
  String toString() {
    return 'AvatarModel(id: $id, name: $name, posterAssetName: $posterAssetName, gender: $gender, age: $age, pose: $pose)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AvatarModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.posterAssetName, posterAssetName) ||
                other.posterAssetName == posterAssetName) &&
            (identical(other.gender, gender) || other.gender == gender) &&
            (identical(other.age, age) || other.age == age) &&
            (identical(other.pose, pose) || other.pose == pose));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, posterAssetName, gender, age, pose);

  /// Create a copy of AvatarModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AvatarModelImplCopyWith<_$AvatarModelImpl> get copyWith =>
      __$$AvatarModelImplCopyWithImpl<_$AvatarModelImpl>(this, _$identity);
}

abstract class _AvatarModel implements AvatarModel {
  const factory _AvatarModel({
    required final AvatarId id,
    required final String name,
    required final String posterAssetName,
    required final Gender gender,
    required final int age,
    required final AvatarPose pose,
  }) = _$AvatarModelImpl;

  @override
  AvatarId get id;
  @override
  String get name;
  @override
  String get posterAssetName;
  @override
  Gender get gender;
  @override
  int get age;
  @override
  AvatarPose get pose;

  /// Create a copy of AvatarModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AvatarModelImplCopyWith<_$AvatarModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
