// // // import 'package:flutter/material.dart';
// // // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // // import '../provider/chat_provider.dart';
// // //
// // // class ChatScreen extends ConsumerStatefulWidget {
// // //   final String participantId;
// // //   final String name;
// // //
// // //   const ChatScreen({
// // //     super.key,
// // //     required this.participantId,
// // //     required this.name,
// // //   });
// // //
// // //   @override
// // //   ConsumerState<ChatScreen> createState() => _ChatScreenState();
// // // }
// // //
// // // class _ChatScreenState extends ConsumerState<ChatScreen> {
// // //   final controller = TextEditingController();
// // //
// // //   @override
// // //   void initState() {
// // //     super.initState();
// // //     Future.microtask(() {
// // //       ref
// // //           .read(chatProvider.notifier)
// // //           .initChat(widget.participantId);
// // //     });
// // //   }
// // //
// // //   @override
// // //   Widget build(BuildContext context) {
// // //     final chatState = ref.watch(chatProvider);
// // //
// // //     return Scaffold(
// // //       appBar: AppBar(
// // //         title: Text(widget.name),
// // //       ),
// // //       body: Column(
// // //         children: [
// // //           Expanded(
// // //             child: chatState.when(
// // //               loading: () =>
// // //               const Center(child: CircularProgressIndicator()),
// // //               error: (err, _) =>
// // //                   Center(child: Text("Error: $err")),
// // //               data: (messages) {
// // //                 return ListView.builder(
// // //                   reverse: true,
// // //                   itemCount: messages.length,
// // //                   itemBuilder: (context, index) {
// // //                     final msg =
// // //                     messages[messages.length - 1 - index];
// // //
// // //                     return ListTile(
// // //                       title: Text(msg.content),
// // //                       subtitle:
// // //                       Text(msg.createdAt.toString()),
// // //                     );
// // //                   },
// // //                 );
// // //               },
// // //             ),
// // //           ),
// // //           Row(
// // //             children: [
// // //               Expanded(
// // //                 child: TextField(
// // //                   controller: controller,
// // //                   decoration: const InputDecoration(
// // //                       hintText: "Type message"),
// // //                 ),
// // //               ),
// // //               IconButton(
// // //                 icon: const Icon(Icons.send),
// // //                 onPressed: () {
// // //                   final text = controller.text.trim();
// // //                   if (text.isNotEmpty) {
// // //                     ref
// // //                         .read(chatProvider.notifier)
// // //                         .send(text);
// // //                     controller.clear();
// // //                   }
// // //                 },
// // //               )
// // //             ],
// // //           )
// // //         ],
// // //       ),
// // //     );
// // //   }
// // // }
// //
// // import 'package:flutter/material.dart';
// // import 'package:flutter_riverpod/flutter_riverpod.dart';
// // import 'package:go_router/go_router.dart';
// // import '../../../auth/presentation/provider/auth_provider.dart';
// // import '../provider/chat_provider.dart';
// //
// // class ChatScreen extends ConsumerStatefulWidget {
// //   final String participantId;
// //   final String name;
// //
// //   const ChatScreen({
// //     super.key,
// //     required this.participantId,
// //     required this.name,
// //   });
// //
// //
// //
// //   @override
// //   ConsumerState<ChatScreen> createState() => _ChatScreenState();
// // }
// //
// // class _ChatScreenState extends ConsumerState<ChatScreen> {
// //   final controller = TextEditingController();
// //   final scrollController = ScrollController();
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     Future.microtask(() {
// //       ref
// //           .read(chatProvider.notifier)
// //           .initChat(widget.participantId);
// //     });
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     final chatState = ref.watch(chatProvider);
// //     final currentUser =
// //         ref.watch(authProvider).value;
// //
// //     return Scaffold(
// //       // appBar: AppBar(
// //       //   title: Text(widget.name),
// //       // ),
// //       appBar: AppBar(
// //         leading: IconButton(
// //           icon: const Icon(Icons.arrow_back),
// //           onPressed: () {
// //             context.pop();
// //           },
// //         ),
// //         title: Text(widget.name),
// //       ),
// //       body: Column(
// //         children: [
// //           Expanded(
// //             child: chatState.when(
// //               loading: () =>
// //               const Center(child: CircularProgressIndicator()),
// //               error: (err, _) =>
// //                   Center(child: Text("Error: $err")),
// //               data: (messages) {
// //                 return ListView.builder(
// //                   controller: scrollController,
// //                   reverse: true,
// //                   padding: const EdgeInsets.all(12),
// //                   itemCount: messages.length,
// //                   // itemBuilder: (context, index) {
// //                   //   final msg =
// //                   //   messages[messages.length - 1 - index];
// //                   //
// //                   //   final isMe =
// //                   //       msg.senderId == currentUser?.id;
// //                   //
// //                   //   return Align(
// //                   //     alignment: isMe
// //                   //         ? Alignment.centerRight
// //                   //         : Alignment.centerLeft,
// //                   //     child: Container(
// //                   //       margin:
// //                   //       const EdgeInsets.symmetric(
// //                   //           vertical: 4),
// //                   //       padding:
// //                   //       const EdgeInsets.symmetric(
// //                   //           horizontal: 14,
// //                   //           vertical: 10),
// //                   //       constraints:
// //                   //       const BoxConstraints(
// //                   //           maxWidth: 280),
// //                   //       decoration: BoxDecoration(
// //                   //         color: isMe
// //                   //             ? Colors.blue
// //                   //             : Colors.grey.shade300,
// //                   //         borderRadius:
// //                   //         BorderRadius.only(
// //                   //           topLeft:
// //                   //           const Radius.circular(16),
// //                   //           topRight:
// //                   //           const Radius.circular(16),
// //                   //           bottomLeft: isMe
// //                   //               ? const Radius.circular(16)
// //                   //               : const Radius.circular(4),
// //                   //           bottomRight: isMe
// //                   //               ? const Radius.circular(4)
// //                   //               : const Radius.circular(16),
// //                   //         ),
// //                   //       ),
// //                   //       child: Column(
// //                   //         crossAxisAlignment:
// //                   //         CrossAxisAlignment.end,
// //                   //         children: [
// //                   //           Text(
// //                   //             msg.content,
// //                   //             style: TextStyle(
// //                   //               color: isMe
// //                   //                   ? Colors.white
// //                   //                   : Colors.black,
// //                   //             ),
// //                   //           ),
// //                   //           const SizedBox(height: 4),
// //                   //           Text(
// //                   //             msg.isEdited
// //                   //                 ? "edited"
// //                   //                 : "",
// //                   //             style: TextStyle(
// //                   //               fontSize: 10,
// //                   //               color: isMe
// //                   //                   ? Colors.white70
// //                   //                   : Colors.black54,
// //                   //             ),
// //                   //           ),
// //                   //         ],
// //                   //       ),
// //                   //     ),
// //                   //   );
// //                   // },
// //
// //                     itemBuilder: (context, index) {
// //                       final msg =
// //                       messages[messages.length - 1 - index];
// //
// //                       final isMe =
// //                           msg.senderId == currentUser?.id;
// //
// //                       final isSeen =
// //                       msg.seenBy.contains(currentUser?.id);
// //
// //                       return GestureDetector(
// //                         onLongPress: () {
// //                           _showMessageOptions(context, msg, isMe);
// //                         },
// //                         child: Align(
// //                           alignment:
// //                           isMe ? Alignment.centerRight : Alignment.centerLeft,
// //                           child: Container(
// //                             margin: const EdgeInsets.symmetric(vertical: 6),
// //                             padding: const EdgeInsets.all(12),
// //                             constraints: const BoxConstraints(maxWidth: 280),
// //                             decoration: BoxDecoration(
// //                               color: isMe
// //                                   ? Colors.blue.shade600
// //                                   : Colors.grey.shade300,
// //                               borderRadius: BorderRadius.only(
// //                                 topLeft: const Radius.circular(16),
// //                                 topRight: const Radius.circular(16),
// //                                 bottomLeft:
// //                                 isMe ? const Radius.circular(16) : const Radius.circular(4),
// //                                 bottomRight:
// //                                 isMe ? const Radius.circular(4) : const Radius.circular(16),
// //                               ),
// //                             ),
// //                             child: Column(
// //                               crossAxisAlignment: CrossAxisAlignment.end,
// //                               children: [
// //                                 if (msg.replyTo != null)
// //                                   Container(
// //                                     padding: const EdgeInsets.all(6),
// //                                     margin: const EdgeInsets.only(bottom: 6),
// //                                     decoration: BoxDecoration(
// //                                       color: Colors.black12,
// //                                       borderRadius: BorderRadius.circular(6),
// //                                     ),
// //                                     child: const Text(
// //                                       "Replying...",
// //                                       style: TextStyle(fontSize: 12),
// //                                     ),
// //                                   ),
// //                                 Text(
// //                                   msg.deletedForEveryone
// //                                       ? "This message was deleted"
// //                                       : msg.content,
// //                                   style: TextStyle(
// //                                     color: isMe ? Colors.white : Colors.black,
// //                                   ),
// //                                 ),
// //                                 const SizedBox(height: 4),
// //                                 Row(
// //                                   mainAxisSize: MainAxisSize.min,
// //                                   children: [
// //                                     if (msg.isEdited)
// //                                       const Text(
// //                                         "edited ",
// //                                         style: TextStyle(fontSize: 10),
// //                                       ),
// //                                     if (isMe)
// //                                       Icon(
// //                                         isSeen
// //                                             ? Icons.done_all
// //                                             : Icons.done,
// //                                         size: 16,
// //                                         color: isSeen
// //                                             ? Colors.lightBlueAccent
// //                                             : Colors.white70,
// //                                       ),
// //                                   ],
// //                                 )
// //                               ],
// //                             ),
// //                           ),
// //                         ),
// //                       );
// //                     }
// //                 );
// //               },
// //             ),
// //           ),
// //           SafeArea(
// //             child: Row(
// //               children: [
// //                 Expanded(
// //                   child: Padding(
// //                     padding:
// //                     const EdgeInsets.symmetric(
// //                         horizontal: 8),
// //                     child: TextField(
// //                       controller: controller,
// //                       decoration:
// //                       const InputDecoration(
// //                         hintText: "Type message",
// //                         border:
// //                         OutlineInputBorder(),
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //                 IconButton(
// //                   icon: const Icon(Icons.send),
// //                   onPressed: () {
// //                     final text =
// //                     controller.text.trim();
// //                     if (text.isNotEmpty) {
// //                       ref
// //                           .read(chatProvider
// //                           .notifier)
// //                           .send(text);
// //                       controller.clear();
// //                     }
// //                   },
// //                 )
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import '../../../auth/presentation/provider/auth_provider.dart';
// import '../provider/chat_provider.dart';
// import '../../data/models/message_model.dart';
//
// class ChatScreen extends ConsumerStatefulWidget {
//   final String participantId;
//   final String name;
//
//   const ChatScreen({
//     super.key,
//     required this.participantId,
//     required this.name,
//   });
//
//   @override
//   ConsumerState<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends ConsumerState<ChatScreen> {
//   final TextEditingController controller = TextEditingController();
//   final ScrollController scrollController = ScrollController();
//
//   MessageModel? replyingTo;
//
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       ref.read(chatProvider.notifier).initChat(widget.participantId);
//     });
//   }
//
//   void _scrollToBottom() {
//     if (scrollController.hasClients) {
//       scrollController.animateTo(
//         0,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }
//
//   void _showMessageOptions(
//       BuildContext context,
//       MessageModel msg,
//       bool isMe,
//       ) {
//     showModalBottomSheet(
//       context: context,
//       builder: (_) => SafeArea(
//         child: Wrap(
//           children: [
//             if (isMe)
//               ListTile(
//                 leading: const Icon(Icons.edit),
//                 title: const Text("Edit"),
//                 onTap: () {
//                   Navigator.pop(context);
//                   controller.text = msg.content;
//                 },
//               ),
//             ListTile(
//               leading: const Icon(Icons.reply),
//               title: const Text("Reply"),
//               onTap: () {
//                 Navigator.pop(context);
//                 setState(() {
//                   replyingTo = msg;
//                 });
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.delete),
//               title: const Text("Delete for me"),
//               onTap: () {
//                 Navigator.pop(context);
//                 ref.read(chatProvider.notifier).deleteForMe(msg.id);
//               },
//             ),
//             if (isMe)
//               ListTile(
//                 leading: const Icon(Icons.delete_forever),
//                 title: const Text("Delete for everyone"),
//                 onTap: () {
//                   Navigator.pop(context);
//                   ref.read(chatProvider.notifier).deleteForEveryone(msg.id);
//                 },
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildMessageBubble(
//       MessageModel msg,
//       bool isMe,
//       String? currentUserId,
//       ) {
//     final isSeen = msg.seenBy.contains(currentUserId);
//
//     return GestureDetector(
//       onLongPress: () => _showMessageOptions(context, msg, isMe),
//       child: Align(
//         alignment:
//         isMe ? Alignment.centerRight : Alignment.centerLeft,
//         child: Container(
//           margin: const EdgeInsets.symmetric(vertical: 6),
//           padding: const EdgeInsets.all(12),
//           constraints: const BoxConstraints(maxWidth: 300),
//           decoration: BoxDecoration(
//             color: isMe
//                 ? Colors.blue.shade600
//                 : Colors.grey.shade300,
//             borderRadius: BorderRadius.only(
//               topLeft: const Radius.circular(16),
//               topRight: const Radius.circular(16),
//               bottomLeft:
//               isMe ? const Radius.circular(16) : const Radius.circular(4),
//               bottomRight:
//               isMe ? const Radius.circular(4) : const Radius.circular(16),
//             ),
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               if (msg.replyTo != null)
//                 Container(
//                   margin: const EdgeInsets.only(bottom: 6),
//                   padding: const EdgeInsets.all(6),
//                   decoration: BoxDecoration(
//                     color: Colors.black12,
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   child: const Text(
//                     "Replying to message",
//                     style: TextStyle(fontSize: 12),
//                   ),
//                 ),
//               Text(
//                 msg.deletedForEveryone
//                     ? "This message was deleted"
//                     : msg.content,
//                 style: TextStyle(
//                   color: isMe ? Colors.white : Colors.black,
//                 ),
//               ),
//               const SizedBox(height: 4),
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   if (msg.isEdited)
//                     const Text(
//                       "edited ",
//                       style: TextStyle(fontSize: 10),
//                     ),
//                   if (isMe)
//                     Icon(
//                       isSeen
//                           ? Icons.done_all
//                           : Icons.done,
//                       size: 16,
//                       color: isSeen
//                           ? Colors.lightBlueAccent
//                           : Colors.white70,
//                     ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final chatState = ref.watch(chatProvider);
//     final currentUser = ref.watch(authProvider).value;
//     final currentUserId = currentUser?.id;
//
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => context.pop(),
//         ),
//         title: Text(widget.name),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: chatState.when(
//               loading: () =>
//               const Center(child: CircularProgressIndicator()),
//               error: (err, _) =>
//                   Center(child: Text("Error: $err")),
//               data: (messages) {
//                 if (messages.isEmpty) {
//                   return const Center(
//                     child: Text("No messages yet"),
//                   );
//                 }
//
//                 return ListView.builder(
//                   controller: scrollController,
//                   reverse: true,
//                   padding: const EdgeInsets.all(12),
//                   itemCount: messages.length,
//                   itemBuilder: (context, index) {
//                     final msg =
//                     messages[messages.length - 1 - index];
//                     final isMe =
//                         msg.senderId == currentUserId;
//
//                     return _buildMessageBubble(
//                         msg, isMe, currentUserId);
//                   },
//                 );
//               },
//             ),
//           ),
//
//           /// 🔁 Reply Preview
//           if (replyingTo != null)
//             Container(
//               padding: const EdgeInsets.all(8),
//               color: Colors.grey.shade200,
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Text(
//                       "Replying: ${replyingTo!.content}",
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.close),
//                     onPressed: () {
//                       setState(() {
//                         replyingTo = null;
//                       });
//                     },
//                   )
//                 ],
//               ),
//             ),
//
//           /// 🔽 Input Area
//           SafeArea(
//             child: Row(
//               children: [
//                 Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8),
//                     child: TextField(
//                       controller: controller,
//                       decoration: const InputDecoration(
//                         hintText: "Type message",
//                         border: OutlineInputBorder(),
//                       ),
//                     ),
//                   ),
//                 ),
//                 IconButton(
//                   icon: const Icon(Icons.send),
//                   onPressed: () async {
//                     final text = controller.text.trim();
//                     if (text.isEmpty) return;
//
//                     await ref
//                         .read(chatProvider.notifier)
//                         .send(text, replyTo: replyingTo?.id);
//
//                     controller.clear();
//
//                     setState(() {
//                       replyingTo = null;
//                     });
//
//                     _scrollToBottom();
//                   },
//                 )
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import '../../../auth/presentation/provider/auth_provider.dart';
// import '../provider/chat_provider.dart';
// import '../../data/models/message_model.dart';
//
// class ChatScreen extends ConsumerStatefulWidget {
//   final String participantId;
//   final String name;
//
//   const ChatScreen({
//     super.key,
//     required this.participantId,
//     required this.name,
//   });
//
//   @override
//   ConsumerState<ChatScreen> createState() => _ChatScreenState();
// }
//
// class _ChatScreenState extends ConsumerState<ChatScreen> {
//   final TextEditingController controller = TextEditingController();
//   final ScrollController scrollController = ScrollController();
//
//   MessageModel? replyingTo;
//
//   @override
//   void initState() {
//     super.initState();
//     Future.microtask(() {
//       ref.read(chatProvider.notifier).initChat(widget.participantId);
//     });
//   }
//
//   void _scrollToBottom() {
//     if (scrollController.hasClients) {
//       scrollController.animateTo(
//         0,
//         duration: const Duration(milliseconds: 300),
//         curve: Curves.easeOut,
//       );
//     }
//   }
//
//   void _showMessageOptions(
//       BuildContext context,
//       MessageModel msg,
//       bool isMe,
//       ) {
//     showModalBottomSheet(
//       context: context,
//       builder: (_) => SafeArea(
//         child: Wrap(
//           children: [
//             if (isMe)
//               ListTile(
//                 leading: const Icon(Icons.edit),
//                 title: const Text("Edit"),
//                 onTap: () {
//                   Navigator.pop(context);
//                   controller.text = msg.content;
//                 },
//               ),
//             ListTile(
//               leading: const Icon(Icons.reply),
//               title: const Text("Reply"),
//               onTap: () {
//                 Navigator.pop(context);
//                 setState(() {
//                   replyingTo = msg;
//                 });
//               },
//             ),
//             ListTile(
//               leading: const Icon(Icons.delete),
//               title: const Text("Delete for me"),
//               onTap: () {
//                 Navigator.pop(context);
//                 ref.read(chatProvider.notifier).deleteForMe(msg.id);
//               },
//             ),
//             if (isMe)
//               ListTile(
//                 leading: const Icon(Icons.delete_forever),
//                 title: const Text("Delete for everyone"),
//                 onTap: () {
//                   Navigator.pop(context);
//                   ref.read(chatProvider.notifier).deleteForEveryone(msg.id);
//                 },
//               ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _buildMessageBubble(
//       MessageModel msg,
//       bool isMe,
//       String? currentUserId,
//       ) {
//     final isSeen = msg.seenBy.contains(currentUserId);
//
//     final bubbleColor =
//     isMe ? const Color(0xFFDCF8C6) : Colors.white;
//
//     return GestureDetector(
//       onLongPress: () => _showMessageOptions(context, msg, isMe),
//       child: Align(
//         alignment:
//         isMe ? Alignment.centerRight : Alignment.centerLeft,
//         child: Container(
//           margin: const EdgeInsets.symmetric(vertical: 4),
//           padding: const EdgeInsets.symmetric(
//               horizontal: 12, vertical: 8),
//           constraints: const BoxConstraints(maxWidth: 300),
//           decoration: BoxDecoration(
//             color: bubbleColor,
//             borderRadius: BorderRadius.only(
//               topLeft: const Radius.circular(18),
//               topRight: const Radius.circular(18),
//               bottomLeft:
//               isMe ? const Radius.circular(18) : const Radius.circular(4),
//               bottomRight:
//               isMe ? const Radius.circular(4) : const Radius.circular(18),
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.05),
//                 blurRadius: 2,
//               )
//             ],
//           ),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//
//               /// Reply UI
//               if (msg.replyTo != null)
//                 Container(
//                   width: double.infinity,
//                   margin: const EdgeInsets.only(bottom: 6),
//                   padding: const EdgeInsets.all(6),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade200,
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   child: const Text(
//                     "Replying to message",
//                     style: TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w500),
//                   ),
//                 ),
//
//               /// Message text
//               Text(
//                 msg.deletedForEveryone
//                     ? "This message was deleted"
//                     : msg.content,
//                 style: const TextStyle(
//                   color: Colors.black87,
//                   fontSize: 15,
//                 ),
//               ),
//
//               const SizedBox(height: 4),
//
//               /// Time + Tick
//               Row(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   if (msg.createdAt != null)
//                     Text(
//                       "${msg.createdAt!.hour}:${msg.createdAt!.minute.toString().padLeft(2, '0')}",
//                       style: const TextStyle(
//                           fontSize: 10,
//                           color: Colors.grey),
//                     ),
//                   const SizedBox(width: 4),
//                   if (msg.isEdited)
//                     const Text(
//                       "edited",
//                       style: TextStyle(
//                           fontSize: 10,
//                           color: Colors.grey),
//                     ),
//                   const SizedBox(width: 4),
//                   if (isMe)
//                     Icon(
//                       isSeen
//                           ? Icons.done_all
//                           : Icons.done,
//                       size: 16,
//                       color: isSeen
//                           ? Colors.blue
//                           : Colors.grey,
//                     ),
//                 ],
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final chatState = ref.watch(chatProvider);
//     final currentUser = ref.watch(authProvider).value;
//     final currentUserId = currentUser?.id;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFECE5DD),
//       appBar: AppBar(
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => context.pop(),
//         ),
//         title: Text(widget.name),
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: chatState.when(
//               loading: () =>
//               const Center(child: CircularProgressIndicator()),
//               error: (err, _) =>
//                   Center(child: Text("Error: $err")),
//               data: (messages) {
//                 if (messages.isEmpty) {
//                   return const Center(
//                     child: Text("No messages yet"),
//                   );
//                 }
//
//                 return ListView.builder(
//                   controller: scrollController,
//                   reverse: true,
//                   padding: const EdgeInsets.all(12),
//                   itemCount: messages.length,
//                   itemBuilder: (context, index) {
//                     final msg =
//                     messages[messages.length - 1 - index];
//
//                     final isMe =
//                         msg.senderId == currentUserId;
//
//                     return _buildMessageBubble(
//                         msg, isMe, currentUserId);
//                   },
//                 );
//               },
//             ),
//           ),
//
//           /// Reply preview above input
//           if (replyingTo != null)
//             Container(
//               padding: const EdgeInsets.all(8),
//               color: Colors.grey.shade300,
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: Text(
//                       "Replying: ${replyingTo!.content}",
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.close),
//                     onPressed: () {
//                       setState(() {
//                         replyingTo = null;
//                       });
//                     },
//                   )
//                 ],
//               ),
//             ),
//
//           /// Input area
//           SafeArea(
//             child: Container(
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 8, vertical: 6),
//               color: Colors.white,
//               child: Row(
//                 children: [
//                   Expanded(
//                     child: TextField(
//                       controller: controller,
//                       decoration: const InputDecoration(
//                         hintText: "Type message",
//                         border: OutlineInputBorder(),
//                       ),
//                     ),
//                   ),
//                   IconButton(
//                     icon: const Icon(Icons.send),
//                     onPressed: () async {
//                       final text = controller.text.trim();
//                       if (text.isEmpty) return;
//
//                       await ref
//                           .read(chatProvider.notifier)
//                           .send(text, replyTo: replyingTo?.id);
//
//                       controller.clear();
//
//                       setState(() {
//                         replyingTo = null;
//                       });
//
//                       _scrollToBottom();
//                     },
//                   )
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../provider/chat_provider.dart';
import '../../data/models/message_model.dart';

class ChatScreen extends ConsumerStatefulWidget {
  final String participantId;
  final String name;

  const ChatScreen({
    super.key,
    required this.participantId,
    required this.name,
  });

  @override
  ConsumerState<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends ConsumerState<ChatScreen> {
  final TextEditingController controller = TextEditingController();
  final ScrollController scrollController = ScrollController();

  MessageModel? replyingTo;
  MessageModel? editingMessage;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(chatProvider.notifier).initChat(widget.participantId);
    });
  }

  void _showMessageOptions(
      MessageModel msg,
      bool isMe,
      ) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            if (isMe)
              ListTile(
                leading: const Icon(Icons.edit),
                title: const Text("Edit"),
                onTap: () {
                  Navigator.pop(context);
                  setState(() {
                    editingMessage = msg;
                    controller.text = msg.content;
                  });
                },
              ),
            ListTile(
              leading: const Icon(Icons.reply),
              title: const Text("Reply"),
              onTap: () {
                Navigator.pop(context);
                setState(() {
                  replyingTo = msg;
                });
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete),
              title: const Text("Delete for me"),
              onTap: () {
                Navigator.pop(context);
                ref.read(chatProvider.notifier).deleteForMe(msg.id);
              },
            ),
            if (isMe)
              ListTile(
                leading: const Icon(Icons.delete_forever),
                title: const Text("Delete for everyone"),
                onTap: () {
                  Navigator.pop(context);
                  ref.read(chatProvider.notifier).deleteForEveryone(msg.id);
                },
              ),
          ],
        ),
      ),
    );
  }

  // Widget _buildBubble(
  //     MessageModel msg,
  //     bool isMe,
  //     String? currentUserId,
  //     )
  // {
  //   final isSeen = msg.seenBy.contains(currentUserId);
  //
  //   return Align(
  //     alignment:
  //     isMe ? Alignment.centerRight : Alignment.centerLeft,
  //     child: GestureDetector(
  //       onLongPress: () => _showMessageOptions(msg, isMe),
  //       child: Container(
  //         margin: const EdgeInsets.symmetric(vertical: 4),
  //         padding: const EdgeInsets.symmetric(
  //             horizontal: 14, vertical: 10),
  //         constraints: const BoxConstraints(maxWidth: 280),
  //         decoration: BoxDecoration(
  //           color: isMe
  //               ? const Color(0xFFDCF8C6)
  //               : Colors.white,
  //           borderRadius: BorderRadius.only(
  //             topLeft: const Radius.circular(16),
  //             topRight: const Radius.circular(16),
  //             bottomLeft:
  //             isMe ? const Radius.circular(16) : const Radius.circular(4),
  //             bottomRight:
  //             isMe ? const Radius.circular(4) : const Radius.circular(16),
  //           ),
  //         ),
  //         child: Column(
  //           crossAxisAlignment:
  //           isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
  //           children: [
  //
  //             /// Reply preview inside bubble
  //             if (msg.replyTo != null)
  //               Container(
  //                 width: double.infinity,
  //                 margin: const EdgeInsets.only(bottom: 6),
  //                 padding: const EdgeInsets.all(6),
  //                 decoration: BoxDecoration(
  //                   color: Colors.grey.shade200,
  //                   borderRadius: BorderRadius.circular(6),
  //                 ),
  //                 child: const Text(
  //                   "Replying to message",
  //                   style: TextStyle(fontSize: 12),
  //                 ),
  //               ),
  //
  //             /// Main message
  //             Text(
  //               msg.deletedForEveryone
  //                   ? "This message was deleted"
  //                   : msg.content,
  //               style: TextStyle(
  //                 fontSize: 15,
  //                 fontStyle: msg.deletedForEveryone
  //                     ? FontStyle.italic
  //                     : FontStyle.normal,
  //                 color: Colors.black87,
  //               ),
  //             ),
  //
  //             const SizedBox(height: 4),
  //
  //             /// Time + status
  //             Row(
  //               mainAxisSize: MainAxisSize.min,
  //               children: [
  //                 if (msg.createdAt != null)
  //                   Text(
  //                     "${msg.createdAt!.hour}:${msg.createdAt!.minute.toString().padLeft(2, '0')}",
  //                     style: const TextStyle(
  //                         fontSize: 10, color: Colors.grey),
  //                   ),
  //                 const SizedBox(width: 4),
  //                 if (msg.isEdited)
  //                   const Text(
  //                     "edited",
  //                     style: TextStyle(
  //                         fontSize: 10, color: Colors.grey),
  //                   ),
  //                 const SizedBox(width: 4),
  //                 if (isMe)
  //                   Icon(
  //                     isSeen
  //                         ? Icons.done_all
  //                         : Icons.done,
  //                     size: 16,
  //                     color:
  //                     isSeen ? Colors.blue : Colors.grey,
  //                   ),
  //               ],
  //             )
  //           ],
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // Widget _buildBubble(
  //     MessageModel msg,
  //     bool isMe,
  //     String? currentUserId,
  //     )
  // {
  //   final isSeen = msg.seenBy.contains(currentUserId);
  //
  //   return Container(
  //     margin: const EdgeInsets.symmetric(vertical: 3),
  //     child: Row(
  //       mainAxisAlignment:
  //       isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
  //       children: [
  //         Container(
  //           padding: const EdgeInsets.symmetric(
  //               horizontal: 12, vertical: 8),
  //           constraints: const BoxConstraints(maxWidth: 280),
  //           decoration: BoxDecoration(
  //             color: isMe
  //                 ? const Color(0xFFDCF8C6)
  //                 : Colors.white,
  //             borderRadius: BorderRadius.circular(16),
  //           ),
  //           child: GestureDetector(
  //             onLongPress: () =>
  //                 _showMessageOptions(msg, isMe),
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //
  //                 /// REPLY PREVIEW
  //                 if (msg.replyTo != null)
  //                   Container(
  //                     margin:
  //                     const EdgeInsets.only(bottom: 6),
  //                     padding: const EdgeInsets.all(6),
  //                     decoration: BoxDecoration(
  //                       color: Colors.grey.shade200,
  //                       borderRadius:
  //                       BorderRadius.circular(6),
  //                     ),
  //                     child: const Text(
  //                       "Replying to message",
  //                       style: TextStyle(fontSize: 12),
  //                     ),
  //                   ),
  //
  //                 /// MESSAGE TEXT
  //                 Text(
  //                   msg.deletedForEveryone
  //                       ? "This message was deleted"
  //                       : msg.content,
  //                   style: TextStyle(
  //                     fontSize: 15,
  //                     fontStyle: msg.deletedForEveryone
  //                         ? FontStyle.italic
  //                         : FontStyle.normal,
  //                   ),
  //                 ),
  //
  //                 const SizedBox(height: 4),
  //
  //                 /// TIME + TICK
  //                 Row(
  //                   mainAxisSize: MainAxisSize.min,
  //                   children: [
  //                     Text(
  //                       "${msg.createdAt?.hour ?? 0}:${(msg.createdAt?.minute ?? 0).toString().padLeft(2, '0')}",
  //                       style: const TextStyle(
  //                           fontSize: 10,
  //                           color: Colors.grey),
  //                     ),
  //                     const SizedBox(width: 4),
  //                     if (msg.isEdited)
  //                       const Text(
  //                         "edited",
  //                         style: TextStyle(
  //                             fontSize: 10,
  //                             color: Colors.grey),
  //                       ),
  //                     const SizedBox(width: 4),
  //                     if (isMe)
  //                       Icon(
  //                         isSeen
  //                             ? Icons.done_all
  //                             : Icons.done,
  //                         size: 16,
  //                         color: isSeen
  //                             ? Colors.blue
  //                             : Colors.grey,
  //                       ),
  //                   ],
  //                 )
  //               ],
  //             ),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Widget _buildBubble(
      MessageModel msg,
      bool isMe,
      String? currentUserId,
      ) {
    final isSeen = msg.seenBy.contains(currentUserId);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment:
        isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            constraints: const BoxConstraints(maxWidth: 280),
            padding: const EdgeInsets.symmetric(
                horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: isMe
                  ? const Color(0xFFDCF8C6)   // Sender (right)
                  : Colors.white,            // Receiver (left)
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(18),
                topRight: const Radius.circular(18),
                bottomLeft: isMe
                    ? const Radius.circular(18)
                    : const Radius.circular(4),
                bottomRight: isMe
                    ? const Radius.circular(4)
                    : const Radius.circular(18),
              ),
            ),
            child: GestureDetector(
              onLongPress: () =>
                  _showMessageOptions(msg, isMe),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// MESSAGE TEXT
                  Text(
                    msg.deletedForEveryone
                        ? "This message was deleted"
                        : msg.content,
                    style: TextStyle(
                      fontSize: 15,
                      fontStyle: msg.deletedForEveryone
                          ? FontStyle.italic
                          : FontStyle.normal,
                    ),
                  ),

                  const SizedBox(height: 4),

                  /// TIME + STATUS
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        "${msg.createdAt?.hour ?? 0}:${(msg.createdAt?.minute ?? 0).toString().padLeft(2, '0')}",
                        style: const TextStyle(
                            fontSize: 10,
                            color: Colors.grey),
                      ),
                      const SizedBox(width: 4),
                      if (msg.isEdited)
                        const Text(
                          "edited",
                          style: TextStyle(
                              fontSize: 10,
                              color: Colors.grey),
                        ),
                      const SizedBox(width: 4),
                      if (isMe)
                        Icon(
                          isSeen
                              ? Icons.done_all
                              : Icons.done,
                          size: 16,
                          color:
                          isSeen ? Colors.blue : Colors.grey,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final chatState = ref.watch(chatProvider);
    final currentUser = ref.watch(authProvider).value;
    final currentUserId = currentUser?.id;

    return Scaffold(
      backgroundColor: const Color(0xFFECE5DD),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(widget.name),
      ),
      body: Column(
        children: [
          Expanded(
            child: chatState.when(
              loading: () =>
              const Center(child: CircularProgressIndicator()),
              error: (err, _) =>
                  Center(child: Text("Error: $err")),
              data: (messages) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (scrollController.hasClients) {
                    scrollController.jumpTo(
                      scrollController.position.maxScrollExtent,
                    );
                  }
                });

                return ListView.builder(
                  controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  itemCount: messages.length,
                  itemBuilder: (context, index) {
                    final msg = messages[index];
                    final isMe = msg.senderId == currentUserId;

                    return _buildBubble(msg, isMe, currentUserId);
                  },
                );

                // return ListView.builder(
                //   reverse: true,
                //   padding: const EdgeInsets.all(12),
                //   itemCount: messages.length,
                //   itemBuilder: (context, index) {
                //
                //     final msg = messages[index];
                //     final isMe =
                //         msg.senderId == currentUserId;
                //
                //     return _buildBubble(
                //         msg, isMe, currentUserId);
                //   },
                // );
              },
            ),
          ),

          /// Reply preview above input
          if (replyingTo != null)
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.grey.shade300,
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Replying: ${replyingTo!.content}",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      setState(() {
                        replyingTo = null;
                      });
                    },
                  )
                ],
              ),
            ),

          /// Input area
          SafeArea(
            child: Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 8, vertical: 6),
              color: Colors.white,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: editingMessage != null
                            ? "Edit message"
                            : "Type message",
                        border: const OutlineInputBorder(),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.send),
                    // onPressed: () async {
                    //   final text = controller.text.trim();
                    //   if (text.isEmpty) return;
                    //
                    //   if (editingMessage != null) {
                    //     await ref
                    //         .read(chatProvider.notifier)
                    //         .editMessage(
                    //         editingMessage!.id, text);
                    //     editingMessage = null;
                    //   } else {
                    //     await ref
                    //         .read(chatProvider.notifier)
                    //         .send(
                    //       text,
                    //       replyTo: replyingTo?.id,
                    //     );
                    //   }
                    //
                    //   controller.clear();
                    //   replyingTo = null;
                    //   setState(() {});
                    // },
                      onPressed: () async {
                        final text = controller.text.trim();
                        if (text.isEmpty) return;

                        if (editingMessage != null) {
                          await ref.read(chatProvider.notifier)
                              .editMessage(editingMessage!.id, text);

                          editingMessage = null;
                        } else {
                          await ref.read(chatProvider.notifier)
                              .send(text, replyTo: replyingTo?.id);
                        }

                        controller.clear();
                        replyingTo = null;

                        setState(() {});
                      }
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}