import 'package:flutter/material.dart';
import 'config/routes/app_router.dart';
import 'di/app_binding.dart';

void main() {
  // Initialize Dependency Injection
  AppBindings.dependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Robust Architecture',
      theme: ThemeData(primarySwatch: Colors.blue),
      // Connect GoRouter
      routerConfig: AppRouter.router,
    );
  }
}
