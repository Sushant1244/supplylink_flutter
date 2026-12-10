import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supplylink_flutter/app.dart';
import 'package:supplylink_flutter/pages/login_page.dart';

void main() {
  testWidgets('Get Started opens the registration page from onboarding', (
    tester,
  ) async {
    await tester.pumpWidget(const SupplyLinkApp());

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    final getStarted = find.text('Get Started Free');
    await tester.ensureVisible(getStarted);
    await tester.tap(getStarted);
    await tester.pumpAndSettle();

    expect(find.text('Create SupplyLink Account'), findsOneWidget);
  });

  testWidgets('Create an Account opens the registration page from login', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));
    final createAccount = find.text('Create an Account');
    await tester.ensureVisible(createAccount);
    await tester.tap(createAccount);
    await tester.pumpAndSettle();

    expect(find.text('Create SupplyLink Account'), findsOneWidget);
  });
}
