import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supplylink_flutter/app.dart';
import 'package:supplylink_flutter/pages/login_page.dart';

void main() {
  testWidgets('Onboarding footer fits within narrow screen width', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(537, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SupplyLinkApp());

    expect(
      tester.getRect(find.text('99.98% Fulfillment Rate')).right,
      lessThanOrEqualTo(519),
    );
  });

  testWidgets('Onboarding card avoids vertical overflow on narrow screens', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(393, 852);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const SupplyLinkApp());

    expect(tester.takeException(), isNull);
  });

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
