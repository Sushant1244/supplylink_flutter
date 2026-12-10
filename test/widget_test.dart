import 'package:flutter_test/flutter_test.dart';
import 'package:supplylink_flutter/main.dart';

void main() {
  testWidgets('Get Started opens the login page from the final onboarding step',
      (tester) async {
    await tester.pumpWidget(const SupplyLinkApp());

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    final getStarted = find.text('Get Started Free');
    await tester.ensureVisible(getStarted);
    await tester.tap(getStarted);
    await tester.pumpAndSettle();

    expect(find.textContaining('Welcome back'), findsOneWidget);
  });

  testWidgets('Create an Account opens the registration page', (tester) async {
    await tester.pumpWidget(const SupplyLinkApp());

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    final getStarted = find.text('Get Started Free');
    await tester.ensureVisible(getStarted);
    await tester.tap(getStarted);
    await tester.pumpAndSettle();

    final createAccount = find.text('Create an Account');
    await tester.ensureVisible(createAccount);
    await tester.tap(createAccount);
    await tester.pumpAndSettle();

    expect(find.text('Create SupplyLink Account'), findsOneWidget);
  });
}