import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_progress.freezed.dart';
part 'user_progress.g.dart';

/// 유저 상태 모델 (전역 관리)
@freezed
class UserProgress with _$UserProgress {
  const factory UserProgress({
    /// 보유 재화 (꾸미기 아이템 구매용)
    @Default(0) int totalCoins,

    /// 연속 말씀 읽기 일수
    @Default(0) int currentStreak,

    /// 획득한 양들의 ID 리스트
    @Default([]) List<String> unlockedSheepIds,
  }) = _UserProgress;

  factory UserProgress.fromJson(Map<String, dynamic> json) =>
      _$UserProgressFromJson(json);
}
