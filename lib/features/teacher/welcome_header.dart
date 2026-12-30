import 'package:flutter/material.dart';

class WelcomeHeader extends StatelessWidget {
  const WelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const ListTile(
      leading: CircleAvatar(child: Icon(Icons.person)),
      title: Text('Welcome, Teacher'),
      subtitle: Text('Manage your quizzes'),
    );
  }
}