import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app.dart';

Future<void> main() async {
  await dotenv.load();  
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
