
import 'package:material_ui/material_ui.dart';
import 'package:supplylink_flutter/pages/register_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  static const Color primaryBlue = Color(0xFF092F9E);
  static const Color teal = Color(0xFF00695C);
  static const Color background = Color(0xFFFAF9FF);

  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isPasswordVisible = false;
  bool rememberDevice = true;
  int selectedRole = 0;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void signIn() {
    if (_formKey.currentState!.validate()) {
      // Connect your login API here.
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login form submitted successfully'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 15,
            vertical: 10,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),

              const SizedBox(height: 25),

              _buildRoleSelector(),

              const SizedBox(height: 16),

              _buildWelcomeCard(),

              const SizedBox(height: 17),

              _buildLoginForm(),

              const SizedBox(height: 13),

              _buildRememberPassword(),

              const SizedBox(height: 12),

              _buildSignInButton(),

              const SizedBox(height: 12),

              _buildBiometricButton(),

              const SizedBox(height: 17),

              _buildDivider(),

              const SizedBox(height: 17),

              _buildSocialButtons(),

              const SizedBox(height: 17),

              _buildCreateAccount(),

              const SizedBox(height: 28),

              _buildSecurityFooter(),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Header with back button and logo
  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          height: 40,
          width: 40,
          decoration: const BoxDecoration(
            color: Color(0xFFEDEDF7),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: () {
              Navigator.maybePop(context);
            },
            icon: const Icon(
              Icons.arrow_back,
              size: 19,
              color: Color(0xFF17213A),
            ),
          ),
        ),

        Row(
          children: [
            Container(
              height: 32,
              width: 32,
              decoration: BoxDecoration(
                color: primaryBlue,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.hub_outlined,
                color: Colors.white,
                size: 22,
              ),
            ),

            const SizedBox(width: 7),

            const Text(
              'SupplyLink',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: primaryBlue,
              ),
            ),
          ],
        ),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFE8EAF8),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.lock,
                color: teal,
                size: 11,
              ),
              SizedBox(width: 4),
              Text(
                'TLS 1.3',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF27334A),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Buyer / Supplier selector
  Widget _buildRoleSelector() {
    return Container(
      height: 43,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFFEDEEFF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          _roleButton(
            title: 'Buyer / Retailer',
            icon: Icons.storefront_outlined,
            index: 0,
          ),
          _roleButton(
            title: 'Supplier / Wholesaler',
            icon: Icons.inventory_2_outlined,
            index: 1,
          ),
        ],
      ),
    );
  }

  Widget _roleButton({
    required String title,
    required IconData icon,
    required int index,
  }) {
    bool selected = selectedRole == index;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedRole = index;
          });
        },
        child: Container(
          height: 35,
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 4,
                    ),
                  ]
                : [],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 15,
                color: selected ? primaryBlue : Colors.blueGrey,
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: selected
                        ? FontWeight.bold
                        : FontWeight.w500,
                    color: selected
                        ? primaryBlue
                        : const Color(0xFF44495B),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Welcome card
  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Text(
                'Welcome back ',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17213A),
                ),
              ),
              Text(
                '👋',
                style: TextStyle(fontSize: 21),
              ),
            ],
          ),

          const SizedBox(height: 5),

          const Text(
            'Log in to manage orders, catalog pricing & shipments',
            style: TextStyle(
              fontSize: 13,
              color: Color(0xFF42475A),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // Login form
  Widget _buildLoginForm() {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Work Email or Mobile Number',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Color(0xFF17213A),
            ),
          ),

          const SizedBox(height: 7),

          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: '+977 98XXXXXXXX or buyer@retail.np',
              hintStyle: const TextStyle(
                fontSize: 13,
                color: Color(0xFF737789),
              ),
              prefixIcon: const Icon(
                Icons.badge_outlined,
                size: 19,
                color: Color(0xFF4B5266),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 15,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFFEDEDF4),
                ),
              ),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter your email or mobile number';
              }
              return null;
            },
          ),

          const SizedBox(height: 15),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                'Password',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17213A),
                ),
              ),
              Text(
                'Auth V2.4',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFF41465A),
                ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          TextFormField(
            controller: passwordController,
            obscureText: !isPasswordVisible,
            decoration: InputDecoration(
              hintText: 'Enter your password',
              hintStyle: const TextStyle(
                fontSize: 13,
                color: Color(0xFF737789),
              ),
              prefixIcon: const Icon(
                Icons.lock_outline,
                size: 19,
                color: Color(0xFF4B5266),
              ),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    isPasswordVisible = !isPasswordVisible;
                  });
                },
                icon: Icon(
                  isPasswordVisible
                      ? Icons.visibility
                      : Icons.visibility_off_outlined,
                  size: 19,
                  color: const Color(0xFF4B5266),
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 15,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: Color(0xFFEDEDF4),
                ),
              ),
            ),
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter your password';
              }
              return null;
            },
          ),
        ],
      ),
    );
  }

  // Remember device and forgot password
  Widget _buildRememberPassword() {
    return Row(
      children: [
        SizedBox(
          height: 28,
          width: 28,
          child: Checkbox(
            value: rememberDevice,
            activeColor: primaryBlue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(5),
            ),
            onChanged: (value) {
              setState(() {
                rememberDevice = value ?? false;
              });
            },
          ),
        ),

        const SizedBox(width: 5),

        const Expanded(
          child: Text(
            'Remember this device',
            style: TextStyle(fontSize: 11),
          ),
        ),

        GestureDetector(
          onTap: () {
            // Navigate to Forgot Password page
          },
          child: const Text(
            'Forgot Password?',
            style: TextStyle(
              color: primaryBlue,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  // Sign in button
  Widget _buildSignInButton() {
    return SizedBox(
      height: 46,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: signIn,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          elevation: 3,
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(11),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Sign In to Workspace',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
            SizedBox(width: 10),
            Icon(Icons.arrow_forward, size: 17),
          ],
        ),
      ),
    );
  }

  // Biometric login button
  Widget _buildBiometricButton() {
    return Container(
      height: 55,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F1FF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            height: 32,
            width: 32,
            decoration: BoxDecoration(
              color: const Color(0xFFDCE4FF),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.fingerprint,
              color: primaryBlue,
              size: 23,
            ),
          ),

          const SizedBox(width: 10),

          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sign in with Face ID / Fingerprint',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF17213A),
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Quick Enterprise Access',
                  style: TextStyle(
                    fontSize: 10,
                    color: Color(0xFF42475A),
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.sensors,
            color: Color(0xFF003EA8),
            size: 18,
          ),
        ],
      ),
    );
  }

  // OR divider
  Widget _buildDivider() {
    return Row(
      children: [
        const Expanded(
          child: Divider(color: Color(0xFFE7E7F2)),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'OR CONTINUE WITH',
            style: TextStyle(
              color: Color(0xFF777B8E),
              fontWeight: FontWeight.bold,
              fontSize: 10,
              letterSpacing: 0.5,
            ),
          ),
        ),
        const Expanded(
          child: Divider(color: Color(0xFFE7E7F2)),
        ),
      ],
    );
  }

  // Google and SMS OTP buttons
  Widget _buildSocialButtons() {
    return Row(
      children: [
        Expanded(
          child: _socialButton(
            icon: const Text(
              'G',
              style: TextStyle(
                color: Color(0xFF4285F4),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            title: 'Google',
            onTap: () {
              // Add Google Sign-In here
            },
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _socialButton(
            icon: const Icon(
              Icons.sms_outlined,
              color: Color(0xFF0756D5),
              size: 17,
            ),
            title: 'SMS OTP',
            onTap: () {
              // Add SMS OTP here
            },
          ),
        ),
      ],
    );
  }

  Widget _socialButton({
    required Widget icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 43,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF17213A),
          side: const BorderSide(color: Color(0xFFEDEDF4)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon,
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Create account
  Widget _buildCreateAccount() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Don't have an account? ",
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF42475A),
          ),
        ),

        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const RegisterPage(),
              ),
            );
          },
          child: const Text(
            'Create an Account',
            style: TextStyle(
              color: primaryBlue,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  // Security footer
  Widget _buildSecurityFooter() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.verified_user,
          color: teal,
          size: 13,
        ),

        SizedBox(width: 5),

        Text(
          'SOC-2 Type II',
          style: TextStyle(
            fontSize: 10,
            color: Color(0xFF41465A),
          ),
        ),

        SizedBox(width: 12),

        Text(
          '•',
          style: TextStyle(
            color: Color(0xFFC4C5D0),
          ),
        ),

        SizedBox(width: 12),

        Icon(
          Icons.shield,
          color: primaryBlue,
          size: 13,
        ),

        SizedBox(width: 5),

        Text(
          'Nepal Trade Protected',
          style: TextStyle(
            fontSize: 10,
            color: Color(0xFF41465A),
          ),
        ),
      ],
    );
  }
}
