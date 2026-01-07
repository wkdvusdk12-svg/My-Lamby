// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sheep.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SheepImpl _$$SheepImplFromJson(Map<String, dynamic> json) => _$SheepImpl(
  id: json['id'] as String,
  name: json['name'] as String,
  assetPath: json['assetPath'] as String,
  description: json['description'] as String,
  isUnlocked: json['isUnlocked'] as bool? ?? false,
  x: (json['x'] as num?)?.toDouble() ?? 0.0,
  y: (json['y'] as num?)?.toDouble() ?? 0.0,
);

Map<String, dynamic> _$$SheepImplToJson(_$SheepImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'assetPath': instance.assetPath,
      'description': instance.description,
      'isUnlocked': instance.isUnlocked,
      'x': instance.x,
      'y': instance.y,
    };
