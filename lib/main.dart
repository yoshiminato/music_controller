import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'router.dart';

Future<void> main() async {
  await dotenv.load(
    fileName: ".env",
  );  
  final app = MaterialApp(
    title: 'Music Controller',
    theme: ThemeData(
      primarySwatch: Colors.red, // Green primary color
    ),
    home: const App(),
  );
  final scope = ProviderScope(child: app);
  runApp(scope);
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final router = AppRouter.router;
    return MaterialApp.router(
      routeInformationProvider: router.routeInformationProvider,
      routeInformationParser: router.routeInformationParser,
      routerDelegate: router.routerDelegate,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
      ),
    );
  }
}
