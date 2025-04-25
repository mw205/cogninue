class ChildInfo {
  final String name;
  final String device;
  final ChildConnectionState connectionState;
  final String image;
  ChildInfo(
      {required this.name,
      required this.image,
      required this.device,
      required this.connectionState});
  List<Object?> get props => [name, device, connectionState];

  Map<String, dynamic> toMap() {
    return {'name': name, 'device': device, 'connectionState': connectionState};
  }
}

enum ChildConnectionState { connected, disconnected, unknown, connecting }
