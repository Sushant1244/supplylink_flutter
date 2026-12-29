import 'package:material_ui/material_ui.dart';

import 'app_routes.dart';
import 'pages/dashboard_page.dart';
import 'pages/messages_page.dart';
import 'pages/orders_page.dart';
import 'pages/products_page.dart';
import 'pages/profile_page.dart';

import 'package:supplylink_flutter/pages/splashscreen_page.dart';

class SupplyLinkApp extends StatelessWidget {
  const SupplyLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SupplyLink',
      routes: {
        AppRoutes.home: (_) => const DashboardPage(),
        AppRoutes.products: (_) => const ProductsPage(),
        AppRoutes.orders: (_) => const OrdersPage(),
        AppRoutes.messages: (_) => const MessagesPage(),
        AppRoutes.profile: (_) => const ProfilePage(),
      },

      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Inter',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF123B8C),
          primary: const Color(0xFF123B8C),
          secondary: const Color(0xFF008F83),
          surface: const Color(0xFFF5F7FB),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF182033),
          elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 15,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: const BorderSide(color: Color(0xFFDDE2EC)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: const BorderSide(color: Color(0xFFDDE2EC)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(13),
            borderSide: const BorderSide(color: Color(0xFF123B8C), width: 1.5),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF123B8C),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),

      home: const SplashScreenPage(),
    );
  }
}
