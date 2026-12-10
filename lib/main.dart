
import 'package:material_ui/material_ui.dart';
import 'package:supplylink_flutter/pages/login_page.dart';
import 'package:supplylink_flutter/pages/splashscreen_page.dart';


void main() {
  runApp(const SupplyLinkApp());
}

class SupplyLinkApp extends StatelessWidget {
  const SupplyLinkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SupplyLink',
      home: Builder(
        builder: (context) => SplashScreenPage(
          onGetStarted: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (context) => const LoginPage(),
              ),
            );
          },
          onSignIn: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const LoginPage(),
              ),
            );
          },
        ),
      ),
    );
  }
}
