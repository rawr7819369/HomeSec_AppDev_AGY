// TODO: implement FaceModel with fromJson/toJson/copyWith
class FaceModel {
  final String id;
  final String name;
  final String role;
  final String registeredAt;
  final String? avatarUrl;

  const FaceModel({
    required this.id,
    required this.name,
    required this.role,
    required this.registeredAt,
    this.avatarUrl,
  });
}
