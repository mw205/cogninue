// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'level_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LevelResult _$LevelResultFromJson(Map<String, dynamic> json) => LevelResult(
      id: (json['id'] as num).toInt(),
      levelId: (json['levelId'] as num).toInt(),
      childId: (json['childId'] as num).toInt(),
      totalDegree: (json['totalDegree'] as num).toInt(),
      numQuestions: (json['numQuestions'] as num).toInt(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$LevelResultToJson(LevelResult instance) =>
    <String, dynamic>{
      'id': instance.id,
      'levelId': instance.levelId,
      'childId': instance.childId,
      'totalDegree': instance.totalDegree,
      'numQuestions': instance.numQuestions,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
