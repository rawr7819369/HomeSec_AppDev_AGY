import 'package:cloud_firestore/cloud_firestore.dart';

/// Registered face — stored in Firestore /faces/{faceId}
class FaceModel {
  final String faceId;
  final String name;
  final DateTime? birthday;
  final int? age;
  final String? sex;
  final String role; // 'Admin' | 'Resident' | 'Guest' | 'Staff'
  final String? imageUrl;
  final String? encodingRef;
  final DateTime registeredAt;
  final String registeredBy; // uid of admin who registered

  const FaceModel({
    required this.faceId,
    required this.name,
    this.birthday,
    this.age,
    this.sex,
    required this.role,
    this.imageUrl,
    this.encodingRef,
    required this.registeredAt,
    required this.registeredBy,
  });

  factory FaceModel.fromJson(Map<String, dynamic> json) {
    final bday = json['birthday'] is Timestamp
        ? (json['birthday'] as Timestamp).toDate()
        : json['birthday'] != null
            ? DateTime.tryParse(json['birthday'].toString())
            : null;
    return FaceModel(
      faceId: json['faceId'] as String? ?? '',
      name: json['name'] as String? ?? '',
      birthday: bday,
      age: bday != null ? _computeAge(bday) : json['age'] as int?,
      sex: json['sex'] as String?,
      role: json['role'] as String? ?? 'Guest',
      imageUrl: json['imageUrl'] as String?,
      encodingRef: json['encodingRef'] as String?,
      registeredAt: json['registeredAt'] is Timestamp
          ? (json['registeredAt'] as Timestamp).toDate()
          : DateTime.tryParse(json['registeredAt']?.toString() ?? '') ?? DateTime.now(),
      registeredBy: json['registeredBy'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'faceId': faceId,
        'name': name,
        'birthday': birthday != null ? Timestamp.fromDate(birthday!) : null,
        'age': age,
        'sex': sex,
        'role': role,
        'imageUrl': imageUrl,
        'encodingRef': encodingRef,
        'registeredAt': Timestamp.fromDate(registeredAt),
        'registeredBy': registeredBy,
      };

  FaceModel copyWith({
    String? faceId,
    String? name,
    DateTime? birthday,
    int? age,
    String? sex,
    String? role,
    String? imageUrl,
    String? encodingRef,
    DateTime? registeredAt,
    String? registeredBy,
  }) {
    return FaceModel(
      faceId: faceId ?? this.faceId,
      name: name ?? this.name,
      birthday: birthday ?? this.birthday,
      age: age ?? this.age,
      sex: sex ?? this.sex,
      role: role ?? this.role,
      imageUrl: imageUrl ?? this.imageUrl,
      encodingRef: encodingRef ?? this.encodingRef,
      registeredAt: registeredAt ?? this.registeredAt,
      registeredBy: registeredBy ?? this.registeredBy,
    );
  }

  static int _computeAge(DateTime birthday) {
    final now = DateTime.now();
    int age = now.year - birthday.year;
    if (now.month < birthday.month ||
        (now.month == birthday.month && now.day < birthday.day)) {
      age--;
    }
    return age;
  }
}
