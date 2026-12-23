import 'package:flutter/material.dart';
import 'package:nav_avancee/app_router.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Navigation',
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );
  }
}
