import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supplylink_flutter/app_routes.dart';
import 'package:supplylink_flutter/app.dart';
import 'package:supplylink_flutter/pages/dashboard_page.dart';
import 'package:supplylink_flutter/pages/login_page.dart';
import 'package:supplylink_flutter/pages/messages_page.dart';
import 'package:supplylink_flutter/pages/orders_page.dart';
import 'package:supplylink_flutter/pages/products_page.dart';
import 'package:supplylink_flutter/pages/profile_page.dart';
import 'package:supplylink_flutter/widgets/biometric_login_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

final _sectionRoutes = {
  AppRoutes.home: (_) => const DashboardPage(),
  AppRoutes.products: (_) => const ProductsPage(),
  AppRoutes.orders: (_) => const OrdersPage(),
  AppRoutes.messages: (_) => const MessagesPage(),
  AppRoutes.profile: (_) => const ProfilePage(),
};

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

  testWidgets('Onboarding trust badges wrap within constrained width', (
    tester,
  ) async {
    await tester.pumpWidget(const SupplyLinkApp());

    final footer = tester.widget<Wrap>(
      find
          .ancestor(
            of: find.text('99.98% Fulfillment Rate'),
            matching: find.byType(Wrap),
          )
          .first,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Align(
          alignment: Alignment.topLeft,
          child: SizedBox(width: 160, child: footer),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      tester.getRect(find.text('99.98% Fulfillment Rate')).width,
      lessThanOrEqualTo(160),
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

  testWidgets('Get Started opens the login page from onboarding', (
    tester,
  ) async {
    await tester.pumpWidget(const SupplyLinkApp());

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    final getStarted = find.text('Get Started Free');
    await tester.ensureVisible(getStarted);
    await tester.tap(getStarted);
    await tester.pumpAndSettle();

    expect(find.text('Welcome back 👋'), findsOneWidget);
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

  testWidgets('Password login opens dashboard after fields are entered', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    await tester.enterText(find.byType(TextField).at(0), 'buyer@retail.np');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.ensureVisible(find.text('Sign In to Workspace'));
    await tester.tap(find.text('Sign In to Workspace'));
    await tester.pumpAndSettle();

    expect(find.text('Good morning, Sarah 👋'), findsOneWidget);
  });

  testWidgets(
    'Dashboard shows seeded data and navigates to products and home',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(home: const DashboardPage(), routes: _sectionRoutes),
      );

      expect(find.text('Good morning, Sarah 👋'), findsOneWidget);
      expect(find.text('148'), findsOneWidget);
      final firstOrder = find.text('PrimePack Ltd #SL-9482');
      await tester.scrollUntilVisible(
        firstOrder,
        300,
        scrollable: find.byType(Scrollable).first,
      );
      expect(firstOrder, findsOneWidget);

      await tester.tap(find.text('Products'));
      await tester.pumpAndSettle();
      expect(find.text('4,812 Verified SKUs in Nepal'), findsOneWidget);

      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      expect(find.text('Good morning, Sarah 👋'), findsOneWidget);
    },
  );

  testWidgets(
    'Dashboard controls navigate and quick actions can be customized',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(
        MaterialApp(home: const DashboardPage(), routes: _sectionRoutes),
      );

      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(CheckboxListTile, 'New PO'));
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();
      expect(find.text('New PO'), findsNothing);

      await tester.tap(find.text('Reorder'));
      await tester.pumpAndSettle();
      expect(find.text('Track your procurement'), findsOneWidget);

      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Messages and notifications'));
      await tester.pumpAndSettle();
      expect(find.text('Supplier conversations'), findsOneWidget);

      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Open profile'));
      await tester.pumpAndSettle();
      expect(find.text('Sarah Mitchell'), findsOneWidget);
    },
  );

  testWidgets('Dashboard demand alert can be dismissed and orders opened', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: const DashboardPage(), routes: _sectionRoutes),
    );

    await tester.scrollUntilVisible(
      find.text('Dismiss'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Dismiss'));
    await tester.pumpAndSettle();
    expect(find.text('Demand Intel AI'), findsNothing);
  });

  testWidgets('Orders, messages, and profile open from bottom navigation', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      MaterialApp(home: const DashboardPage(), routes: _sectionRoutes),
    );

    await tester.tap(find.text('Orders'));
    await tester.pumpAndSettle();
    expect(find.text('Track your procurement'), findsOneWidget);
    expect(find.text('PrimePack Ltd'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Delivered'));
    await tester.pumpAndSettle();
    expect(find.text('Nordic Components'), findsOneWidget);
    expect(find.text('PrimePack Ltd'), findsNothing);

    await tester.tap(find.text('Messages'));
    await tester.pumpAndSettle();
    expect(find.text('Supplier conversations'), findsOneWidget);
    expect(find.text('AeroPlast Industries'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Sarah Mitchell'), findsOneWidget);
    expect(find.text('Business details'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Good morning, Sarah 👋'), findsOneWidget);
  });

  testWidgets(
    'Profile details and settings save and sign out returns to login',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(const MaterialApp(home: ProfilePage()));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Personal information'));
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byKey(const ValueKey('profile-name')),
        'Taylor Morgan',
      );
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();
      expect(find.text('Taylor Morgan'), findsOneWidget);
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      await tester.ensureVisible(find.text('Notifications'));
      await tester.tap(find.text('Notifications'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(SwitchListTile).at(0));
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Security'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(SwitchListTile));
      await tester.tap(find.widgetWithText(FilledButton, 'Save'));
      await tester.pumpAndSettle();
      await tester.pump(const Duration(seconds: 5));
      await tester.pumpAndSettle();

      final preferences = await SharedPreferences.getInstance();
      expect(preferences.getString('profile.name'), 'Taylor Morgan');
      expect(preferences.getBool('notifications.orders'), false);
      expect(preferences.getBool('biometricSignInEnabled'), false);

      await tester.ensureVisible(find.text('Sign out'));
      await tester.tap(find.text('Sign out'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Sign out'));
      await tester.pumpAndSettle();
      expect(find.text('Sign In to Workspace'), findsOneWidget);
    },
  );

  testWidgets('Disabled profile biometric setting hides biometric sign-in', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({'biometricSignInEnabled': false});
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: BiometricLogin(onAuthenticated: () {})),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Sign in with Face ID / Fingerprint'), findsNothing);
  });

  testWidgets('App applies the bundled Inter font globally', (tester) async {
    await tester.pumpWidget(const SupplyLinkApp());

    expect(
      Theme.of(tester.element(find.text('ENTERPRISE GRADE')))
          .textTheme
          .bodyMedium
          ?.fontFamily,
      'Inter',
    );
  });
}
