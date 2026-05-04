import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'screens/home.dart';


final _homeRoute = GoRoute(
  path: "/",
  builder: (BuildContext context, GoRouterState state) => const HomeScreen()
);

final GoRouter _router = GoRouter(

  initialLocation: "/",

  routes: <GoRoute>[
    _homeRoute,
  ]

);

class AppRouter{
  static GoRouter router = _router;

  static void goToHome(BuildContext context) {
    context.go("/");
  }
}