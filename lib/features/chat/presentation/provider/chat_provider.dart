// import 'package:chatapp/core/network/socket_service.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../data/datasource/chat_remote_datasource.dart';
// import '../../data/repository/chat_repository_impl.dart';
// import '../../data/models/message_model.dart';
//
// final chatRepositoryProvider =
// Provider((ref) => ChatRepositoryImpl(ChatRemoteDataSource()));
//
// final chatProvider = StateNotifierProvider<
//     ChatNotifier, AsyncValue<List<MessageModel>>>(
//       (ref) => ChatNotifier(ref.read(chatRepositoryProvider)),
// );
//
// // class ChatNotifier extends StateNotifier<AsyncValue<List<MessageModel>>> {
// //   final ChatRepositoryImpl _repository;
// //
// //   ChatNotifier(this._repository)
// //       : super(const AsyncValue.loading());
// //
// //   String? conversationId;
// //
// //   // Future<void> initChat(String participantId) async {
// //   //   try {
// //   //     conversationId =
// //   //     await _repository.createConversation(participantId);
// //   //     SocketService().emit("joinConversation", conversationId);
// //   //     final messages =
// //   //     await _repository.loadMessages(conversationId!);
// //   //
// //   //     state = AsyncValue.data(messages);
// //   //   } catch (e) {
// //   //     state = AsyncValue.error(e.toString(), StackTrace.current);
// //   //   }
// //   // }
// //
// //   // Future<void> initChat(String participantId) async {
// //   //   try {
// //   //     conversationId =
// //   //     await _repository.createConversation(participantId);
// //   //
// //   //     SocketService().emit("joinConversation", conversationId);
// //   //
// //   //     final messages =
// //   //     await _repository.loadMessages(conversationId!);
// //   //
// //   //     state = AsyncValue.data(messages);
// //   //
// //   //     SocketService().on("newMessage", (data) {
// //   //       final newMessage =
// //   //       MessageModel.fromJson(data);
// //   //
// //   //       final currentMessages =
// //   //           state.value ?? [];
// //   //
// //   //       state = AsyncValue.data([
// //   //         ...currentMessages,
// //   //         newMessage,
// //   //       ]);
// //   //     });
// //   //
// //   //   } catch (e) {
// //   //     state = AsyncValue.error(e.toString(), StackTrace.current);
// //   //   }
// //   // }
// //   String? _currentConversationId;
// //   Future<void> initChat(String participantId) async {
// //     state = const AsyncValue.loading();
// //
// //     try {
// //       // 1️⃣ Create or get conversation
// //       final conversationId =
// //       await _repository.createConversation(participantId);
// //
// //       _currentConversationId = conversationId;
// //
// //       // 2️⃣ Load messages
// //       final messages =
// //       await _repository.loadMessages(conversationId);
// //
// //       state = AsyncValue.data(messages);
// //     } catch (e, st) {
// //       state = AsyncValue.error(e, st);
// //     }
// //   }
// //
// //   // Future<void> send(String text) async {
// //   //   if (conversationId == null) return;
// //   //
// //   //   await _repository.sendMessage(conversationId!, text);
// //   //
// //   //   final updated =
// //   //   await _repository.loadMessages(conversationId!);
// //   //
// //   //   state = AsyncValue.data(updated);
// //   // }
// //
// //   Future<void> send(String text) async {
// //     if (conversationId == null) return;
// //
// //     SocketService().emit("sendMessage", {
// //       "conversationId": conversationId,
// //       "content": text,
// //       "type": "text",
// //     });
// //   }
// // }
// //
//
// //
// // class ChatNotifier extends StateNotifier<AsyncValue<List<MessageModel>>> {
// //   final ChatRepositoryImpl _repository;
// //
// //   ChatNotifier(this._repository)
// //       : super(const AsyncValue.loading());
// //
// //   String? _conversationId;
// //
// //   Future<void> initChat(String participantId) async {
// //     state = const AsyncValue.loading();
// //
// //     try {
// //       // 1️⃣ Create or get conversation
// //       _conversationId =
// //       await _repository.createConversation(participantId);
// //
// //       // 2️⃣ Load messages
// //       final messages =
// //       await _repository.loadMessages(_conversationId!);
// //
// //       state = AsyncValue.data(messages);
// //     } catch (e, st) {
// //       state = AsyncValue.error(e, st);
// //     }
// //   }
// //
// //   Future<void> send(String text) async {
// //     if (_conversationId == null) return;
// //
// //     try {
// //       await _repository.sendMessage(
// //           _conversationId!, text);
// //
// //       // Reload messages after sending
// //       final updated =
// //       await _repository.loadMessages(_conversationId!);
// //
// //       state = AsyncValue.data(updated);
// //     } catch (e, st) {
// //       state = AsyncValue.error(e, st);
// //     }
// //   }
// // }
//
// // class ChatNotifier extends StateNotifier<AsyncValue<List<MessageModel>>> {
// //   final ChatRepositoryImpl _repository;
// //
// //   ChatNotifier(this._repository)
// //       : super(const AsyncValue.loading());
// //
// //   String? _conversationId;
// //
// //   Future<void> initChat(String participantId) async {
// //     state = const AsyncValue.loading();
// //
// //     try {
// //       print("Creating conversation with: $participantId");
// //
// //       _conversationId =
// //       await _repository.createConversation(participantId);
// //
// //       print("Conversation ID: $_conversationId");
// //
// //       final messages =
// //       await _repository.loadMessages(_conversationId!);
// //
// //       state = AsyncValue.data(messages);
// //     } catch (e, st) {
// //       print("Chat error: $e");
// //       state = AsyncValue.error(e, st);
// //     }
// //   }
// //
// //   // Future<void> send(String text) async {
// //   //   if (_conversationId == null) return;
// //   //
// //   //   try {
// //   //     await _repository.sendMessage(
// //   //         _conversationId!, text);
// //   //
// //   //     final updated =
// //   //     await _repository.loadMessages(_conversationId!);
// //   //
// //   //     state = AsyncValue.data(updated);
// //   //   } catch (e, st) {
// //   //     state = AsyncValue.error(e, st);
// //   //   }
// //   // }
// //
// //   Future<void> send(String text, {String? replyTo}) async {
// //     if (_conversationId == null) return;
// //
// //     try {
// //       await _repository.sendMessage(
// //         _conversationId!,
// //         text,
// //         replyTo: replyTo,
// //       );
// //
// //       final updated =
// //       await _repository.loadMessages(_conversationId!);
// //
// //       state = AsyncValue.data(updated);
// //     } catch (e, st) {
// //       state = AsyncValue.error(e, st);
// //     }
// //   }
// // }
//
//
// class ChatNotifier
//     extends StateNotifier<AsyncValue<List<MessageModel>>> {
//   final ChatRepositoryImpl _repository;
//
//   ChatNotifier(this._repository)
//       : super(const AsyncValue.loading());
//
//   String? _conversationId;
//
//   Future<void> initChat(String participantId) async {
//     state = const AsyncValue.loading();
//
//     try {
//       _conversationId =
//       await _repository.createConversation(participantId);
//
//       final messages =
//       await _repository.loadMessages(_conversationId!);
//
//       state = AsyncValue.data(messages);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//   Future<void> send(String text, {String? replyTo}) async {
//     if (_conversationId == null) return;
//
//     try {
//       await _repository.sendMessage(
//         _conversationId!,
//         text,
//         replyTo: replyTo,
//       );
//
//       final updated =
//       await _repository.loadMessages(_conversationId!);
//
//       state = AsyncValue.data(updated);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//   /// ✅ DELETE FOR ME
//   Future<void> deleteForMe(String messageId) async {
//     if (_conversationId == null) return;
//
//     try {
//       await _repository.deleteForMe(messageId);
//
//       final updated =
//       await _repository.loadMessages(_conversationId!);
//
//       state = AsyncValue.data(updated);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//   /// ✅ DELETE FOR EVERYONE
//   Future<void> deleteForEveryone(String messageId) async {
//     if (_conversationId == null) return;
//
//     try {
//       await _repository.deleteForEveryone(messageId);
//
//       final updated =
//       await _repository.loadMessages(_conversationId!);
//
//       state = AsyncValue.data(updated);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
// }
//
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../data/datasource/chat_remote_datasource.dart';
// import '../../data/repository/chat_repository_impl.dart';
// import '../../data/models/message_model.dart';
//
// final chatRepositoryProvider =
// Provider((ref) => ChatRepositoryImpl(ChatRemoteDataSource()));
//
// final chatProvider = StateNotifierProvider<
//     ChatNotifier, AsyncValue<List<MessageModel>>>(
//       (ref) => ChatNotifier(ref.read(chatRepositoryProvider)),
// );
//
// class ChatNotifier
//     extends StateNotifier<AsyncValue<List<MessageModel>>> {
//   final ChatRepositoryImpl _repository;
//
//   ChatNotifier(this._repository)
//       : super(const AsyncValue.loading());
//
//   String? _conversationId;
//
//   Future<void> initChat(String participantId) async {
//     state = const AsyncValue.loading();
//
//     try {
//       _conversationId =
//       await _repository.createConversation(participantId);
//
//       final messages =
//       await _repository.loadMessages(_conversationId!);
//
//       state = AsyncValue.data(messages);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
//
//   Future<void> send(String text, {String? replyTo}) async {
//     if (_conversationId == null) return;
//
//     await _repository.sendMessage(
//       _conversationId!,
//       text,
//       replyTo: replyTo,
//     );
//
//     final updated =
//     await _repository.loadMessages(_conversationId!);
//
//     state = AsyncValue.data(updated);
//   }
//
//   Future<void> deleteForMe(String messageId) async {
//     if (_conversationId == null) return;
//
//     await _repository.deleteForMe(messageId);
//
//     final updated =
//     await _repository.loadMessages(_conversationId!);
//
//     state = AsyncValue.data(updated);
//   }
//
//   Future<void> deleteForEveryone(String messageId) async {
//     if (_conversationId == null) return;
//
//     await _repository.deleteForEveryone(messageId);
//
//     final updated =
//     await _repository.loadMessages(_conversationId!);
//
//     state = AsyncValue.data(updated);
//   }
// }

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/repository/chat_repository_impl.dart';
import '../../data/models/message_model.dart';

final chatRepositoryProvider =
Provider((ref) => ChatRepositoryImpl(ref));

final chatProvider = StateNotifierProvider<
    ChatNotifier, AsyncValue<List<MessageModel>>>(
      (ref) => ChatNotifier(ref.read(chatRepositoryProvider)),
);

class ChatNotifier
    extends StateNotifier<AsyncValue<List<MessageModel>>> {
  final ChatRepositoryImpl _repository;

  ChatNotifier(this._repository)
      : super(const AsyncValue.loading());

  String? _conversationId;

  Future<void> initChat(String participantId) async {
    state = const AsyncValue.loading();

    try {
      _conversationId =
      await _repository.createConversation(participantId);

      final messages =
      await _repository.loadMessages(_conversationId!);

      state = AsyncValue.data(messages);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> send(String text, {String? replyTo}) async {
    if (_conversationId == null) return;

    await _repository.sendMessage(
      _conversationId!,
      text,
      replyTo: replyTo,
    );

    final updated =
    await _repository.loadMessages(_conversationId!);

    state = AsyncValue.data(updated);
  }

  /// ✅ ADD THIS (YOUR ERROR FIX)
  Future<void> editMessage(
      String messageId, String content) async {
    if (_conversationId == null) return;

    await _repository.editMessage(messageId, content);

    final updated =
    await _repository.loadMessages(_conversationId!);

    state = AsyncValue.data(updated);
  }

  Future<void> deleteForMe(String messageId) async {
    if (_conversationId == null) return;

    await _repository.deleteMessage(
      messageId,
      type: "forMe",
    );

    final updated =
    await _repository.loadMessages(_conversationId!);

    state = AsyncValue.data(updated);
  }

  Future<void> deleteForEveryone(String messageId) async {
    if (_conversationId == null) return;

    await _repository.deleteMessage(
      messageId,
      type: "forEveryone",
    );

    final updated =
    await _repository.loadMessages(_conversationId!);

    state = AsyncValue.data(updated);
  }
}