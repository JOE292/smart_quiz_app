import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import '../../shared/widget/coming_soon.dart';
import '../../shared/widget/info_card.dart';
import '../../shared/widget/page_header.dart';
import '../../shared/widget/primary_button.dart';
import '../auth/widget/account_sheet.dart';

/// S1: the first page a student sees.
class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          PageHeader(
            title: 'Home',
            onLogoTap: () => showAccountSheet(context),
          ),
          Expanded(
            // Real quizzes and results come when they are saved in Firestore.
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: const [
                InfoCard(
                  title: 'Reminder',
                  subtitle: 'Nothing due',
                  color: AppColors.cream,
                ),
                SizedBox(height: 12),
                InfoCard(title: 'Upcoming', subtitle: 'No quizzes yet'),
                SizedBox(height: 12),
                InfoCard(title: 'Past result', subtitle: 'No results yet'),
              ],
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              child: PrimaryButton(
                label: 'Scan QR to join',
                raised: false,
                onPressed: () => showComingSoon(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
