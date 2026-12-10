import 'package:material_ui/material_ui.dart';
import 'package:supplylink_flutter/pages/splashscreen_page.dart';

import 'pages/splashscreen_page.dart';

class SupplyLinkApp extends StatelessWidget {
  const SupplyLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SupplyLink',

      theme: ThemeData(
        primaryColor: const Color(0xFF092F9E),
        scaffoldBackgroundColor: Colors.white,

        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF092F9E),
          primary: const Color(0xFF092F9E),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Color(0xFF092F9E),
          elevation: 0,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF092F9E),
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