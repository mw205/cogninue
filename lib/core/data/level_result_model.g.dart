// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'level_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LevelResultModel _$LevelResultModelFromJson(Map<String, dynamic> json) =>
    LevelResultModel(
      questionsCount: (json['questions_count'] as num).toInt(),
      answeredCount: (json['answered_count'] as num).toInt(),
      correctAnsweredCount: (json['correct_answered_count'] as num).toInt(),
      incorrectAnsweredCount: (json['incorrect_answered_count'] as num).toInt(),
    );

Map<String, dynamic> _$LevelResultModelToJson(LevelResultModel instance) =>
    <String, dynamic>{
      'questions_count': instance.questionsCount,
      'answered_count': instance.answeredCount,
      'correct_answered_count': instance.correctAnsweredCount,
      'incorrect_answered_count': instance.incorrectAnsweredCount,
    };
