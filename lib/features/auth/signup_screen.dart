import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/widget/app_text_field.dart';
import '../../shared/widget/primary_button.dart';
import 'widget/auth_page.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isTeacher = false;

  void _submit() {
    if (_formKey.currentState!.validate()) showNotConnectedYet(context);
  }

  @override
  Widget build(BuildContext context) {
    return AuthPage(
      title: 'Create account',
      subtitle: 'I am a…',
      children: [
        Row(
          children: [
            Expanded(child: _roleButton('Student', isTeacher: false)),
            const SizedBox(width: 12),
            Expanded(child: _roleButton('Teacher', isTeacher: true)),
          ],
        ),
        const SizedBox(height: 16),
        Form(
          key: _formKey,
          child: Column(
            children: [
              AppTextField(
                label: 'Full name',
                hint: 'Your name',
                keyboardType: TextInputType.name,
                validator: (value) => (value ?? '').trim().isEmpty
                    ? 'Enter your name'
                    : null,
              ),
              const SizedBox(height: 16),
              const AppTextField(
                label: 'Email',
                hint: 'you@example.com',
                keyboardType: TextInputType.emailAddress,
                validator: validateEmail,
              ),
              const SizedBox(height: 16),
              const AppTextField(
                label: 'Password',
                hint: 'At least 6 characters',
                isPassword: true,
                validator: validatePassword,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(label: 'Create account', onPressed: _submit),
        const SizedBox(height: 16),
        AuthLink(
          label: 'I already have an account',
          onPressed: () => context.pushReplacement('/login'),
        ),
      ],
    );
  }

  Widget _roleButton(String label, {required bool isTeacher}) {
    final selected = _isTeacher == isTeacher;
    return Semantics(
      selected: selected,
      child: PrimaryButton(
        label: label,
        tone: selected ? ButtonTone.accent : ButtonTone.soft,
        onPressed: () => setState(() => _isTeacher = isTeacher),
      ),
    );
  }
}
