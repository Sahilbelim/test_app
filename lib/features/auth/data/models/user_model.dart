class UserModel {
  final String id;
  final String name;
  final String email;
  final String? bio;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    this.bio,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["_id"],
      name: json["name"],
      email: json["email"],
      bio: json["bio"],
    );
  }
}