// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sheep.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Sheep _$SheepFromJson(Map<String, dynamic> json) {
  return _Sheep.fromJson(json);
}

/// @nodoc
mixin _$Sheep {
  /// 고유 ID
  String get id => throw _privateConstructorUsedError;

  /// 양 이름 (예: 소망이)
  String get name => throw _privateConstructorUsedError;

  /// 이미지 파일 경로
  String get assetPath => throw _privateConstructorUsedError;

  /// 발견 스토리
  String get description => throw _privateConstructorUsedError;

  /// 획득 여부
  bool get isUnlocked => throw _privateConstructorUsedError;

  /// 목장 내 X 좌표 (배치용)
  double get x => throw _privateConstructorUsedError;

  /// 목장 내 Y 좌표 (배치용)
  double get y => throw _privateConstructorUsedError;

  /// Serializes this Sheep to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Sheep
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SheepCopyWith<Sheep> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SheepCopyWith<$Res> {
  factory $SheepCopyWith(Sheep value, $Res Function(Sheep) then) =
      _$SheepCopyWithImpl<$Res, Sheep>;
  @useResult
  $Res call({
    String id,
    String name,
    String assetPath,
    String description,
    bool isUnlocked,
    double x,
    double y,
  });
}

/// @nodoc
class _$SheepCopyWithImpl<$Res, $Val extends Sheep>
    implements $SheepCopyWith<$Res> {
  _$SheepCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Sheep
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? assetPath = null,
    Object? description = null,
    Object? isUnlocked = null,
    Object? x = null,
    Object? y = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            assetPath: null == assetPath
                ? _value.assetPath
                : assetPath // ignore: cast_nullable_to_non_nullable
                      as String,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            isUnlocked: null == isUnlocked
                ? _value.isUnlocked
                : isUnlocked // ignore: cast_nullable_to_non_nullable
                      as bool,
            x: null == x
                ? _value.x
                : x // ignore: cast_nullable_to_non_nullable
                      as double,
            y: null == y
                ? _value.y
                : y // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$SheepImplCopyWith<$Res> implements $SheepCopyWith<$Res> {
  factory _$$SheepImplCopyWith(
    _$SheepImpl value,
    $Res Function(_$SheepImpl) then,
  ) = __$$SheepImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String name,
    String assetPath,
    String description,
    bool isUnlocked,
    double x,
    double y,
  });
}

/// @nodoc
class __$$SheepImplCopyWithImpl<$Res>
    extends _$SheepCopyWithImpl<$Res, _$SheepImpl>
    implements _$$SheepImplCopyWith<$Res> {
  __$$SheepImplCopyWithImpl(
    _$SheepImpl _value,
    $Res Function(_$SheepImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Sheep
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? assetPath = null,
    Object? description = null,
    Object? isUnlocked = null,
    Object? x = null,
    Object? y = null,
  }) {
    return _then(
      _$SheepImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        assetPath: null == assetPath
            ? _value.assetPath
            : assetPath // ignore: cast_nullable_to_non_nullable
                  as String,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        isUnlocked: null == isUnlocked
            ? _value.isUnlocked
            : isUnlocked // ignore: cast_nullable_to_non_nullable
                  as bool,
        x: null == x
            ? _value.x
            : x // ignore: cast_nullable_to_non_nullable
                  as double,
        y: null == y
            ? _value.y
            : y // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$SheepImpl implements _Sheep {
  const _$SheepImpl({
    required this.id,
    required this.name,
    required this.assetPath,
    required this.description,
    this.isUnlocked = false,
    this.x = 0.0,
    this.y = 0.0,
  });

  factory _$SheepImpl.fromJson(Map<String, dynamic> json) =>
      _$$SheepImplFromJson(json);

  /// 고유 ID
  @override
  final String id;

  /// 양 이름 (예: 소망이)
  @override
  final String name;

  /// 이미지 파일 경로
  @override
  final String assetPath;

  /// 발견 스토리
  @override
  final String description;

  /// 획득 여부
  @override
  @JsonKey()
  final bool isUnlocked;

  /// 목장 내 X 좌표 (배치용)
  @override
  @JsonKey()
  final double x;

  /// 목장 내 Y 좌표 (배치용)
  @override
  @JsonKey()
  final double y;

  @override
  String toString() {
    return 'Sheep(id: $id, name: $name, assetPath: $assetPath, description: $description, isUnlocked: $isUnlocked, x: $x, y: $y)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SheepImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.assetPath, assetPath) ||
                other.assetPath == assetPath) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.isUnlocked, isUnlocked) ||
                other.isUnlocked == isUnlocked) &&
            (identical(other.x, x) || other.x == x) &&
            (identical(other.y, y) || other.y == y));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    assetPath,
    description,
    isUnlocked,
    x,
    y,
  );

  /// Create a copy of Sheep
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SheepImplCopyWith<_$SheepImpl> get copyWith =>
      __$$SheepImplCopyWithImpl<_$SheepImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SheepImplToJson(this);
  }
}

abstract class _Sheep implements Sheep {
  const factory _Sheep({
    required final String id,
    required final String name,
    required final String assetPath,
    required final String description,
    final bool isUnlocked,
    final double x,
    final double y,
  }) = _$SheepImpl;

  factory _Sheep.fromJson(Map<String, dynamic> json) = _$SheepImpl.fromJson;

  /// 고유 ID
  @override
  String get id;

  /// 양 이름 (예: 소망이)
  @override
  String get name;

  /// 이미지 파일 경로
  @override
  String get assetPath;

  /// 발견 스토리
  @override
  String get description;

  /// 획득 여부
  @override
  bool get isUnlocked;

  /// 목장 내 X 좌표 (배치용)
  @override
  double get x;

  /// 목장 내 Y 좌표 (배치용)
  @override
  double get y;

  /// Create a copy of Sheep
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SheepImplCopyWith<_$SheepImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
