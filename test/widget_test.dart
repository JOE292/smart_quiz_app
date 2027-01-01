import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:smart_quiz_app/app/app.dart';
import 'package:smart_quiz_app/features/auth/auth_providers.dart';
import 'package:smart_quiz_app/features/auth/auth_repository.dart';
import 'package:smart_quiz_app/features/student/student_home_screen.dart';
import 'package:smart_quiz_app/features/teacher/teacher_home_screen.dart';
import 'package:smart_quiz_app/shared/models/app_user.dart';
import 'package:smart_quiz_app/shared/widget/app_logo.dart';
import 'package:smart_quiz_app/shared/widget/primary_button.dart';

/// Pretends to be Firebase, so the tests run without internet.
class FakeAuthRepository implements AuthRepository {
  @override
  Future<AppUser?> currentUser() async => null;

  @override
  Future<AppUser> logIn({
    required String email,
    required String password,
  }) async {
    if (password != 'secret1') throw const MissingProfileException();
    return AppUser(
      uid: '1',
      name: 'Sara',
      email: email,
      role: UserRole.teacher,
    );
  }

  @override
  Future<AppUser> signUp({
    required String name,
    required String email,
    required String password,
    required UserRole role,
  }) async {
    return AppUser(uid: '2', name: name, email: email, role: role);
  }

  @override
  Future<void> sendPasswordReset(String email) async {}

  @override
  Future<void> logOut() async {}
}

Future<void> openApp(WidgetTester tester) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
      ],
      child: const SmartQuizApp(),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> press(WidgetTester tester, String label) async {
  final button = find.widgetWithText(PrimaryButton, label);
  await tester.ensureVisible(button);
  await tester.pumpAndSettle();
  await tester.tap(button);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a logged out person starts on the welcome screen', (
    tester,
  ) async {
    await openApp(tester);

    expect(find.text('Smart Quiz'), findsOneWidget);
    expect(find.text('Sign up'), findsOneWidget);
  });

  testWidgets('a teacher logs in, then logs out', (tester) async {
    await openApp(tester);
    await press(tester, 'Log in');
    expect(find.text('Welcome back'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'sara@test.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'secret1');
    await press(tester, 'Log in');
    expect(find.byType(TeacherHomeScreen), findsOneWidget);

    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();
    expect(find.text('Smart Quiz'), findsOneWidget);
  });

  testWidgets('a failed login stays on the login screen', (tester) async {
    await openApp(tester);
    await press(tester, 'Log in');

    await tester.enterText(find.byType(TextFormField).at(0), 'sara@test.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'wrong-password');
    await press(tester, 'Log in');

    expect(find.textContaining('no profile'), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('a new student opens the student home', (tester) async {
    await openApp(tester);
    await press(tester, 'Sign up');

    await tester.enterText(find.byType(TextFormField).at(0), 'Abel');
    await tester.enterText(find.byType(TextFormField).at(1), 'abel@test.com');
    await tester.enterText(find.byType(TextFormField).at(2), 'secret1');
    await press(tester, 'Create account');

    expect(find.byType(StudentHomeScreen), findsOneWidget);
    expect(find.text('Scan QR to join'), findsOneWidget);

    await tester.tap(find.byType(AppLogo));
    await tester.pumpAndSettle();
    expect(find.text('abel@test.com'), findsOneWidget);

    await press(tester, 'Log out');
    expect(find.text('Smart Quiz'), findsOneWidget);
  });
}
