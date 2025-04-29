// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'level_result_answer_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LevelResultAnswer _$LevelResultAnswerFromJson(Map<String, dynamic> json) =>
    LevelResultAnswer(
      id: (json['id'] as num).toInt(),
      levelResultId: (json['levelResultId'] as num).toInt(),
      questionId: (json['questionId'] as num).toInt(),
      answer: json['answer'],
      isCorrect: json['isCorrect'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$LevelResultAnswerToJson(LevelResultAnswer instance) =>
    <String, dynamic>{
      'id': instance.id,
      'levelResultId': instance.levelResultId,
      'questionId': instance.questionId,
      'answer': instance.answer,
      'isCorrect': instance.isCorrect,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
    };
