import 'package:cloud_firestore/cloud_firestore.dart';

/// Video recording — stored in Firestore /recordings/{recordingId}
class RecordingModel {
  final String recordingId;
  final String uid;
  final String? videoUrl;
  final String? thumbnailUrl;
  final String description;
  final DateTime createdAt;
  final int durationSeconds;

  const RecordingModel({
    required this.recordingId,
    required this.uid,
    this.videoUrl,
    this.thumbnailUrl,
    required this.description,
    required this.createdAt,
    this.durationSeconds = 0,
  });

  String get formattedDuration {
    final min = durationSeconds ~/ 60;
    final sec = durationSeconds % 60;
    return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  }

  factory RecordingModel.fromJson(Map<String, dynamic> json) {
    return RecordingModel(
      recordingId: json['recordingId'] as String? ?? '',
      uid: json['uid'] as String? ?? '',
      videoUrl: json['videoUrl'] as String?,
      thumbnailUrl: json['thumbnailUrl'] as String?,
      description: json['description'] as String? ?? '',
      createdAt: json['createdAt'] is Timestamp
          ? (json['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      durationSeconds: json['durationSeconds'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        'recordingId': recordingId,
        'uid': uid,
        'videoUrl': videoUrl,
        'thumbnailUrl': thumbnailUrl,
        'description': description,
        'createdAt': Timestamp.fromDate(createdAt),
        'durationSeconds': durationSeconds,
      };

  RecordingModel copyWith({
    String? recordingId,
    String? uid,
    String? videoUrl,
    String? thumbnailUrl,
    String? description,
    DateTime? createdAt,
    int? durationSeconds,
  }) {
    return RecordingModel(
      recordingId: recordingId ?? this.recordingId,
      uid: uid ?? this.uid,
      videoUrl: videoUrl ?? this.videoUrl,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      durationSeconds: durationSeconds ?? this.durationSeconds,
    );
  }
}
