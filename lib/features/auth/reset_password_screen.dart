import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../shared/widget/app_text_field.dart';
import '../../shared/widget/primary_button.dart';
import 'auth_providers.dart';
import 'auth_repository.dart';
import 'widget/auth_page.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(authRepositoryProvider)
          .sendPasswordReset(_email.text.trim());
      if (mounted) {
        showMessage(
          context,
          'If this email has an account, we sent a link. Check spam too.',
        );
      }
    } catch (error) {
      if (mounted) showMessage(context, authErrorMessage(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthPage(
      title: 'Reset password',
      subtitle: 'We will email you a link',
      children: [
        Form(
          key: _formKey,
          child: AppTextField(
            controller: _email,
            label: 'Email',
            hint: 'you@example.com',
            keyboardType: TextInputType.emailAddress,
            validator: validateEmail,
          ),
        ),
        const SizedBox(height: 16),
        PrimaryButton(
          label: _busy ? 'Sending…' : 'Send reset link',
          onPressed: _busy ? null : _submit,
        ),
        const SizedBox(height: 16),
        AuthLink(
          label: 'Back to log in',
          onPressed: () => context.go('/login'),
        ),
      ],
    );
  }
}
