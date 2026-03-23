import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/device_model.dart';
import '../services/realtime_db_service.dart';

/// Manages real-time device state from Realtime Database.
class DeviceProvider extends ChangeNotifier {
  final RealtimeDbService _dbService = RealtimeDbService();

  DeviceModel? _device;
  bool _isLoading = true;
  String? _error;
  StreamSubscription? _sub;

  DeviceModel? get device => _device;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isSecureMode => _device?.secureMode ?? false;

  DeviceProvider() {
    _init();
  }

  void _init() {
    try {
      _sub = _dbService.getDeviceStream().listen((deviceModel) {
        _device = deviceModel;
        _isLoading = false;
        _error = null;
        notifyListeners();
      }, onError: (e) {
        debugPrint('DeviceProvider stream error: $e');
        _isLoading = false;
        _error = e.toString();
        notifyListeners();
      });
    } catch (e) {
      debugPrint('DeviceProvider init error: $e');
      _isLoading = false;
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> toggleSecureMode() async {
    try {
      await _dbService.setSecureMode(!(_device?.secureMode ?? false));
    } catch (e) {
      debugPrint('DeviceProvider toggleSecureMode error: $e');
    }
  }

  Future<void> toggleLight() async {
    try {
      await _dbService.setLightState(!(_device?.lightState ?? false));
    } catch (e) {
      debugPrint('DeviceProvider toggleLight error: $e');
    }
  }

  Future<void> triggerAlarm() async {
    try {
      await _dbService.setAlarmState(true);
    } catch (e) {
      debugPrint('DeviceProvider triggerAlarm error: $e');
    }
  }

  Future<void> clearAlarm() async {
    try {
      await _dbService.setAlarmState(false);
    } catch (e) {
      debugPrint('DeviceProvider clearAlarm error: $e');
    }
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
