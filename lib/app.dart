import 'package:flutter/material.dart';
import 'routes/app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Realtime Chat',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF0EA5E9),
        brightness: Brightness.light,
        useMaterial3: true,
      ),

      routerConfig: AppRouter.router,
    );
  }
}