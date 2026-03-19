// TODO: implement SnapshotModel with fromJson/toJson/copyWith
class SnapshotModel {
  final String id;
  final String title;
  final String? imageUrl;

  const SnapshotModel({
    required this.id,
    required this.title,
    this.imageUrl,
  });
}
