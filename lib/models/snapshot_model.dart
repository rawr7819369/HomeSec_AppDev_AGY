import 'package:cloud_firestore/cloud_firestore.dart';

/// Camera snapshot — stored in Firestore /snapshots/{snapshotId}
class SnapshotModel {
  final String snapshotId;
  final String uid;
  final String? imageUrl;
  final DateTime createdAt;
  final String? eventId;

  const SnapshotModel({
    required this.snapshotId,
    required this.uid,
    this.imageUrl,
    required this.createdAt,
    this.eventId,
  });

  factory SnapshotModel.fromJson(Map<String, dynamic> json) {
    return SnapshotModel(
      snapshotId: json['snapshotId'] as String? ?? '',
      uid: json['uid'] as String? ?? '',
      imageUrl: json['imageUrl'] as String?,
      createdAt: json['createdAt'] is Timestamp
          ? (json['createdAt'] as Timestamp).toDate()
          : DateTime.tryParse(json['createdAt']?.toString() ?? '') ?? DateTime.now(),
      eventId: json['eventId'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'snapshotId': snapshotId,
        'uid': uid,
        'imageUrl': imageUrl,
        'createdAt': Timestamp.fromDate(createdAt),
        'eventId': eventId,
      };

  SnapshotModel copyWith({
    String? snapshotId,
    String? uid,
    String? imageUrl,
    DateTime? createdAt,
    String? eventId,
  }) {
    return SnapshotModel(
      snapshotId: snapshotId ?? this.snapshotId,
      uid: uid ?? this.uid,
      imageUrl: imageUrl ?? this.imageUrl,
      createdAt: createdAt ?? this.createdAt,
      eventId: eventId ?? this.eventId,
    );
  }
}
