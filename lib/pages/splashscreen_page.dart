import 'package:material_ui/material_ui.dart';

import 'login_page.dart';
import '../models/onboarding_model.dart';
import '../widgets/brand_card_widget.dart';
import '../widgets/information_card_widget.dart';
import '../widgets/page_indicators_widget.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  final PageController _pageController = PageController();
  int currentPage = 0;

  void nextPage() {
    if (currentPage < OnboardingModel.onboardingData.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      openLogin();
    }
  }

  void openLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  void skipOnboarding() {
    _pageController.animateToPage(
      OnboardingModel.onboardingData.length - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F8FF),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 12, 18, 20),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  children: [
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE7E9FF),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            children: [
                              Icon(
                                Icons.verified_user,
                                size: 15,
                                color: Color(0xFF00695C),
                              ),
                              SizedBox(width: 7),
                              Text(
                                'ENTERPRISE GRADE',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF414456),
                                ),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: skipOnboarding,
                          child: const Text(
                            'Skip',
                            style: TextStyle(
                              color: Color(0xFF0645C0),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    const BrandCard(),
                    const SizedBox(height: 18),
                    SizedBox(
                      height: 300,
                      child: PageView.builder(
                        controller: _pageController,
                        itemCount: OnboardingModel.onboardingData.length,
                        onPageChanged: (index) {
                          setState(() {
                            currentPage = index;
                          });
                        },
                        itemBuilder: (context, index) {
                          final item = OnboardingModel.onboardingData[index];
                          return InformationCard(data: item);
                        },
                      ),
                    ),
                    const SizedBox(height: 18),
                    PageIndicators(
                      currentPage: currentPage,
                      totalPages: OnboardingModel.onboardingData.length,
                      onPageSelected: (index) {
                        _pageController.animateToPage(
                          index,
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                    ),
                    const SizedBox(height: 27),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: nextPage,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF082F91),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(13),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              currentPage ==
                                      OnboardingModel.onboardingData.length - 1
                                  ? 'Get Started Free'
                                  : 'Next',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Icon(Icons.arrow_forward, size: 18),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: openLogin,
                      child: RichText(
                        text: const TextSpan(
                          style: TextStyle(
                            color: Color(0xFF4A4E5E),
                            fontSize: 14,
                          ),
                          children: [
                            TextSpan(
                              text: 'Already have an enterprise account? ',
                            ),
                            TextSpan(
                              text: 'Sign In',
                              style: TextStyle(
                                color: Color(0xFF082F91),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Wrap(
                      alignment: WrapAlignment.center,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 12,
                      runSpacing: 8,
                      children: [
                        IntrinsicWidth(
                          child: Row(
                            children: [
                              Icon(
                                Icons.lock,
                                size: 14,
                                color: Color(0xFF00695C),
                              ),
                              SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  'SOC2 Type II',
                                  style: TextStyle(
                                    color: Color(0xFF4A4E5E),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        IntrinsicWidth(
                          child: Row(
                            children: [
                              Icon(
                                Icons.check_circle,
                                size: 14,
                                color: Color(0xFF0645C0),
                              ),
                              SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  '99.98% Fulfillment Rate',
                                  style: TextStyle(
                                    color: Color(0xFF4A4E5E),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
