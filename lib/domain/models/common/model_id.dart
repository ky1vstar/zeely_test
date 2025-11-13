/// Usage:
/// ```dart
/// class SomeModelId = ModelId<SomeModel, int> with ModelIdMixin;
/// ```
class ModelId<Model extends Object, RawValue extends Object> {
  const ModelId({required this.rawValue});

  ModelId.fromJson(dynamic json) : rawValue = json as RawValue;

  final RawValue rawValue;

  @override
  int get hashCode => rawValue.hashCode;

  dynamic toJson() => rawValue;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (runtimeType == other.runtimeType && other is ModelId<Model, RawValue> && other.rawValue == rawValue);

  @override
  // ignore: no_runtimetype_tostring
  String toString() => "$runtimeType(rawValue: $rawValue)";
}

mixin ModelIdMixin {}
