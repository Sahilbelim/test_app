// // import 'package:dio/dio.dart';
// // import '../../../../core/network/dio_client.dart';
// // import '../models/message_model.dart';
// //
// // // class ChatRemoteDataSource {
// // //   final Dio _dio = DioClient.instance;
// // //
// // //   Future<String> createConversation(String participantId) async {
// // //     final response = await _dio.post(
// // //       "/conversations",
// // //       data: {"participantId": participantId},
// // //     );
// // //
// // //     return response.data["data"]["conversation"]["_id"];
// // //   }
// // //
// // //   Future<List<MessageModel>> loadMessages(
// // //       String conversationId) async {
// // //     final response =
// // //     await _dio.get("/messages/$conversationId?page=1&limit=50");
// // //
// // //     final List messagesJson =
// // //     response.data["data"]["messages"];
// // //
// // //     return messagesJson
// // //         .map((json) => MessageModel.fromJson(json))
// // //         .toList();
// // //   }
// // //
// // //   Future<void> sendMessage(
// // //       String conversationId, String content) async {
// // //     await _dio.post(
// // //       "/messages",
// // //       data: {
// // //         "conversationId": conversationId,
// // //         "content": content,
// // //         "type": "text"
// // //       },
// // //     );
// // //   }
// // // }
// //
// //
// // class ChatRemoteDataSource {
// //   final Dio _dio = DioClient.instance;
// //
// //   Future<String> createConversation(String participantId) async {
// //     final response = await _dio.post(
// //       "/conversations",
// //       data: {"participantId": participantId},
// //     );
// //
// //     return response.data["data"]["conversation"]["_id"];
// //   }
// //
// //   Future<List<MessageModel>> loadMessages(
// //       String conversationId) async {
// //     final response =
// //     await _dio.get("/messages/$conversationId");
// //
// //     final List messagesJson =
// //     response.data["data"]["messages"];
// //
// //     return messagesJson
// //         .map((json) => MessageModel.fromJson(json))
// //         .toList();
// //   }
// //
// //   Future<void> sendMessage(
// //       String conversationId, String content) async {
// //     await _dio.post(
// //       "/messages",
// //       data: {
// //         "conversationId": conversationId,
// //         "content": content,
// //         "type": "text"
// //       },
// //     );
// //   }
// // }
//
// import 'package:dio/dio.dart';
// import '../../../../core/network/dio_client.dart';
// import '../models/message_model.dart';
//
// class ChatRemoteDataSource {
//   final Dio _dio = DioClient.instance;
//
//   Future<String> createConversation(String participantId) async {
//     final response = await _dio.post(
//       "/conversations",
//       data: {"participantId": participantId},
//     );
//
//     return response.data["data"]["conversation"]["_id"];
//   }
//
//   Future<List<MessageModel>> loadMessages(String conversationId) async {
//     final response =
//     await _dio.get("/messages/$conversationId?page=1&limit=50");
//
//     final List messagesJson =
//     response.data["data"]["messages"];
//
//     return messagesJson
//         .map((json) => MessageModel.fromJson(json))
//         .toList();
//   }
//
//   Future<void> sendMessage(
//       String conversationId,
//       String content, {
//         String? replyTo,
//       }) async {
//     await _dio.post(
//       "/messages",
//       data: {
//         "conversationId": conversationId,
//         "content": content,
//         "type": "text",
//         if (replyTo != null) "replyTo": replyTo,
//       },
//     );
//   }
//
//   Future<void> deleteMessage(
//       String messageId, {
//         required String type,
//       }) async {
//     await _dio.delete(
//       "/messages/$messageId?type=$type",
//     );
//   }
// }

import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/message_model.dart';

class ChatRemoteDataSource {
  final Dio _dio = DioClient.instance;

  Future<String> createConversation(String participantId) async {
    final response = await _dio.post(
      "/conversations",
      data: {"participantId": participantId},
    );

    return response.data["data"]["conversation"]["_id"];
  }

  Future<List<MessageModel>> loadMessages(String conversationId) async {
    final response =
    await _dio.get("/messages/$conversationId?page=1&limit=50");

    final List messagesJson =
    response.data["data"]["messages"];

    return messagesJson
        .map((json) => MessageModel.fromJson(json))
        .toList();
  }

  Future<void> sendMessage(
      String conversationId,
      String content, {
        String? replyTo,
      }) async {
    await _dio.post(
      "/messages",
      data: {
        "conversationId": conversationId,
        "content": content,
        "type": "text",
        if (replyTo != null) "replyTo": replyTo,
      },
    );
  }

  Future<void> deleteMessage(
      String messageId, {
        required String type,
      }) async {
    await _dio.delete(
      "/messages/$messageId?type=$type",
    );
  }

  Future<void> editMessage(
      String messageId, String content) async {
    await _dio.put(
      "/messages/$messageId",
      data: {"content": content},
    );
  }

  // Future<void> deleteMessage(
  //     String messageId, {
  //       required String type,
  //     }) async {
  //   await _dio.delete(
  //     "/messages/$messageId",
  //     queryParameters: {"type": type},
  //   );
  // }

}