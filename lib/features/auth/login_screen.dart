import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/widget/app_text_field.dart';
import '../../shared/widget/primary_button.dart';
import 'auth_providers.dart';
import 'auth_repository.dart';
import 'widget/auth_page.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      // The router opens the right home page when this finishes.
      await ref.read(sessionProvider.notifier).logIn(
            email: _email.text.trim(),
            password: _password.text,
          );
    } catch (error) {
      if (mounted) showMessage(context, authErrorMessage(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthPage(
      title: 'Welcome back',
      subtitle: 'Log in to continue',
      children: [
        Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                controller: _email,
                label: 'Email',
                hint: 'you@example.com',
                keyboardType: TextInputType.emailAddress,
                validator: validateEmail,
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: _password,
                label: 'Password',
                hint: 'Your password',
                isPassword: true,
                validator: validatePassword,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: _busy ? 'Logging in…' : 'Log in',
          onPressed: _busy ? null : _submit,
        ),
        const SizedBox(height: 16),
        AuthLink(
          label: 'Forgot password?',
          onPressed: () => context.go('/login/reset'),
        ),
        const SizedBox(height: 16),
        AuthLink(
          label: 'New here? Sign up',
          onPressed: () => context.go('/signup'),
        ),
      ],
    );
  }
}
