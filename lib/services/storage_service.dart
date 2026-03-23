import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';

/// Handles Firebase Storage uploads for faces, snapshots, and profile photos.
class StorageService {
  final FirebaseStorage _storage = FirebaseStorage.instance;

  /// Upload face image → returns download URL
  /// Path: faces/{faceId}/face.jpg
  Future<String> uploadFaceImage(File image, String faceId) async {
    final ref = _storage.ref().child('faces/$faceId/face.jpg');
    await ref.putFile(image);
    return await ref.getDownloadURL();
  }

  /// Upload event snapshot → returns download URL
  /// Path: snapshots/{eventId}.jpg
  Future<String> uploadSnapshot(File image, String eventId) async {
    final ref = _storage.ref().child('snapshots/$eventId.jpg');
    await ref.putFile(image);
    return await ref.getDownloadURL();
  }

  /// Upload profile avatar → returns download URL
  /// Path: profiles/{uid}/avatar.jpg
  Future<String> uploadProfilePhoto(File image, String uid) async {
    final ref = _storage.ref().child('profiles/$uid/avatar.jpg');
    await ref.putFile(image);
    return await ref.getDownloadURL();
  }

  /// Delete file from Storage by path
  Future<void> deleteFile(String path) async {
    try {
      await _storage.ref().child(path).delete();
    } catch (_) {
      // File may not exist — ignore
    }
  }
}
