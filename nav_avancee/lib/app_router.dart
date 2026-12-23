import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:nav_avancee/home.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/',
  debugLogDiagnostics: true,

  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) {
        return const HomeScreen();
      },
    ),

    GoRoute(
      path: '/deuxieme',
      builder: (context, state) {
        final valeur = state.uri.queryParameters['valeur'] ?? '';

        return DeuxiemeScreen(valeur: valeur);
      },
    ),
  ],
);
