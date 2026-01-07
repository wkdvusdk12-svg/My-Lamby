// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scripture.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ScriptureImpl _$$ScriptureImplFromJson(Map<String, dynamic> json) =>
    _$ScriptureImpl(
      day: (json['day'] as num).toInt(),
      bibleVerse: json['bibleVerse'] as String,
      content: json['content'] as String,
      question: json['question'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );

Map<String, dynamic> _$$ScriptureImplToJson(_$ScriptureImpl instance) =>
    <String, dynamic>{
      'day': instance.day,
      'bibleVerse': instance.bibleVerse,
      'content': instance.content,
      'question': instance.question,
      'isCompleted': instance.isCompleted,
    };
