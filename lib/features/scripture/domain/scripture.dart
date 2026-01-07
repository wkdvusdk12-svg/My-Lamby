import 'package:freezed_annotation/freezed_annotation.dart';

part 'scripture.freezed.dart';
part 'scripture.g.dart';

/// 말씀/미션 모델
@freezed
class Scripture with _$Scripture {
  const factory Scripture({
    /// 일차 (1일차, 2일차...)
    required int day,

    /// 성경 구절 텍스트
    required String bibleVerse,

    /// 짧은 묵상 내용
    required String content,

    /// 적용 질문
    required String question,

    /// 완료 여부
    @Default(false) bool isCompleted,
  }) = _Scripture;

  factory Scripture.fromJson(Map<String, dynamic> json) =>
      _$ScriptureFromJson(json);
}
