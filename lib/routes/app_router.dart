// import 'package:chatapp/features/chat/presentation/screens/chat_screen.dart';
// import 'package:chatapp/features/contacts/presentation/screens/pending_requests_screen.dart';
// import 'package:chatapp/features/contacts/presentation/screens/search_user_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
// import '../features/auth/presentation/screens/login_screen.dart';
// import '../features/home/home_screen.dart';
// import '../features/auth/presentation/screens/splash_screen.dart';
// class AppRouter {
//   static final router = GoRouter(
//     initialLocation: "/",
//     routes: [
//       GoRoute(
//         path: "/login",
//         builder: (context, state) => const LoginScreen(),
//       ),
//       GoRoute(
//         path: "/home",
//         builder: (context, state) => const HomeScreen(),
//       ),
//       GoRoute(
//         path: "/",
//         builder: (context, state) => const SplashScreen(),
//       ),
//       GoRoute(
//         path: "/chat/:id/:name",
//         builder: (context, state) {
//           final id = state.pathParameters["id"]!;
//           final name = state.pathParameters["name"]!;
//           return ChatScreen(
//             participantId: id,
//             name: name,
//           );
//         },
//       ),
//
//       GoRoute(
//         path: "/search",
//         builder: (context, state) =>
//         const SearchUserScreen(),
//       ),
//       GoRoute(
//         path: "/pending",
//         builder: (context, state) =>
//         const PendingRequestsScreen(),
//       ),
//     ],
//   );
// }
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/home/home_screen.dart';
import '../features/chat/presentation/screens/chat_screen.dart';
import '../features/contacts/presentation/screens/search_user_screen.dart';
import '../features/contacts/presentation/screens/pending_requests_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: "/",
    routes: [
      /// Splash
      GoRoute(
        path: "/",
        builder: (context, state) => const SplashScreen(),
      ),

      /// Login
      GoRoute(
        path: "/login",
        builder: (context, state) => const LoginScreen(),
      ),

      /// Home
      GoRoute(
        path: "/home",
        builder: (context, state) => const HomeScreen(),
      ),

      /// Search Users
      GoRoute(
        path: "/search",
        builder: (context, state) =>
        const SearchUserScreen(),
      ),

      /// Pending Requests
      GoRoute(
        path: "/pending",
        builder: (context, state) =>
        const PendingRequestsScreen(),
      ),

      /// Chat
      GoRoute(
        path: "/chat/:id/:name",
        builder: (context, state) {
          final id = state.pathParameters["id"]!;
          final name = state.pathParameters["name"]!;
          return ChatScreen(
            participantId: id,
            name: name,
          );
        },
      ),
    ],
  );
}