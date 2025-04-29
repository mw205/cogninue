import 'package:json_annotation/json_annotation.dart';

part 'level_result_model.g.dart';

@JsonSerializable()
class LevelResult {
  final int id;
  final int levelId;
  final int childId;
  final int totalDegree;
  final int numQuestions;
  final DateTime createdAt;
  final DateTime updatedAt;

  LevelResult({
    required this.id,
    required this.levelId,
    required this.childId,
    required this.totalDegree,
    required this.numQuestions,
    required this.createdAt,
    required this.updatedAt,
  });

  // Helper methods remain
  // Exclude from serialization
  bool hasPassedLevel({double passThresholdPercentage = 50.0}) {
    if (numQuestions <= 0) return false;
    double percentage = (totalDegree / numQuestions) * 100.0;
    return percentage >= passThresholdPercentage;
  }

  // Exclude from serialization
  String getDegreePercentage() {
    if (numQuestions <= 0) return '0.0%';
    double percentage = (totalDegree / numQuestions) * 100.0;
    return '${percentage.toStringAsFixed(1)}%';
  }

  factory LevelResult.fromJson(Map<String, dynamic> json) =>
      _$LevelResultFromJson(json);
  Map<String, dynamic> toJson() => _$LevelResultToJson(this);
}
