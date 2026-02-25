class ContactModel {
  final String id;
  final String name;
  final String email;
  final String? bio;

  ContactModel({
    required this.id,
    required this.name,
    required this.email,
    this.bio,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) {
    return ContactModel(
      id: json["_id"],
      name: json["name"],
      email: json["email"],
      bio: json["bio"],
    );
  }
}

// class ContactModel {
//   final String id;
//   final String name;
//   final String email;
//   final String avatar;
//   final bool onlineStatus;
//
//   ContactModel({
//     required this.id,
//     required this.name,
//     required this.email,
//     required this.avatar,
//     required this.onlineStatus,
//   });
//
//   factory ContactModel.fromJson(Map<String, dynamic> json) {
//     return ContactModel(
//       id: json["_id"] ?? "",
//       name: json["name"] ?? "Unknown",
//       email: json["email"] ?? "",
//       avatar: json["avatar"] ?? "",
//       onlineStatus: json["onlineStatus"] ?? false,
//     );
//   }
// }