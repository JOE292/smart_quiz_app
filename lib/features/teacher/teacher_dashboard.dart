import 'package:flutter/material.dart';
import 'welcome_header.dart';

class TeacherDashboard extends StatelessWidget {
  const TeacherDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My quizzes')),
      body: ListView(padding: const EdgeInsets.all(16), children: const [WelcomeHeader()]),
      bottomNavigationBar: NavigationBar(
        destinations: const [
          NavigationDestination(icon: Icon(Icons.quiz), label: 'Quizzes'),
          NavigationDestination(icon: Icon(Icons.bar_chart), label: 'Results'),
        ],
      ),
    );
  }
}