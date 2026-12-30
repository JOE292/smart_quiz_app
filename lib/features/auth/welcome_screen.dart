import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/widget/primary_button.dart';
import 'widget/auth_page.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AuthPage(
      title: 'Smart Quiz',
      subtitle: 'Learn, play and check what you know',
      children: [
        PrimaryButton(
          label: 'Log in',
          onPressed: () => context.push('/login'),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: 'Sign up',
          tone: ButtonTone.accent,
          onPressed: () => context.push('/signup'),
        ),
      ],
    );
  }
}
