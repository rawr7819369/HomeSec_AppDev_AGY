/// HomeSec — All mock data for Track A (UI only).
/// This is the ONLY source of mock data.
/// Screens receive data as constructor parameters or static getters.
/// No Firebase, no Provider, no async in Track A.
class MockData {
  MockData._();

  // ── User ─────────────────────────────────────────────
  static const String mockUserName = 'Bean';
  static const String mockUserEmail = 'bean@gmail.com';
  static const String mockUserRole = 'admin';
  static const String mockAvatarUrl = 'https://i.pravatar.cc/150?img=3';

  // ── Registered Faces ─────────────────────────────────
  static const List<Map<String, dynamic>> mockFaces = [
    {
      'name': 'Amuel',
      'role': 'Admin',
      'registeredAt': '10:45 PM',
      'avatarUrl': 'https://i.pravatar.cc/150?img=8',
    },
    {
      'name': 'Bean',
      'role': 'Admin',
      'registeredAt': '11:45 PM',
      'avatarUrl': 'https://i.pravatar.cc/150?img=3',
    },
  ];

  // ── Events (recognized + unknown) ────────────────────
  static const List<Map<String, dynamic>> mockEvents = [
    {
      'type': 'recognized',
      'name': 'Bean',
      'time': '10:40 PM',
      'message': 'has been detected on the camera.',
    },
    {
      'type': 'unknown',
      'name': 'Unknown Person',
      'time': '10:43 PM',
      'message': 'has been detected on the camera.',
    },
    {
      'type': 'recognized',
      'name': 'Amuel',
      'time': '09:12 AM',
      'message': 'has been detected on the camera.',
    },
  ];

  // ── Recordings ───────────────────────────────────────
  static const List<Map<String, dynamic>> mockRecordings = [
    {
      'title': 'Recording 1',
      'description': 'Motion detected at front door.',
      'time': '10:40 PM',
      'isNew': true,
    },
    {
      'title': 'Recording 2',
      'description': 'Unknown face — alarm triggered.',
      'time': '10:43 PM',
      'isNew': false,
    },
  ];

  // ── Snapshots ────────────────────────────────────────
  static const List<Map<String, dynamic>> mockSnapshots = [
    {'title': 'Photo 1', 'imageUrl': 'https://picsum.photos/300/200?random=1'},
    {'title': 'Photo 2', 'imageUrl': 'https://picsum.photos/300/200?random=2'},
    {'title': 'Photo 3', 'imageUrl': null},
  ];

  // ── Messages ─────────────────────────────────────────
  static const List<Map<String, dynamic>> mockMessages = [
    {
      'title': 'System Update',
      'body': 'HomeSec v2.0 is now available. New features added.',
      'read': false,
      'time': '09:00 AM',
    },
    {
      'title': 'Security Alert',
      'body': 'An unknown face was detected at 10:43 PM.',
      'read': true,
      'time': '10:43 PM',
    },
  ];

  // ── Device State ─────────────────────────────────────
  static const bool mockSecureMode = false;
  static const bool mockLightState = false;
  static const bool mockAlarmState = false;

  // ── Camera / Stream ──────────────────────────────────
  static const String mockStreamUrl = '';
  static const String mockLastSeen = '03/18/2026 22:36:00';
  static const String mockDeviceIp = '192.168.1.100';
}
