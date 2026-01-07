import 'package:freezed_annotation/freezed_annotation.dart';

part 'sheep.freezed.dart';
part 'sheep.g.dart';

/// 양 캐릭터 모델
@freezed
class Sheep with _$Sheep {
  const factory Sheep({
    /// 고유 ID
    required String id,

    /// 양 이름 (예: 소망이)
    required String name,

    /// 이미지 파일 경로
    required String assetPath,

    /// 발견 스토리
    required String description,

    /// 획득 여부
    @Default(false) bool isUnlocked,

    /// 목장 내 X 좌표 (배치용)
    @Default(0.0) double x,

    /// 목장 내 Y 좌표 (배치용)
    @Default(0.0) double y,
  }) = _Sheep;

  factory Sheep.fromJson(Map<String, dynamic> json) => _$SheepFromJson(json);
}
