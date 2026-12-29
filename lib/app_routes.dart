import 'package:flutter/widgets.dart';

class AppRoutes {
  static const home = '/home';
  static const products = '/products';
  static const orders = '/orders';
  static const messages = '/messages';
  static const profile = '/profile';

  static const sectionRoutes = [home, products, orders, messages, profile];
}

void navigateToSection(BuildContext context, int index, int selectedIndex) {
  if (index == selectedIndex) return;

  Navigator.pushReplacementNamed(context, AppRoutes.sectionRoutes[index]);
}
