import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/face_model.dart';
import '../services/firestore_service.dart';

/// Manages registered faces list with real-time Firestore stream.
class FaceProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<FaceModel> _faces = [];
  bool _isLoading = true;
  StreamSubscription? _sub;

  List<FaceModel> get faces => _faces;
  bool get isLoading => _isLoading;

  FaceProvider() {
    _init();
  }

  void _init() {
    _sub = _firestoreService.getFacesStream().listen((facesList) {
      _faces = facesList;
      _isLoading = false;
      notifyListeners();
    }, onError: (e) {
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> addFace(FaceModel face) async {
    await _firestoreService.addFace(face);
  }

  /// Convenience: build a FaceModel from form fields and save.
  Future<void> registerFace({
    required String uid,
    required String name,
    required String relation,
    required String accessLevel,
    String? imageUrl,
  }) async {
    final face = FaceModel(
      faceId: '',
      name: name,
      role: accessLevel,
      imageUrl: imageUrl,
      registeredAt: DateTime.now(),
      registeredBy: uid,
    );
    await _firestoreService.addFace(face);
  }

  Future<void> deleteFace(String faceId) async {
    await _firestoreService.deleteFace(faceId);
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
