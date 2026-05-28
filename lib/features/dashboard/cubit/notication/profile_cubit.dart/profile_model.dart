class ProfileModel {
  final String id;
  final String username;
  final String email;
  final String? profileImage;
  final DateTime? createdAt;

  ProfileModel({
    required this.id,
    required this.username,
    required this.email,
    this.profileImage,
    this.createdAt,
  });

  factory ProfileModel.fromJson(Map<String, dynamic>? json) {
    json ??= {};

    return ProfileModel(
      id: json['_id']?.toString() ?? '',
      username: json['username']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      profileImage: json['profileImage']?.toString(),
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
    );
  }
}
