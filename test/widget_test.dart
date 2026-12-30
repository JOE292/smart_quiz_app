import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz_app/app/app.dart';

void main() {
  testWidgets('welcome screen opens the login screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SmartQuizApp()));
    await tester.pumpAndSettle();

    expect(find.text('Smart Quiz'), findsOneWidget);
    expect(find.text('Sign up'), findsOneWidget);

    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
  });
}
