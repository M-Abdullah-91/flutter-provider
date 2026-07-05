import 'package:flutter/material.dart';
import 'package:flutter_providers/providers/post_provider.dart';
import 'package:flutter_providers/screens/home_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => PostProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CRUD with Provider',
      home: const HomeScreen(),
    );
  }
}