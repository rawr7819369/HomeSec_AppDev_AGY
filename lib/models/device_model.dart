/// IoT device state — stored in Realtime Database /devices/{deviceId}
class DeviceModel {
  final String deviceId;
  final bool secureMode;
  final bool visitorMode;
  final bool lightState;
  final bool alarmState;
  final DateTime lastSeen;
  final String? ipAddress;

  const DeviceModel({
    required this.deviceId,
    this.secureMode = false,
    this.visitorMode = true,
    this.lightState = false,
    this.alarmState = false,
    required this.lastSeen,
    this.ipAddress,
  });

  factory DeviceModel.fromJson(Map<String, dynamic> json) {
    return DeviceModel(
      deviceId: json['deviceId'] as String? ?? '',
      secureMode: json['secureMode'] as bool? ?? false,
      visitorMode: json['visitorMode'] as bool? ?? true,
      lightState: json['lightState'] as bool? ?? false,
      alarmState: json['alarmState'] as bool? ?? false,
      lastSeen: json['lastSeen'] is int
          ? DateTime.fromMillisecondsSinceEpoch(json['lastSeen'] as int)
          : DateTime.tryParse(json['lastSeen']?.toString() ?? '') ?? DateTime.now(),
      ipAddress: json['ipAddress'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'deviceId': deviceId,
        'secureMode': secureMode,
        'visitorMode': visitorMode,
        'lightState': lightState,
        'alarmState': alarmState,
        'lastSeen': lastSeen.toIso8601String(),
        'ipAddress': ipAddress,
      };

  DeviceModel copyWith({
    String? deviceId,
    bool? secureMode,
    bool? visitorMode,
    bool? lightState,
    bool? alarmState,
    DateTime? lastSeen,
    String? ipAddress,
  }) {
    return DeviceModel(
      deviceId: deviceId ?? this.deviceId,
      secureMode: secureMode ?? this.secureMode,
      visitorMode: visitorMode ?? this.visitorMode,
      lightState: lightState ?? this.lightState,
      alarmState: alarmState ?? this.alarmState,
      lastSeen: lastSeen ?? this.lastSeen,
      ipAddress: ipAddress ?? this.ipAddress,
    );
  }
}
