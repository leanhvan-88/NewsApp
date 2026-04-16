import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/post_provider.dart';
import 'screens/home_screen.dart';
import 'screens/favorite_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(create: (_) => PostProvider(), child: const MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const HomeScreen(),
      routes: {"/favorites": (_) => const FavoriteScreen()},
    );
  }
}
