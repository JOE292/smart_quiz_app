import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class RolePickerScreen extends StatelessWidget {
  const RolePickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Smart Quiz',
                  style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 32),
              FilledButton(
                onPressed: () => context.go('/teacher'),
                child: const Text('Continue as Teacher'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => context.go('/student'),
                child: const Text('Continue as Student'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}