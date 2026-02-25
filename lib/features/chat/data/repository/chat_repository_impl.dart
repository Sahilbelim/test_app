// // // import '../datasource/chat_remote_datasource.dart';
// // // import '../models/message_model.dart';
// // //
// // // class ChatRepositoryImpl {
// // //   final ChatRemoteDataSource _remote;
// // //
// // //   ChatRepositoryImpl(this._remote);
// // //
// // //   Future<String> createConversation(String participantId) {
// // //     return _remote.createConversation(participantId);
// // //   }
// // //
// // //   Future<List<MessageModel>> loadMessages(String id) {
// // //     return _remote.loadMessages(id);
// // //   }
// // //
// // //   // Future<void> sendMessage(
// // //   //     String conversationId, String content) {
// // //   //   return _remote.sendMessage(conversationId, content);
// // //   // }
// // //   Future<void> sendMessage(
// // //       String conversationId,
// // //       String content, {
// // //         String? replyTo,
// // //       }) async {
// // //     await _dio.post(
// // //       "/messages",
// // //       data: {
// // //         "conversationId": conversationId,
// // //         "content": content,
// // //         "type": "text",
// // //         if (replyTo != null) "replyTo": replyTo,
// // //       },
// // //     );
// // //   }
// // // }
// //
// // import '../datasource/chat_remote_datasource.dart';
// // import '../models/message_model.dart';
// //
// // class ChatRepositoryImpl {
// //   final ChatRemoteDataSource _remote;
// //
// //   ChatRepositoryImpl(this._remote);
// //
// //   Future<String> createConversation(String participantId) {
// //     return _remote.createConversation(participantId);
// //   }
// //
// //   Future<List<MessageModel>> loadMessages(String id) {
// //     return _remote.loadMessages(id);
// //   }
// //
// //   Future<void> sendMessage(
// //       String conversationId,
// //       String content, {
// //         String? replyTo,
// //       }) {
// //     return _remote.sendMessage(
// //       conversationId,
// //       content,
// //       replyTo: replyTo,
// //     );
// //   }
// //
// //   Future<void> deleteForMe(String messageId) {
// //     return _remote.deleteMessage(messageId, type: "forMe");
// //   }
// //
// //   Future<void> deleteForEveryone(String messageId) {
// //     return _remote.deleteMessage(messageId, type: "forEveryone");
// //   }
// // }
//
// import '../datasource/chat_remote_datasource.dart';
// import '../models/message_model.dart';
//
// class ChatRepositoryImpl {
//   final ChatRemoteDataSource _remote;
//
//   ChatRepositoryImpl(this._remote);
//
//   Future<String> createConversation(String participantId) {
//     return _remote.createConversation(participantId);
//   }
//
//   Future<List<MessageModel>> loadMessages(String id) {
//     return _remote.loadMessages(id);
//   }
//
//   Future<void> sendMessage(
//       String conversationId,
//       String content, {
//         String? replyTo,
//       }) {
//     return _remote.sendMessage(
//       conversationId,
//       content,
//       replyTo: replyTo,
//     );
//   }
//
//   Future<void> deleteForMe(String messageId) {
//     return _remote.deleteMessage(messageId, type: "forMe");
//   }
//
//   Future<void> deleteForEveryone(String messageId) {
//     return _remote.deleteMessage(messageId, type: "forEveryone");
//   }
// }
import '../datasource/chat_remote_datasource.dart';
import '../models/message_model.dart';

class ChatRepositoryImpl {
  final ChatRemoteDataSource _remote;

  ChatRepositoryImpl(ref)
      : _remote = ChatRemoteDataSource();

  Future<String> createConversation(String participantId) {
    return _remote.createConversation(participantId);
  }

  Future<List<MessageModel>> loadMessages(String id) {
    return _remote.loadMessages(id);
  }

  Future<void> sendMessage(
      String conversationId,
      String content, {
        String? replyTo,
      }) {
    return _remote.sendMessage(
      conversationId,
      content,
      replyTo: replyTo,
    );
  }

  Future<void> editMessage(
      String messageId, String content) {
    return _remote.editMessage(messageId, content);
  }

  Future<void> deleteMessage(
      String messageId, {
        required String type,
      }) {
    return _remote.deleteMessage(messageId, type: type);
  }
}