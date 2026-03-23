import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

/// Handles Firebase Cloud Messaging — token management, foreground/background handlers.
class FcmService {
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  /// Initialize FCM: request permission, get token, save to Firestore, setup handlers.
  Future<void> initialize(String uid) async {
    // Request permission
    await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );

    // Get and save FCM token
    final token = await _messaging.getToken();
    if (token != null) await saveToken(uid, token);

    // Listen for token refresh
    _messaging.onTokenRefresh.listen((newToken) => saveToken(uid, newToken));

    // Setup local notification channel (Android)
    await _initLocalNotifications();

    // Foreground messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Background/terminated tap handler
    FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);

    // Cold-start check
    final initial = await _messaging.getInitialMessage();
    if (initial != null) _handleMessageOpenedApp(initial);
  }

  /// Save FCM token to user's Firestore document
  Future<void> saveToken(String uid, String token) async {
    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .update({'fcmToken': token});
  }

  /// Initialize local notifications plugin
  Future<void> _initLocalNotifications() async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidSettings);
    await _localNotifications.initialize(initSettings);

    // Create high-importance channel for Android
    const channel = AndroidNotificationChannel(
      'homesec_alerts',
      'Security Alerts',
      description: 'HomeSec security alert notifications',
      importance: Importance.max,
      showBadge: true,
    );
    await _localNotifications
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }

  /// Handle foreground messages — show local notification
  void _handleForegroundMessage(RemoteMessage message) {
    final notification = message.notification;
    if (notification == null) return;

    _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'homesec_alerts',
          'Security Alerts',
          importance: Importance.max,
          priority: Priority.high,
          showWhen: true,
        ),
      ),
      payload: message.data['type'],
    );
  }

  /// Handle background/terminated tap — deep-link based on data
  void _handleMessageOpenedApp(RemoteMessage message) {
    // Deep-link routing will be handled by main.dart's NavigatorKey.
    // This is a stub — Phase 8 wires the navigator.
    final type = message.data['type'];
    // ignore: avoid_print
    print('[FCM] Message opened: type=$type');
  }
}
