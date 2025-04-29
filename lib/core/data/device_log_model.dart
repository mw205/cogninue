import 'package:json_annotation/json_annotation.dart';
part 'device_log_model.g.dart';
@JsonSerializable()
class DeviceLog {
  final int id;
  final int deviceId;
  final String title;
  final String message;
  final bool sent;
  final DateTime createdAt;
  final DateTime updatedAt;

  DeviceLog({
    required this.id,
    required this.deviceId,
    required this.title,
    required this.message,
    required this.sent,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DeviceLog.fromJson(Map<String, dynamic> json) => _$DeviceLogFromJson(json);
  Map<String, dynamic> toJson() => _$DeviceLogToJson(this);
}
