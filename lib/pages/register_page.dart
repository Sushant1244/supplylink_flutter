import 'package:material_ui/material_ui.dart';

import 'login_page.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController businessController =
      TextEditingController();

  final TextEditingController panController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController mobileController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  String selectedRole = 'Buyer / Retailer';
  bool passwordVisible = false;
  bool acceptedTerms = false;

  void register() {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please complete all fields'),
        ),
      );
      return;
    }

    if (!acceptedTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept the terms and conditions'),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration form submitted'),
      ),
    );
  }

  void openLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    businessController.dispose();
    panController.dispose();
    emailController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Widget _fieldLabel(String label, {String? note}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF182033),
            fontSize: 13,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (note != null)
          Text(
            note,
            style: const TextStyle(
              color: Color(0xFF4A4E5E),
              fontSize: 11,
            ),
          ),
      ],
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    TextInputType? keyboardType,
    Widget? suffixIcon,
    String? prefixText,
    bool obscureText = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, size: 19, color: const Color(0xFF6D7180)),
        prefixText: prefixText,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(13),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F8FF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.maybePop(context),
                    icon: const Icon(Icons.arrow_back),
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(0xFFF0F1FF),
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFEDEEFF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      '● Step 1 of 3: Business Identity',
                      style: TextStyle(
                        color: Color(0xFF414456),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(5),
                child: const LinearProgressIndicator(
                  value: 1 / 3,
                  minHeight: 5,
                  backgroundColor: Color(0xFFE1E3F8),
                  valueColor: AlwaysStoppedAnimation(Color(0xFF00695C)),
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Create SupplyLink Account',
                style: TextStyle(
                  color: Color(0xFF182033),
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Connect direct with 10,000+ verified factories & distributors across Nepal and South Asia.',
                style: TextStyle(
                  color: Color(0xFF414456),
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'ACCOUNT SPECIALIZATION',
                style: TextStyle(
                  color: Color(0xFF4A4E5E),
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 7),
              Row(
                children: [
                  _roleCard(
                    'Buyer / Retailer',
                    'Wholesale Buyer',
                    Icons.storefront_outlined,
                  ),
                  const SizedBox(width: 8),
                  _roleCard(
                    'Supplier / Factory',
                    'Manufacturer',
                    Icons.factory_outlined,
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _fieldLabel('Authorized Representative Name', note: 'Required'),
              const SizedBox(height: 6),
              _textField(
                controller: nameController,
                hint: 'Your full name',
                icon: Icons.person_outline,
              ),
              const SizedBox(height: 13),
              _fieldLabel('Registered Business Name', note: 'As per registration'),
              const SizedBox(height: 6),
              _textField(
                controller: businessController,
                hint: 'e.g. Himalayan Retail Traders Pvt. Ltd.',
                icon: Icons.business_outlined,
              ),
              const SizedBox(height: 13),
              _fieldLabel('Business PAN / VAT Number', note: 'Optional for preview'),
              const SizedBox(height: 6),
              _textField(
                controller: panController,
                hint: 'E.G. 601234567',
                icon: Icons.badge_outlined,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 13),
              _fieldLabel('Work Email Address'),
              const SizedBox(height: 6),
              _textField(
                controller: emailController,
                hint: 'name@yourbusiness.np',
                icon: Icons.mail_outline,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 13),
              _fieldLabel(
                'Nepal Mobile Number',
                note: 'Instant OTP Gateway',
              ),
              const SizedBox(height: 6),
              _textField(
                controller: mobileController,
                hint: '98XXXXXXXX',
                icon: Icons.phone_android,
                prefixText: '+977  ',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 13),
              _fieldLabel('Create Master Password', note: '● Strong'),
              const SizedBox(height: 6),
              _textField(
                controller: passwordController,
                hint: 'Create a password',
                icon: Icons.lock_outline,
                obscureText: !passwordVisible,
                suffixIcon: IconButton(
                  icon: Icon(
                    passwordVisible ? Icons.visibility : Icons.visibility_off,
                  ),
                  onPressed: () {
                    setState(() {
                      passwordVisible = !passwordVisible;
                    });
                  },
                ),
              ),
              const SizedBox(height: 7),
              Row(
                children: List.generate(
                  4,
                  (index) => Expanded(
                    child: Container(
                      height: 3,
                      margin: const EdgeInsets.only(right: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF00695C),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Includes uppercase, special character & numbers',
                style: TextStyle(
                  color: Color(0xFF4A4E5E),
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 13),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.verified, color: Color(0xFF00A891), size: 20),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'FAST-TRACK VERIFICATION\nEligible for instant NPR 500,000 B2B working credit evaluation upon OTP verification.',
                        style: TextStyle(
                          color: Color(0xFF33434A),
                          fontSize: 11,
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 9),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: acceptedTerms,
                    onChanged: (value) {
                      setState(() {
                        acceptedTerms = value ?? false;
                      });
                    },
                    visualDensity: VisualDensity.compact,
                  ),
                  const Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(top: 10),
                      child: Text(
                        'I agree to SupplyLink Terms of Service, Wholesale Escrow Agreement, and Privacy Policy.',
                        style: TextStyle(fontSize: 11, height: 1.4),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: register,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF244BBB),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Continue to Mobile OTP Verification',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 17),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Row(
                children: [
                  Expanded(child: Divider(color: Color(0xFFD9DBE8))),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text(
                      'OR FAST-REGISTER WITH',
                      style: TextStyle(
                        color: Color(0xFF777B8B),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Expanded(child: Divider(color: Color(0xFFD9DBE8))),
                ],
              ),
              const SizedBox(height: 11),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Google sign-up is not set up yet.'),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF182033),
                    side: BorderSide.none,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                  icon: const Icon(Icons.g_mobiledata, color: Color(0xFF0645C0)),
                  label: const Text(
                    'Sign up with Google Workspace',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 9),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already registered on SupplyLink? ',
                    style: TextStyle(fontSize: 12),
                  ),
                  TextButton(
                    onPressed: openLogin,
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        color: Color(0xFF082F91),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roleCard(String role, String subtitle, IconData icon) {
    final selected = selectedRole == role;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => selectedRole = role),
        borderRadius: BorderRadius.circular(13),
        child: Container(
          height: 76,
          padding: const EdgeInsets.all(9),
          decoration: BoxDecoration(
            color: selected ? Colors.white : const Color(0xFFF0F1FF),
            border: Border.all(
              color: selected
                  ? const Color(0xFF244BBB)
                  : const Color(0xFFE6E7F5),
              width: selected ? 1.5 : 1,
            ),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(icon, size: 16, color: const Color(0xFF082F91)),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      role,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFF182033),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Color(0xFF4A4E5E),
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}