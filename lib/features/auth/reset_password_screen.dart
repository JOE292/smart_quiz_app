import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/widget/app_text_field.dart';
import '../../shared/widget/primary_button.dart';
import 'widget/auth_page.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();

  void _submit() {
    if (_formKey.currentState!.validate()) showNotConnectedYet(context);
  }

  @override
  Widget build(BuildContext context) {
    return AuthPage(
      title: 'Reset password',
      subtitle: 'We will email you a link',
      children: [
        Form(
          key: _formKey,
          child: const AppTextField(
            label: 'Email',
            hint: 'you@example.com',
            keyboardType: TextInputType.emailAddress,
            validator: validateEmail,
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(label: 'Send reset link', onPressed: _submit),
        const SizedBox(height: 16),
        AuthLink(
          label: 'Back to log in',
          onPressed: () =>
              context.canPop() ? context.pop() : context.go('/login'),
        ),
      ],
    );
  }
}
