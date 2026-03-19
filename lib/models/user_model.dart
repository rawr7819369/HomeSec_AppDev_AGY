// TODO: implement UserModel with fromJson/toJson/copyWith
class UserModel {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? avatarUrl;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatarUrl,
  });
}
