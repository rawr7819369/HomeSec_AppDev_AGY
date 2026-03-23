import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import '../models/face_model.dart';
import '../models/event_model.dart';
import '../models/recording_model.dart';
import '../models/snapshot_model.dart';

/// Handles all Firestore CRUD operations and real-time streams.
class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // ── Users ────────────────────────────────────────
  Future<UserModel?> getUser(String uid) async {
    final doc = await _db.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    return UserModel.fromJson({...doc.data()!, 'uid': doc.id});
  }

  Future<void> updateUser(String uid, Map<String, dynamic> data) async {
    await _db.collection('users').doc(uid).update(data);
  }

  // ── Faces ────────────────────────────────────────
  Stream<List<FaceModel>> getFacesStream() {
    return _db
        .collection('faces')
        .orderBy('registeredAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) {
              return FaceModel.fromJson({...d.data(), 'faceId': d.id});
            }).toList());
  }

  Future<void> addFace(FaceModel face) async {
    await _db.collection('faces').doc(face.faceId).set(face.toJson());
  }

  Future<void> deleteFace(String faceId) async {
    await _db.collection('faces').doc(faceId).delete();
  }

  // ── Events ───────────────────────────────────────
  Stream<List<EventModel>> getEventsStream({int limit = 50}) {
    return _db
        .collection('events')
        .orderBy('timestamp', descending: true)
        .limit(limit)
        .snapshots()
        .map((snap) => snap.docs.map((d) {
              return EventModel.fromJson({...d.data(), 'eventId': d.id});
            }).toList());
  }

  Future<void> markEventRead(String eventId) async {
    await _db.collection('events').doc(eventId).update({'read': true});
  }

  Future<void> markAllEventsRead() async {
    final batch = _db.batch();
    final unread = await _db
        .collection('events')
        .where('read', isEqualTo: false)
        .get();
    for (final doc in unread.docs) {
      batch.update(doc.reference, {'read': true});
    }
    await batch.commit();
  }

  // ── Recordings ───────────────────────────────────
  Stream<List<RecordingModel>> getRecordingsStream(String uid) {
    return _db
        .collection('recordings')
        .where('uid', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) {
              return RecordingModel.fromJson({...d.data(), 'recordingId': d.id});
            }).toList());
  }

  Future<void> addRecording(RecordingModel recording) async {
    await _db.collection('recordings').doc(recording.recordingId).set(recording.toJson());
  }

  // ── Snapshots ────────────────────────────────────
  Stream<List<SnapshotModel>> getSnapshotsStream(String uid) {
    return _db
        .collection('snapshots')
        .where('uid', isEqualTo: uid)
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) {
              return SnapshotModel.fromJson({...d.data(), 'snapshotId': d.id});
            }).toList());
  }

  Future<void> addSnapshot(SnapshotModel snapshot) async {
    await _db.collection('snapshots').doc(snapshot.snapshotId).set(snapshot.toJson());
  }

  // ── Messages ─────────────────────────────────────
  Stream<List<Map<String, dynamic>>> getMessagesStream() {
    return _db
        .collection('messages')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => {...d.data(), 'id': d.id}).toList());
  }
}
