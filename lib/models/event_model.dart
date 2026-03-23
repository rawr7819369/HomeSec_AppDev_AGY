import 'package:cloud_firestore/cloud_firestore.dart';

/// Face detection event — stored in Firestore /events/{eventId}
class EventModel {
  final String eventId;
  final String type; // 'recognized' | 'unknown'
  final String? faceId;
  final String? faceName;
  final String? snapshotUrl;
  final DateTime timestamp;
  final String deviceId;
  final bool read;

  const EventModel({
    required this.eventId,
    required this.type,
    this.faceId,
    this.faceName,
    this.snapshotUrl,
    required this.timestamp,
    required this.deviceId,
    this.read = false,
  });

  bool get isUnknown => type == 'unknown';
  bool get isRecognized => type == 'recognized';

  factory EventModel.fromJson(Map<String, dynamic> json) {
    return EventModel(
      eventId: json['eventId'] as String? ?? '',
      type: json['type'] as String? ?? 'unknown',
      faceId: json['faceId'] as String?,
      faceName: json['faceName'] as String?,
      snapshotUrl: json['snapshotUrl'] as String?,
      timestamp: json['timestamp'] is Timestamp
          ? (json['timestamp'] as Timestamp).toDate()
          : DateTime.tryParse(json['timestamp']?.toString() ?? '') ?? DateTime.now(),
      deviceId: json['deviceId'] as String? ?? '',
      read: json['read'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() => {
        'eventId': eventId,
        'type': type,
        'faceId': faceId,
        'faceName': faceName,
        'snapshotUrl': snapshotUrl,
        'timestamp': Timestamp.fromDate(timestamp),
        'deviceId': deviceId,
        'read': read,
      };

  EventModel copyWith({
    String? eventId,
    String? type,
    String? faceId,
    String? faceName,
    String? snapshotUrl,
    DateTime? timestamp,
    String? deviceId,
    bool? read,
  }) {
    return EventModel(
      eventId: eventId ?? this.eventId,
      type: type ?? this.type,
      faceId: faceId ?? this.faceId,
      faceName: faceName ?? this.faceName,
      snapshotUrl: snapshotUrl ?? this.snapshotUrl,
      timestamp: timestamp ?? this.timestamp,
      deviceId: deviceId ?? this.deviceId,
      read: read ?? this.read,
    );
  }
}
