import 'package:firebase_database/firebase_database.dart';
import '../models/device_model.dart';

/// Handles Firebase Realtime Database for device state (secure mode, alarm, light).
class RealtimeDbService {
  static const String _devicePath = 'devices/homesec_device_01';
  final FirebaseDatabase _db = FirebaseDatabase.instance;

  /// Real-time stream of device state
  Stream<DeviceModel> getDeviceStream() {
    return _db.ref(_devicePath).onValue.map((event) {
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if (data == null) {
        return DeviceModel(
          deviceId: 'homesec_device_01',
          lastSeen: DateTime.now(),
        );
      }
      return DeviceModel.fromJson({
        ...Map<String, dynamic>.from(data),
        'deviceId': 'homesec_device_01',
      });
    });
  }

  /// Set secure mode on/off
  Future<void> setSecureMode(bool value) async {
    await _db.ref(_devicePath).update({
      'secureMode': value,
      'visitorMode': !value,
    });
  }

  /// Set light on/off
  Future<void> setLightState(bool value) async {
    await _db.ref(_devicePath).update({'lightState': value});
  }

  /// Set alarm on/off
  Future<void> setAlarmState(bool value) async {
    await _db.ref(_devicePath).update({'alarmState': value});
  }

  /// Update last seen timestamp
  Future<void> updateLastSeen() async {
    await _db.ref(_devicePath).update({
      'lastSeen': DateTime.now().toIso8601String(),
    });
  }
}
