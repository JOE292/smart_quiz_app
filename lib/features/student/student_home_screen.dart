import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_providers.dart';

class StudentHomeScreen extends ConsumerWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Student home (placeholder)'),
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
