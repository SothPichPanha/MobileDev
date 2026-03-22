import 'package:flutter/material.dart';
import 'Exercise3.dart';
import 'Exercise4.dart';
import 'Exercise5.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const Exercise5(), // switch between pages here
    );
  }
}