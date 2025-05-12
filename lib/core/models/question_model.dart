import 'package:json_annotation/json_annotation.dart';

part 'question_model.g.dart';

@JsonSerializable()
class Question {
  final int id;
  final int levelId;
  // Assuming JSON key is 'text', matching field name
  final String text;
  final int difficulty;
  final String? imageUrl;
  final DateTime createdAt;
  final DateTime updatedAt;

  // Difficulty constants are fine
  static const int difficultySafe = 0;
  static const int difficultyEasy = 1;
  static const int difficultyMedium = 2;
  static const int difficultyHard = 3;
  static const int difficultyDanger = 4;

  Question({
    required this.id,
    required this.levelId,
    required this.text,
    required this.difficulty,
    this.imageUrl,
    required this.createdAt,
    required this.updatedAt,
  });

  // Helper methods remain, exclude from JSON

  bool isDangerAction() => difficulty == difficultyDanger;

  bool isSafeAction() => difficulty == difficultySafe;

  bool isEasyQuestion() => difficulty == difficultyEasy;

  bool isMediumQuestion() => difficulty == difficultyMedium;

  bool isDifficultQuestion() => difficulty == difficultyHard;

  String getQuestionDifficultyString() {
    switch (difficulty) {
      case difficultySafe:
        return 'Safe';
      case difficultyEasy:
        return 'Easy';
      case difficultyMedium:
        return 'Medium';
      case difficultyHard:
        return 'Difficult';
      case difficultyDanger:
        return 'Danger';
      default:
        return 'Unknown ($difficulty)';
    }
  }

  factory Question.fromJson(Map<String, dynamic> json) =>
      _$QuestionFromJson(json);
  Map<String, dynamic> toJson() => _$QuestionToJson(this);
}
