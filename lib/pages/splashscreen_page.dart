
import 'package:material_ui/material_ui.dart';

class SplashScreenPage extends StatefulWidget {
  final VoidCallback? onGetStarted;
  final VoidCallback? onSignIn;

  const SplashScreenPage({
    super.key,
    this.onGetStarted,
    this.onSignIn,
  });

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  int currentPage = 0;

  static const Color primaryBlue = Color(0xFF092F9E);
  static const Color darkBlue = Color(0xFF071B46);
  static const Color teal = Color(0xFF00695C);

  final List<Map<String, String>> onboardingData = [
    {
      'title': 'Browse 10,000+ Verified Suppliers',
      'description':
          'Instant direct wholesale pricing, catalog access, and audited quality assurance certifications at factory rates.',
      'label': '10K+ Vetted',
      'metric': 'Avg.RFQ Turnaround',
      'value': '< 42 mins',
    },
    {
      'title': 'Connect With Trusted Suppliers',
      'description':
          'Discover reliable suppliers and connect with businesses across the global wholesale network.',
      'label': 'Verified',
      'metric': 'Global Network',
      'value': 'Worldwide',
    },
    {
      'title': 'Simplify Your Supply Chain',
      'description':
          'Manage products, suppliers, and wholesale orders from one simple platform.',
      'label': 'Smart Business',
      'metric': 'Easy Management',
      'value': '24/7 Access',
    },
  ];

  void nextPage() {
    if (currentPage < onboardingData.length - 1) {
      setState(() {
        currentPage++;
      });
    } else {
      widget.onGetStarted?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 4),

                      // Top navigation
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            setState(() {
                              currentPage = 2;
                            });
                          },
                          child: const Text(
                            'Skip',
                            style: TextStyle(
                              color: Color(0xFF0645C0),
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 4),

                      // Brand section
                      _buildBrandCard(),

                      const SizedBox(height: 16),

                      // Onboarding information card
                      _buildInformationCard(),

                      const SizedBox(height: 18),

                      // Page indicators
                      _buildPageIndicators(),

                      const SizedBox(height: 28),

                      // Get started button
                      SizedBox(
                        height: 48,
                        child: ElevatedButton(
                          onPressed: nextPage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryBlue,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(11),
                            ),
                          ),
                          child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Get Started Free',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 6),
                              Icon(Icons.arrow_forward, size: 17),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Sign in section
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Already have an enterprise account? ',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.black87,
                            ),
                          ),
                          GestureDetector(
                            onTap: widget.onSignIn,
                            child: const Text(
                              'Sign In',
                              style: TextStyle(
                                color: Color(0xFF0645C0),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Brand / Logo card
  Widget _buildBrandCard() {
    return Container(
      height: 172,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(11),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF2147B7),
            Color(0xFF002B8C),
            Color(0xFF27344C),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 55,
            width: 65,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(7),
            ),
            child: const Icon(
              Icons.view_in_ar_rounded,
              color: Color(0xFF087DD4),
              size: 35,
            ),
          ),

          const SizedBox(height: 10),

          RichText(
            text: const TextSpan(
              children: [
                TextSpan(
                  text: 'Supply',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextSpan(
                  text: 'Link',
                  style: TextStyle(
                    color: Color(0xFF00D6CF),
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'LOGISTICS TECHNOLOGY',
            style: TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.3,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Connecting supply, simplifying business',
            style: TextStyle(
              color: Colors.white,
              fontSize: 8,
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'across global wholesale network',
            style: TextStyle(
              color: Colors.white,
              fontSize: 8,
            ),
          ),
        ],
      ),
    );
  }

  // Supplier information card
  Widget _buildInformationCard() {
    final data = onboardingData[currentPage];

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: const Color(0xFFE5E5E5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon and verification badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                height: 33,
                width: 33,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7EBFF),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.hub_outlined,
                  color: Color(0xFF123CA7),
                  size: 21,
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 7,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFE9F4F3),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: const Color(0xFFD2E5E3),
                  ),
                ),
                child: Text(
                  data['label']!,
                  style: const TextStyle(
                    fontSize: 8,
                    color: teal,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Heading
          Text(
            data['title']!,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 9),

          // Description
          Text(
            data['description']!,
            style: const TextStyle(
              fontSize: 9,
              height: 1.7,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 8),

          // Bottom information
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 9,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F2FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_month_outlined,
                  color: teal,
                  size: 12,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    data['metric']!,
                    style: const TextStyle(
                      fontSize: 9,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Text(
                  data['value']!,
                  style: const TextStyle(
                    fontSize: 9,
                    color: Color(0xFF0645C0),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Onboarding page indicators
  Widget _buildPageIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        onboardingData.length,
        (index) {
          final isSelected = currentPage == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                currentPage = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 7,
              width: isSelected ? 21 : 7,
              decoration: BoxDecoration(
                color: isSelected
                    ? teal
                    : const Color(0xFFC8C9D8),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          );
        },
      ),
    );
  }
}
