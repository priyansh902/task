import 'package:cancer_awareness_web/features/home_screen.dart';
import 'package:flutter/material.dart';


void main() {
  runApp(const CancerAwarenessApp());
}

class CancerAwarenessApp extends StatelessWidget {
  const CancerAwarenessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cancer Awareness & Support',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const HomeScreen(),
    );
  }
}
