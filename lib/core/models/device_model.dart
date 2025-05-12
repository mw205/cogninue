import 'package:json_annotation/json_annotation.dart';

part 'device_model.g.dart';

@JsonSerializable()
class Device {
  final int id;
  final DateTime? lastActivityAt;
  final String serialNumber;
  final int? childId;
  final DateTime createdAt;
  final DateTime updatedAt;

  Device({
    required this.id,
    required this.serialNumber,
    this.childId,
    this.lastActivityAt,
    required this.createdAt,
    required this.updatedAt,
  });

  // Helper method remains, exclude from JSON

  bool isConnected({Duration threshold = const Duration(minutes: 5)}) {
    if (lastActivityAt == null) return false;
    return DateTime.now().difference(lastActivityAt!) <= threshold;
  }

  factory Device.fromJson(Map<String, dynamic> json) => _$DeviceFromJson(json);
  Map<String, dynamic> toJson() => _$DeviceToJson(this);
}
