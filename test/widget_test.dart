import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_quiz_app/app/app.dart';

void main() {
  testWidgets('app starts on the role picker', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SmartQuizApp()));
    await tester.pumpAndSettle();

    expect(find.text('Smart Quiz'), findsOneWidget);
    expect(find.text('Continue as Teacher'), findsOneWidget);
  });
}