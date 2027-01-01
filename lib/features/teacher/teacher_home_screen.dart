import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../auth/auth_providers.dart';

class TeacherHomeScreen extends ConsumerWidget {
  const TeacherHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Quizzes')),import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../shared/widget/app_logo.dart';
import '../../shared/widget/coming_soon.dart';
import '../../shared/widget/info_card.dart';
import '../auth/widget/account_sheet.dart';
import 'widget/action_tile.dart';
import 'widget/stat_card.dart';

/// T0: the first page a teacher sees.
class TeacherHomeScreen extends StatelessWidget {
  const TeacherHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.pageTint,
      body: Column(
        children: [
          const _Header(),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              children: [
                // Real numbers come when quizzes are saved in Firestore.
                const Row(
                  children: [
                    Expanded(
                      child: StatCard(
                        value: '0',
                        label: 'Quizzes',
                        color: AppColors.paleYellow,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: StatCard(
                        value: '0',
                        label: 'Students',
                        color: AppColors.paleMint,
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: StatCard(
                        value: '0%',
                        label: 'Average',
                        color: AppColors.paleCoral,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: ActionTile(
                        emoji: '➕',
                        label: 'New quiz',
                        color: AppColors.accent,
                        edge: AppColors.accentEdge,
                        onPressed: () => showComingSoon(context),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: ActionTile(
                        emoji: '📄',
                        label: 'Upload Word / PDF',
                        color: AppColors.mint,
                        edge: AppColors.mintEdge,
                        onPressed: () => showComingSoon(context),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: ActionTile(
                        emoji: '▶️',
                        label: 'Start session',
                        color: AppColors.coral,
                        edge: AppColors.coralEdge,
                        onPressed: () => showComingSoon(context),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: ActionTile(
                        emoji: '📊',
                        label: 'Reports',
                        color: AppColors.periwinkle,
                        edge: AppColors.periwinkleEdge,
                        onPressed: () => showComingSoon(context),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  'Recent quizzes',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 12),
                const InfoCard(
                  title: 'No quizzes yet',
                  subtitle: 'Press New quiz to make your first one',
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const _BottomMenu(),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.headerPurple],
          ),
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back 👋',
                        style: text.titleMedium
                            ?.copyWith(color: AppColors.onPrimary),
                      ),
                      Text(
                        'Teacher home',
                        style: text.headlineSmall?.copyWith(
                          fontSize: 28,
                          color: AppColors.onPrimary,
                        ),
                      ),
                    ],
                  ),
                ),
                const AppLogo(size: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomMenu extends StatelessWidget {
  const _BottomMenu();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.surface,
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            _item(context, '🏠 Home', selected: true, onPressed: () {}),
            _item(
              context,
              '📝 Quizzes',
              onPressed: () => showComingSoon(context),
            ),
            _item(
              context,
              '👤 Profile',
              onPressed: () => showAccountSheet(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(
    BuildContext context,
    String label, {
    required VoidCallback onPressed,
    bool selected = false,
  }) {
    return Expanded(
      child: Semantics(
        button: true,
        selected: selected,
        child: InkWell(
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 18),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    color: selected ? AppColors.primary : AppColors.ink,
                  ),
            ),
          ),
        ),
      ),
    );
  }
}

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Teacher home (placeholder)'),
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
