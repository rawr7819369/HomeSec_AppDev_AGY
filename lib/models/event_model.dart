// TODO: implement EventModel with fromJson/toJson/copyWith
class EventModel {
  final String id;
  final String type; // 'recognized' | 'unknown'
  final String name;
  final String time;
  final String message;

  const EventModel({
    required this.id,
    required this.type,
    required this.name,
    required this.time,
    required this.message,
  });
}
