// // // // class MessageModel {
// // // //   final String id;
// // // //   final String content;
// // // //   final String senderId;
// // // //   final DateTime createdAt;
// // // //   final bool isEdited;
// // // //
// // // //   MessageModel({
// // // //     required this.id,
// // // //     required this.content,
// // // //     required this.senderId,
// // // //     required this.createdAt,
// // // //     required this.isEdited,
// // // //   });
// // // //
// // // //   factory MessageModel.fromJson(Map<String, dynamic> json) {
// // // //     return MessageModel(
// // // //       id: json["_id"],
// // // //       content: json["content"],
// // // //       senderId: json["sender"],
// // // //       createdAt: DateTime.parse(json["createdAt"]),
// // // //       isEdited: json["isEdited"] ?? false,
// // // //     );
// // // //   }
// // // // }
// // //
// // // class MessageModel {
// // //   final String id;
// // //   final String senderId;
// // //   final String content;
// // //   final String type;
// // //   final bool isEdited;
// // //   final DateTime? createdAt;
// // //
// // //   MessageModel({
// // //     required this.id,
// // //     required this.senderId,
// // //     required this.content,
// // //     required this.type,
// // //     required this.isEdited,
// // //     this.createdAt,
// // //   });
// // //
// // //   factory MessageModel.fromJson(Map<String, dynamic> json) {
// // //     return MessageModel(
// // //       id: json["_id"] ?? "",
// // //       senderId: json["sender"] is Map
// // //           ? json["sender"]["_id"] ?? ""
// // //           : json["senderId"] ?? "",
// // //       content: json["content"] ?? "",
// // //       type: json["type"] ?? "text",
// // //       isEdited: json["isEdited"] ?? false,
// // //       createdAt: json["createdAt"] != null
// // //           ? DateTime.tryParse(json["createdAt"])
// // //           : null,
// // //     );
// // //   }
// // // }
// //
// // class MessageModel {
// //   final String id;
// //   final String senderId;
// //   final String content;
// //   final String type;
// //   final bool isEdited;
// //   final DateTime? createdAt;
// //
// //   MessageModel({
// //     required this.id,
// //     required this.senderId,
// //     required this.content,
// //     required this.type,
// //     required this.isEdited,
// //     this.createdAt,
// //   });
// //
// //   factory MessageModel.fromJson(Map<String, dynamic> json) {
// //     // 🔥 Safely extract sender id
// //     String senderId = "";
// //
// //     if (json["sender"] is Map) {
// //       senderId = json["sender"]["_id"] ?? "";
// //     } else if (json["senderId"] is String) {
// //       senderId = json["senderId"];
// //     }
// //
// //     return MessageModel(
// //       id: json["_id"] ?? "",
// //       senderId: senderId,
// //       content: json["content"]?.toString() ?? "",
// //       type: json["type"]?.toString() ?? "text",
// //       isEdited: json["isEdited"] ?? false,
// //       createdAt: json["createdAt"] != null
// //           ? DateTime.tryParse(json["createdAt"])
// //           : null,
// //     );
// //   }
// // }
//
// class MessageModel {
//   final String id;
//   final String senderId;
//   final String content;
//   final String type;
//   final bool isEdited;
//   final bool deletedForEveryone;
//   final String? replyTo;
//   final List<String> seenBy;
//   final DateTime? createdAt;
//
//   MessageModel({
//     required this.id,
//     required this.senderId,
//     required this.content,
//     required this.type,
//     required this.isEdited,
//     required this.deletedForEveryone,
//     required this.seenBy,
//     this.replyTo,
//     this.createdAt,
//   });
//
//   factory MessageModel.fromJson(Map<String, dynamic> json) {
//     String senderId = "";
//
//     if (json["sender"] is Map) {
//       senderId = json["sender"]["_id"] ?? "";
//     } else {
//       senderId = json["sender"] ?? "";
//     }
//
//     return MessageModel(
//       id: json["_id"] ?? "",
//       senderId: senderId,
//       content: json["content"] ?? "",
//       type: json["type"] ?? "text",
//       isEdited: json["isEdited"] ?? false,
//       deletedForEveryone: json["deletedForEveryone"] ?? false,
//       replyTo: json["replyTo"]?["_id"],
//       seenBy: (json["seenBy"] as List?)
//           ?.map((e) => e.toString())
//           .toList() ??
//           [],
//       createdAt: json["createdAt"] != null
//           ? DateTime.tryParse(json["createdAt"])
//           : null,
//     );
//   }
// }

class MessageModel {
  final String id;
  final String senderId;
  final String content;
  final bool isEdited;
  final bool deletedForEveryone;
  final String? replyTo;
  final List<String> seenBy;
  final DateTime? createdAt;

  MessageModel({
    required this.id,
    required this.senderId,
    required this.content,
    required this.isEdited,
    required this.deletedForEveryone,
    required this.seenBy,
    this.replyTo,
    this.createdAt,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) {
    String senderId = "";

    if (json["sender"] is Map) {
      senderId = json["sender"]["_id"] ?? "";
    } else {
      senderId = json["sender"] ?? "";
    }

    return MessageModel(
      id: json["_id"] ?? "",
      senderId: senderId,
      content: json["content"] ?? "",
      isEdited: json["isEdited"] ?? false,
      deletedForEveryone: json["deletedForEveryone"] ?? false,
      replyTo: json["replyTo"]?["_id"],
      seenBy: (json["seenBy"] as List?)
          ?.map((e) => e.toString())
          .toList() ??
          [],
      createdAt: json["createdAt"] != null
          ? DateTime.tryParse(json["createdAt"])
          : null,
    );
  }
}