import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/widget/app_text_field.dart';
import '../../shared/widget/primary_button.dart';
import 'widget/auth_page.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    if (_formKey.currentState!.validate()) showNotConnectedYet(context);
  }

  @override
  Widget build(BuildContext context) {
    return AuthPage(
      title: 'Welcome back',
      subtitle: 'Log in to continue',
      children: [
        Form(
          key: _formKey,
          child: const Column(
            children: [
              AppTextField(
                label: 'Email',
                hint: 'you@example.com',
                keyboardType: TextInputType.emailAddress,
                validator: validateEmail,
              ),
              SizedBox(height: 16),
              AppTextField(
                label: 'Password',
                hint: 'Your password',
                isPassword: true,
                validator: validatePassword,
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(label: 'Log in', onPressed: _submit),
        const SizedBox(height: 16),
        AuthLink(
          label: 'Forgot password?',
          onPressed: () => context.push('/reset'),
        ),
        const SizedBox(height: 16),
        AuthLink(
          label: 'New here? Sign up',
          onPressed: () => context.pushReplacement('/signup'),
        ),
      ],
    );
  }
}
