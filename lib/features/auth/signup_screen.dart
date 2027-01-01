import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/models/app_user.dart';
import '../../shared/widget/app_text_field.dart';
import '../../shared/widget/primary_button.dart';
import 'auth_providers.dart';
import 'auth_repository.dart';
import 'widget/auth_page.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  UserRole _role = UserRole.student;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      // The router opens the right home page when this finishes.
      await ref.read(sessionProvider.notifier).signUp(
            name: _name.text.trim(),
            email: _email.text.trim(),
            password: _password.text,
            role: _role,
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
      title: 'Create account',
      subtitle: 'I am a…',
      children: [
        Row(
          children: [
            Expanded(child: _roleButton('Student', UserRole.student)),
            const SizedBox(width: 12),
            Expanded(child: _roleButton('Teacher', UserRole.teacher)),
          ],
        ),
        const SizedBox(height: 16),
        Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                controller: _name,
                label: 'Full name',
                hint: 'Your name',
                keyboardType: TextInputType.name,
                validator: (value) => (value ?? '').trim().isEmpty
                    ? 'Enter your name'
                    : null,
              ),
              const SizedBox(height: 16),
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
                hint: 'At least 6 characters',
                isPassword: true,
                validator: validatePassword,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: _busy ? 'Creating account…' : 'Create account',
          onPressed: _busy ? null : _submit,
        ),
        const SizedBox(height: 16),
        AuthLink(
          label: 'I already have an account',
          onPressed: () => context.go('/login'),
        ),
      ],
    );
  }

  Widget _roleButton(String label, UserRole role) {
    final selected = _role == role;
    return Semantics(
      selected: selected,
      child: PrimaryButton(
        label: label,
        tone: selected ? ButtonTone.accent : ButtonTone.soft,
        onPressed: () => setState(() => _role = role),
      ),
    );
  }
}
