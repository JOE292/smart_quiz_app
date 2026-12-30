import 'package:flutter/material.dart';
import 'features/auth/welcome_screen.dart';

void main() => runApp(const SmartQuizApp());

class SmartQuizApp extends StatelessWidget {
  const SmartQuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Smart Quiz', home: WelcomeScreen());
  }
}