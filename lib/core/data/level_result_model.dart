import 'package:json_annotation/json_annotation.dart';

part 'level_result_model.g.dart';

@JsonSerializable()
class LevelResultModel {
  @JsonKey(name: 'questions_count')
  int questionsCount;

  @JsonKey(name: 'answered_count')
  int answeredCount;

  @JsonKey(name: 'correct_answered_count')
  int correctAnsweredCount;

  @JsonKey(name: 'incorrect_answered_count')
  int incorrectAnsweredCount;

  LevelResultModel({
    required this.questionsCount,
    required this.answeredCount,
    required this.correctAnsweredCount,
    required this.incorrectAnsweredCount,
  });

  factory LevelResultModel.fromJson(Map<String, dynamic> json) =>
      _$LevelResultModelFromJson(json);

  Map<String, dynamic> toJson() => _$LevelResultModelToJson(this);
}
