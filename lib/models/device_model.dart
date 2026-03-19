// TODO: implement DeviceModel with fromJson/toJson/copyWith
class DeviceModel {
  final String id;
  final String ipAddress;
  final bool secureMode;
  final bool alarmState;
  final bool lightState;
  final String lastSeen;

  const DeviceModel({
    required this.id,
    required this.ipAddress,
    required this.secureMode,
    required this.alarmState,
    required this.lightState,
    required this.lastSeen,
  });
}
