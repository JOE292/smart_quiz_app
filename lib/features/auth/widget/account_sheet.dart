import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../shared/widget/primary_button.dart';
import '../auth_providers.dart';

/// Opens a panel with the person's name, email and a log out button.
Future<void> showAccountSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: AppColors.surface,
    builder: (context) => const _AccountSheet(),
  );
}

class _AccountSheet extends ConsumerWidget {
  const _AccountSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(sessionProvider).value;
    final text = Theme.of(context).textTheme;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(user?.name ?? '', style: text.titleLarge),
            Text(
              user?.email ?? '',
              style: text.bodyMedium?.copyWith(color: AppColors.mutedText),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              label: 'Log out',
              raised: false,
              onPressed: () {
                final session = ref.read(sessionProvider.notifier);
                Navigator.pop(context);
                session.logOut();
              },
            ),
          ],
        ),
      ),
    );
  }
}
