import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/recording_model.dart';
import '../models/snapshot_model.dart';
import '../services/firestore_service.dart';

/// Manages recordings + snapshots with real-time Firestore streams.
class RecordingProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<RecordingModel> _recordings = [];
  List<SnapshotModel> _snapshots = [];
  bool _isLoading = true;
  StreamSubscription? _recordingSub;
  StreamSubscription? _snapshotSub;

  List<RecordingModel> get recordings => _recordings;
  List<SnapshotModel> get snapshots => _snapshots;
  bool get isLoading => _isLoading;

  /// Initialize streams for a specific user
  void init(String uid) {
    _recordingSub?.cancel();
    _snapshotSub?.cancel();

    _recordingSub = _firestoreService.getRecordingsStream(uid).listen((list) {
      _recordings = list;
      _isLoading = false;
      notifyListeners();
    }, onError: (_) {
      _isLoading = false;
      notifyListeners();
    });

    _snapshotSub = _firestoreService.getSnapshotsStream(uid).listen((list) {
      _snapshots = list;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _recordingSub?.cancel();
    _snapshotSub?.cancel();
    super.dispose();
  }
}
