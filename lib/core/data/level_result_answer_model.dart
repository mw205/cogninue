import 'package:json_annotation/json_annotation.dart';
part 'level_result_answer_model.g.dart';
@JsonSerializable()
class LevelResultAnswer {
  final int id;
  final int levelResultId;
  final int questionId;
  final dynamic answer;
  final bool isCorrect;
  final DateTime createdAt;
  final DateTime updatedAt;

  LevelResultAnswer({
    required this.id,
    required this.levelResultId,
    required this.questionId,
    required this.answer,
    required this.isCorrect,
    required this.createdAt,
    required this.updatedAt,
  });

  // Helper method remains, exclude from JSON
  
  bool isWrong() => !isCorrect;

  factory LevelResultAnswer.fromJson(Map<String, dynamic> json) => _$LevelResultAnswerFromJson(json);
  Map<String, dynamic> toJson() => _$LevelResultAnswerToJson(this);
}
