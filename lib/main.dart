import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'source/soourceRadio.dart';
import 'pages/pageTelechargement.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => RadioProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

