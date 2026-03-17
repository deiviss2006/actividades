import 'package:flutter/material.dart';
import 'package:actividad_1/tap_swipe_example.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TapSwipeExample(),
    );
  }
}