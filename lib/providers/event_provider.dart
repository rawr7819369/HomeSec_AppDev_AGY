import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/event_model.dart';
import '../services/firestore_service.dart';

/// Manages events/notifications with real-time Firestore stream + unread count.
class EventProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();

  List<EventModel> _events = [];
  bool _isLoading = true;
  StreamSubscription? _sub;

  List<EventModel> get events => _events;
  bool get isLoading => _isLoading;
  int get unreadCount => _events.where((e) => !e.read).length;

  EventProvider() {
    _init();
  }

  void _init() {
    _sub = _firestoreService.getEventsStream().listen((eventsList) {
      _events = eventsList;
      _isLoading = false;
      notifyListeners();
    }, onError: (e) {
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> markRead(String eventId) async {
    await _firestoreService.markEventRead(eventId);
  }

  Future<void> markAllRead() async {
    await _firestoreService.markAllEventsRead();
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}
