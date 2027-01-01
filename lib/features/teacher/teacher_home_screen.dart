import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_providers.dart';

class TeacherHomeScreen extends ConsumerWidget {
  const TeacherHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Quizzes')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Teacher home (placeholder)'),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => ref.read(sessionProvider.notifier).logOut(),
              child: const Text('Log out'),
            ),
          ],
        ),
      ),
    );
  }
}
