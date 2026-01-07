// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scripture.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

Scripture _$ScriptureFromJson(Map<String, dynamic> json) {
  return _Scripture.fromJson(json);
}

/// @nodoc
mixin _$Scripture {
  /// 일차 (1일차, 2일차...)
  int get day => throw _privateConstructorUsedError;

  /// 성경 구절 텍스트
  String get bibleVerse => throw _privateConstructorUsedError;

  /// 짧은 묵상 내용
  String get content => throw _privateConstructorUsedError;

  /// 적용 질문
  String get question => throw _privateConstructorUsedError;

  /// 완료 여부
  bool get isCompleted => throw _privateConstructorUsedError;

  /// Serializes this Scripture to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of Scripture
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ScriptureCopyWith<Scripture> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ScriptureCopyWith<$Res> {
  factory $ScriptureCopyWith(Scripture value, $Res Function(Scripture) then) =
      _$ScriptureCopyWithImpl<$Res, Scripture>;
  @useResult
  $Res call({
    int day,
    String bibleVerse,
    String content,
    String question,
    bool isCompleted,
  });
}

/// @nodoc
class _$ScriptureCopyWithImpl<$Res, $Val extends Scripture>
    implements $ScriptureCopyWith<$Res> {
  _$ScriptureCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of Scripture
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? bibleVerse = null,
    Object? content = null,
    Object? question = null,
    Object? isCompleted = null,
  }) {
    return _then(
      _value.copyWith(
            day: null == day
                ? _value.day
                : day // ignore: cast_nullable_to_non_nullable
                      as int,
            bibleVerse: null == bibleVerse
                ? _value.bibleVerse
                : bibleVerse // ignore: cast_nullable_to_non_nullable
                      as String,
            content: null == content
                ? _value.content
                : content // ignore: cast_nullable_to_non_nullable
                      as String,
            question: null == question
                ? _value.question
                : question // ignore: cast_nullable_to_non_nullable
                      as String,
            isCompleted: null == isCompleted
                ? _value.isCompleted
                : isCompleted // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ScriptureImplCopyWith<$Res>
    implements $ScriptureCopyWith<$Res> {
  factory _$$ScriptureImplCopyWith(
    _$ScriptureImpl value,
    $Res Function(_$ScriptureImpl) then,
  ) = __$$ScriptureImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int day,
    String bibleVerse,
    String content,
    String question,
    bool isCompleted,
  });
}

/// @nodoc
class __$$ScriptureImplCopyWithImpl<$Res>
    extends _$ScriptureCopyWithImpl<$Res, _$ScriptureImpl>
    implements _$$ScriptureImplCopyWith<$Res> {
  __$$ScriptureImplCopyWithImpl(
    _$ScriptureImpl _value,
    $Res Function(_$ScriptureImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of Scripture
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? day = null,
    Object? bibleVerse = null,
    Object? content = null,
    Object? question = null,
    Object? isCompleted = null,
  }) {
    return _then(
      _$ScriptureImpl(
        day: null == day
            ? _value.day
            : day // ignore: cast_nullable_to_non_nullable
                  as int,
        bibleVerse: null == bibleVerse
            ? _value.bibleVerse
            : bibleVerse // ignore: cast_nullable_to_non_nullable
                  as String,
        content: null == content
            ? _value.content
            : content // ignore: cast_nullable_to_non_nullable
                  as String,
        question: null == question
            ? _value.question
            : question // ignore: cast_nullable_to_non_nullable
                  as String,
        isCompleted: null == isCompleted
            ? _value.isCompleted
            : isCompleted // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ScriptureImpl implements _Scripture {
  const _$ScriptureImpl({
    required this.day,
    required this.bibleVerse,
    required this.content,
    required this.question,
    this.isCompleted = false,
  });

  factory _$ScriptureImpl.fromJson(Map<String, dynamic> json) =>
      _$$ScriptureImplFromJson(json);

  /// 일차 (1일차, 2일차...)
  @override
  final int day;

  /// 성경 구절 텍스트
  @override
  final String bibleVerse;

  /// 짧은 묵상 내용
  @override
  final String content;

  /// 적용 질문
  @override
  final String question;

  /// 완료 여부
  @override
  @JsonKey()
  final bool isCompleted;

  @override
  String toString() {
    return 'Scripture(day: $day, bibleVerse: $bibleVerse, content: $content, question: $question, isCompleted: $isCompleted)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ScriptureImpl &&
            (identical(other.day, day) || other.day == day) &&
            (identical(other.bibleVerse, bibleVerse) ||
                other.bibleVerse == bibleVerse) &&
            (identical(other.content, content) || other.content == content) &&
            (identical(other.question, question) ||
                other.question == question) &&
            (identical(other.isCompleted, isCompleted) ||
                other.isCompleted == isCompleted));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, day, bibleVerse, content, question, isCompleted);

  /// Create a copy of Scripture
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ScriptureImplCopyWith<_$ScriptureImpl> get copyWith =>
      __$$ScriptureImplCopyWithImpl<_$ScriptureImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ScriptureImplToJson(this);
  }
}

abstract class _Scripture implements Scripture {
  const factory _Scripture({
    required final int day,
    required final String bibleVerse,
    required final String content,
    required final String question,
    final bool isCompleted,
  }) = _$ScriptureImpl;

  factory _Scripture.fromJson(Map<String, dynamic> json) =
      _$ScriptureImpl.fromJson;

  /// 일차 (1일차, 2일차...)
  @override
  int get day;

  /// 성경 구절 텍스트
  @override
  String get bibleVerse;

  /// 짧은 묵상 내용
  @override
  String get content;

  /// 적용 질문
  @override
  String get question;

  /// 완료 여부
  @override
  bool get isCompleted;

  /// Create a copy of Scripture
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ScriptureImplCopyWith<_$ScriptureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
