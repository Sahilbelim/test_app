// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../contacts/presentation/provider/contacts_provider.dart';
//
// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final contactsState = ref.watch(contactsProvider);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Chats"),
//       ),
//       body: contactsState.when(
//         loading: () =>
//         const Center(child: CircularProgressIndicator()),
//         error: (err, _) =>
//             Center(child: Text("Error: $err")),
//         data: (contacts) {
//           if (contacts.isEmpty) {
//             return const Center(
//               child: Text("No Contacts Yet"),
//             );
//           }
//
//           return ListView.builder(
//             itemCount: contacts.length,
//             itemBuilder: (context, index) {
//               final contact = contacts[index];
//
//               return ListTile(
//                 leading: CircleAvatar(
//                   child: Text(contact.name[0]),
//                 ),
//                 title: Text(contact.name),
//                 subtitle: Text(contact.email),
//                 onTap: () {
//                   // Next: open chat screen
//                 },
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
//
// import 'package:chatapp/features/chat/presentation/screens/chat_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';
// import '../contacts/presentation/provider/contacts_provider.dart';
// import '../chat/presentation/screens/chat_screen.dart';
// import '../auth/presentation/provider/auth_provider.dart';
//
// class HomeScreen extends ConsumerWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final contactsState = ref.watch(contactsProvider);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Chats"),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             // onPressed: () async {
//             //   await ref.read(authProvider.notifier).logout();
//             //   if (context.mounted) {
//             //     Navigator.pushReplacementNamed(context, "/login");
//             //   }
//             // },
//             // onPressed: () async {
//             //   await ref.read(authProvider.notifier).logout();
//             //   if (context.mounted) {
//             //     context.go("/login");
//             //   }
//             // },
//             onPressed: () async {
//               await ref.read(authProvider.notifier).logout();
//               if (context.mounted) {
//                 context.go("/login");
//               }
//             },
//           ),
//         ],
//       ),
//       body: contactsState.when(
//         loading: () =>
//         const Center(child: CircularProgressIndicator()),
//         error: (err, _) =>
//             Center(child: Text("Error: $err")),
//         data: (contacts) {
//           if (contacts.isEmpty) {
//             return const Center(
//               child: Text(
//                 "No Contacts Yet",
//                 style: TextStyle(fontSize: 16),
//               ),
//             );
//           }
//
//           return ListView.separated(
//             itemCount: contacts.length,
//             separatorBuilder: (_, __) => const Divider(height: 1),
//             itemBuilder: (context, index) {
//               final contact = contacts[index];
//
//               return ListTile(
//                 leading: CircleAvatar(
//                   child: Text(
//                     contact.name[0].toUpperCase(),
//                   ),
//                 ),
//                 title: Text(
//                   contact.name,
//                   style: const TextStyle(
//                       fontWeight: FontWeight.w600),
//                 ),
//                 subtitle: Text(contact.email),
//                 trailing: const Icon(Icons.chevron_right),
//                 onTap: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => ChatScreen(
//                         participantId: contact.id,
//                         name: contact.name,
//                       ),
//                     ),
//                   );
//                 },
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }


import 'package:chatapp/features/auth/presentation/provider/auth_provider.dart';
import 'package:chatapp/features/contacts/presentation/provider/contacts_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../contacts/presentation/provider/contacts_provider.dart';
import '../auth/presentation/provider/auth_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final contactsState = ref.watch(contactsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Chats"),
        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.logout),
        //     onPressed: () async {
        //       await ref.read(authProvider.notifier).logout();
        //       if (context.mounted) {
        //         context.go("/login");
        //       }
        //     },
        //   ),
        // ],

        // actions: [
        //   IconButton(
        //     icon: const Icon(Icons.person_add),
        //     onPressed: () {
        //       context.go("/search");
        //     },
        //   ),
        //   IconButton(
        //     icon: const Icon(Icons.logout),
        //     onPressed: () async {
        //       await ref.read(authProvider.notifier).logout();
        //       if (context.mounted) {
        //         context.go("/login");
        //       }
        //     },
        //   ),
        // ],
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              context.push("/pending");
            },
          ),
          IconButton(
            icon: const Icon(Icons.person_add),
            onPressed: () {
              context.push("/search");
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await ref.read(authProvider.notifier).logout();
              if (context.mounted) {
                context.go("/login");
              }
            },
          ),
        ],
      ),
      body: contactsState.when(
        loading: () =>
        const Center(child: CircularProgressIndicator()),
        error: (err, _) =>
            Center(child: Text("Error: $err")),
        data: (contacts) {
          if (contacts.isEmpty) {
            return const Center(
              child: Text(
                "No Contacts Yet",
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return ListView.separated(
            itemCount: contacts.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final contact = contacts[index];

              return ListTile(
                leading: CircleAvatar(
                  child: Text(
                    contact.name[0].toUpperCase(),
                  ),
                ),
                title: Text(
                  contact.name,
                  style:
                  const TextStyle(fontWeight: FontWeight.w600),
                ),
                subtitle: Text(contact.email),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  context.push(
                    "/chat/${contact.id}/${contact.name}",
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}