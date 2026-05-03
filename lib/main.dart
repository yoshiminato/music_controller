import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';

void main() {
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
