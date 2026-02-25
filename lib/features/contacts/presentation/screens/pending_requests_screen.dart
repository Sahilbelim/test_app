import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../provider/contacts_provider.dart';

class PendingRequestsScreen extends ConsumerStatefulWidget {
  const PendingRequestsScreen({super.key});

  @override
  ConsumerState<PendingRequestsScreen> createState() =>
      _PendingRequestsScreenState();
}

class _PendingRequestsScreenState
    extends ConsumerState<PendingRequestsScreen> {
  List<Map<String, dynamic>> requests = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    final result =
    await ref.read(contactsProvider.notifier).getPending();

    setState(() {
      requests = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar:
      // AppBar(title: const Text("Pending Requests")),
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        title: const Text("Pending Requests"),
      ),
      body: requests.isEmpty
          ? const Center(
        child: Text("No Pending Requests"),
      )
          :
      // ListView.builder(
      //   itemCount: requests.length,
      //   itemBuilder: (context, index) {
      //     final request = requests[index];
      //     final fromUser = request["fromUser"];
      //
      //     return ListTile(
      //       title: Text(fromUser["name"]),
      //       subtitle: Text(fromUser["email"]),
      //       trailing: ElevatedButton(
      //         child: const Text("Accept"),
      //         onPressed: () async {
      //           await ref
      //               .read(contactsProvider.notifier)
      //               .accept(request["_id"]);
      //
      //           await load();
      //
      //           ScaffoldMessenger.of(context)
      //               .showSnackBar(
      //             const SnackBar(
      //                 content: Text(
      //                     "Request Accepted")),
      //           );
      //         },
      //       ),
      //     );
      //   },
      // ),
      ListView.builder(
        itemCount: requests.length,
        itemBuilder: (context, index) {
          final request = requests[index];

          // 🔥 FIX HERE
          final fromUser = request["from"] ?? {};

          return ListTile(
            leading: CircleAvatar(
              child: Text(
                (fromUser["name"] ?? "U")[0].toUpperCase(),
              ),
            ),
            title: Text(fromUser["name"] ?? "Unknown"),
            subtitle: Text(fromUser["email"] ?? ""),
            trailing: ElevatedButton(
              child: const Text("Accept"),
              onPressed: () async {
                await ref
                    .read(contactsProvider.notifier)
                    .accept(request["_id"]);

                await load();

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Request Accepted"),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}