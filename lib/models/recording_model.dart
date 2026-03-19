// TODO: implement RecordingModel with fromJson/toJson/copyWith
class RecordingModel {
  final String id;
  final String title;
  final String description;
  final String time;
  final bool isNew;

  const RecordingModel({
    required this.id,
    required this.title,
    required this.description,
    required this.time,
    required this.isNew,
  });
}
