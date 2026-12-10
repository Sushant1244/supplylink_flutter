
import 'package:material_ui/material_ui.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  static const Color primaryBlue = Color(0xFF123AA8);
  static const Color teal = Color(0xFF00695C);
  static const Color background = Color(0xFFFAF9FF);

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final businessController = TextEditingController();
  final panController = TextEditingController();
  final emailController = TextEditingController();
  final mobileController = TextEditingController();
  final passwordController = TextEditingController();

  int selectedRole = 0;

  bool passwordVisible = false;
  bool agreedToTerms = true;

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

  void continueRegistration() {
    if (!_formKey.currentState!.validate()) return;

    if (!agreedToTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please accept the Terms and Privacy Policy'),
        ),
      );
      return;
    }

    // Navigate to Mobile OTP Verification page.
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Registration details submitted'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 8,
          ),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),

                const SizedBox(height: 9),

                _buildProgressBar(),

                const SizedBox(height: 14),

                _buildTitle(),

                const SizedBox(height: 13),

                _buildRoleSelector(),

                const SizedBox(height: 17),

                _buildTextField(
                  label: 'Authorized Representative Name',
                  hint: 'Ramesh Shrestha',
                  icon: Icons.person_outline,
                  controller: nameController,
                  required: true,
                ),

                _buildTextField(
                  label: 'Registered Business Name',
                  hint: 'e.g. Himalayan Retail Traders Pvt. Ltd.',
                  icon: Icons.business_outlined,
                  controller: businessController,
                  required: true,
                ),

                _buildTextField(
                  label: 'Business PAN / VAT Number',
                  hint: 'E.G. 601234567',
                  icon: Icons.badge_outlined,
                  controller: panController,
                  required: false,
                  optionalLabel: 'Optional for preview',
                ),

                _buildTextField(
                  label: 'Work Email Address',
                  hint: 'ramesh@himalayanretail.np',
                  icon: Icons.email_outlined,
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  required: true,
                ),

                _buildMobileField(),

                _buildPasswordField(),

                const SizedBox(height: 12),

                _buildVerificationCard(),

                const SizedBox(height: 12),

                _buildTerms(),

                const SizedBox(height: 17),

                _buildContinueButton(),

                const SizedBox(height: 12),

                _buildDivider(),

                const SizedBox(height: 12),

                _buildGoogleButton(),

                const SizedBox(height: 17),

                _buildSignIn(),

                const SizedBox(height: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          height: 35,
          width: 35,
          decoration: const BoxDecoration(
            color: Color(0xFFEDEEFF),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            padding: EdgeInsets.zero,
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(
              Icons.arrow_back,
              size: 18,
              color: Color(0xFF17213A),
            ),
          ),
        ),

        const Spacer(),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFEDEEFF),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Row(
            children: [
              Icon(
                Icons.circle,
                color: Color(0xFF25C8BA),
                size: 7,
              ),
              SizedBox(width: 6),
              Text(
                'Step 1 of 3: Business Identity',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF343A50),
                ),
              ),
            ],
          ),
        ),

        const Spacer(),
        const SizedBox(width: 35),
      ],
    );
  }

  // Progress bar
  Widget _buildProgressBar() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        height: 4,
        color: const Color(0xFFE0E3FF),
        child: const Row(
          children: [
            Expanded(
              flex: 1,
              child: ColoredBox(
                color: teal,
              ),
            ),
            Expanded(
              flex: 2,
              child: SizedBox(),
            ),
          ],
        ),
      ),
    );
  }

  // Page title
  Widget _buildTitle() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Create SupplyLink Account',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xFF17213A),
          ),
        ),
        SizedBox(height: 5),
        Text(
          'Connect direct with 10,000+ verified factories & distributors across Nepal and South Asia.',
          style: TextStyle(
            fontSize: 11.5,
            height: 1.5,
            color: Color(0xFF343A50),
          ),
        ),
        SizedBox(height: 12),
        Text(
          'ACCOUNT SPECIALIZATION',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 0.5,
            color: Color(0xFF343A50),
          ),
        ),
      ],
    );
  }

  // Buyer / Supplier selection
  Widget _buildRoleSelector() {
    return Row(
      children: [
        Expanded(
          child: _roleCard(
            index: 0,
            icon: Icons.storefront_outlined,
            role: 'Buyer / Retailer',
            title: 'Wholesale Buyer',
            description: 'Source at wholesale rates',
          ),
        ),

        const SizedBox(width: 6),

        Expanded(
          child: _roleCard(
            index: 1,
            icon: Icons.factory_outlined,
            role: 'Supplier / Factory',
            title: 'Manufacturer',
            description: 'Sell & receive bulk RFQs',
          ),
        ),
      ],
    );
  }

  Widget _roleCard({
    required int index,
    required IconData icon,
    required String role,
    required String title,
    required String description,
  }) {
    bool selected = selectedRole == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 79,
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          color: selected ? Colors.white : const Color(0xFFF0F1FF),
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: selected ? primaryBlue : Colors.transparent,
            width: 1.5,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  icon,
                  size: 13,
                  color: selected ? primaryBlue : Colors.blueGrey,
                ),
                const SizedBox(width: 5),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFFE5EAFF)
                          : const Color(0xFFE0E3F5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      role,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 8.5,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF263A78),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 7),

            Text(
              title,
              style: const TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17213A),
              ),
            ),

            const SizedBox(height: 3),

            Text(
              description,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 8.5,
                color: Color(0xFF555B6F),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // General text field
  Widget _buildTextField({
    required String label,
    required String hint,
    required IconData icon,
    required TextEditingController controller,
    bool required = true,
    String? optionalLabel,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17213A),
                ),
              ),
              if (optionalLabel != null)
                _smallLabel(optionalLabel)
              else if (required)
                const Text(
                  'Required',
                  style: TextStyle(
                    fontSize: 9,
                    color: Color(0xFF555B6F),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 6),

          SizedBox(
            height: 39,
            child: TextFormField(
              controller: controller,
              keyboardType: keyboardType,
              style: const TextStyle(fontSize: 11),
              decoration: _inputDecoration(
                hint: hint,
                icon: icon,
              ),
              validator: (value) {
                if (required &&
                    (value == null || value.trim().isEmpty)) {
                  return 'This field is required';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }

  // Mobile number
  Widget _buildMobileField() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Nepal Mobile Number',
                style: TextStyle(
                  fontSize: 10.5,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF17213A),
                ),
              ),
              Text(
                'Instant OTP Gateway',
                style: TextStyle(
                  fontSize: 9,
                  color: teal,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),

          SizedBox(
            height: 39,
            child: TextFormField(
              controller: mobileController,
              keyboardType: TextInputType.phone,
              style: const TextStyle(fontSize: 11),
              decoration: InputDecoration(
                hintText: '98XXXXXXXX',
                hintStyle: const TextStyle(
                  fontSize: 11,
                  color: Color(0xFF62677A),
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 55,
                  minHeight: 35,
                ),
                prefixIcon: Container(
                  margin: const EdgeInsets.only(
                    left: 8,
                    right: 8,
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F1FF),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('🇳🇵', style: TextStyle(fontSize: 11)),
                      SizedBox(width: 5),
                      Text(
                        '+977',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                suffixIcon: const Icon(
                  Icons.phone_android,
                  size: 16,
                  color: Color(0xFF62677A),
                ),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color(0xFFEDEDF4),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: const BorderSide(
                    color: Color(0xFFEDEDF4),
                  ),
                ),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter your mobile number';
                }
                if (!RegExp(r'^9[678]\d{8}$').hasMatch(value.trim())) {
                  return 'Enter a valid Nepal mobile number';
                }
                return null;
              },
            ),
          ),
        ],
      ),
    );
  }

  // Password field
  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Create Master Password',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.bold,
                color: Color(0xFF17213A),
              ),
            ),

            ValueListenableBuilder<TextEditingValue>(
              valueListenable: passwordController,
              builder: (context, value, child) {
                bool strong = value.text.length >= 8 &&
                    value.text.contains(RegExp(r'[A-Z]')) &&
                    value.text.contains(RegExp(r'[0-9]')) &&
                    value.text.contains(RegExp(r'[^A-Za-z0-9]'));

                return Row(
                  children: [
                    Icon(
                      Icons.circle,
                      size: 7,
                      color: strong ? teal : Colors.orange,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      strong ? 'Strong' : 'Required',
                      style: TextStyle(
                        fontSize: 9,
                        color: strong ? teal : Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),

        const SizedBox(height: 6),

        SizedBox(
          height: 39,
          child: TextFormField(
            controller: passwordController,
            obscureText: !passwordVisible,
            style: const TextStyle(fontSize: 11),
            decoration: InputDecoration(
              hintText: 'Create a password',
              hintStyle: const TextStyle(fontSize: 11),
              prefixIcon: const Icon(
                Icons.lock_outline,
                size: 15,
              ),
              suffixIcon: IconButton(
                padding: EdgeInsets.zero,
                onPressed: () {
                  setState(() {
                    passwordVisible = !passwordVisible;
                  });
                },
                icon: Icon(
                  passwordVisible
                      ? Icons.visibility
                      : Icons.visibility_off_outlined,
                  size: 15,
                  color: const Color(0xFF62677A),
                ),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Color(0xFFEDEDF4),
                ),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Color(0xFFEDEDF4),
                ),
              ),
            ),
            validator: (value) {
              if (value == null || value.length < 8) {
                return 'Password must contain at least 8 characters';
              }

              if (!value.contains(RegExp(r'[A-Z]')) ||
                  !value.contains(RegExp(r'[0-9]')) ||
                  !value.contains(RegExp(r'[^A-Za-z0-9]'))) {
                return 'Include uppercase, number and special character';
              }

              return null;
            },
          ),
        ),

        const SizedBox(height: 6),

        Row(
          children: List.generate(
            3,
            (index) => Expanded(
              child: Container(
                height: 3,
                margin: EdgeInsets.only(
                  right: index == 2 ? 0 : 5,
                ),
                decoration: BoxDecoration(
                  color: teal,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 5),

        const Text(
          'Includes uppercase, special character & numbers',
          style: TextStyle(
            fontSize: 8.5,
            color: Color(0xFF343A50),
          ),
        ),
      ],
    );
  }

  // Verification card
  Widget _buildVerificationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 25,
            width: 25,
            decoration: BoxDecoration(
              color: const Color(0xFF7AF0DC),
              borderRadius: BorderRadius.circular(7),
            ),
            child: const Icon(
              Icons.verified,
              color: teal,
              size: 17,
            ),
          ),

          const SizedBox(width: 9),

          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'FAST-TRACK VERIFICATION',
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: teal,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Eligible for instant NPR 500,000 B2B working credit evaluation upon OTP verification.',
                  style: TextStyle(
                    fontSize: 8.5,
                    height: 1.4,
                    color: Color(0xFF343A50),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Terms checkbox
  Widget _buildTerms() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 20,
          width: 20,
          child: Checkbox(
            value: agreedToTerms,
            activeColor: primaryBlue,
            onChanged: (value) {
              setState(() {
                agreedToTerms = value ?? false;
              });
            },
          ),
        ),

        const SizedBox(width: 5),

        const Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: 3),
            child: Text.rich(
              TextSpan(
                style: TextStyle(
                  fontSize: 8.5,
                  height: 1.5,
                  color: Color(0xFF42475A),
                ),
                children: [
                  TextSpan(text: 'I agree to SupplyLink '),
                  TextSpan(
                    text: 'Terms of Service',
                    style: TextStyle(
                      color: primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(text: ', Wholesale Escrow Agreement, and '),
                  TextSpan(
                    text: 'Privacy Policy',
                    style: TextStyle(
                      color: primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(text: '.'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Continue button
  Widget _buildContinueButton() {
    return SizedBox(
      height: 44,
      width: double.infinity,
      child: ElevatedButton(
        onPressed: continueRegistration,
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryBlue,
          foregroundColor: Colors.white,
          elevation: 3,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Continue to Mobile OTP Verification',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(width: 7),
            Icon(
              Icons.arrow_forward,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  // Divider
  Widget _buildDivider() {
    return const Row(
      children: [
        Expanded(child: Divider(color: Color(0xFFE8E8F2))),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'OR FAST-REGISTER WITH',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.bold,
              color: Color(0xFF777B8E),
            ),
          ),
        ),
        Expanded(child: Divider(color: Color(0xFFE8E8F2))),
      ],
    );
  }

  // Google button
  Widget _buildGoogleButton() {
    return SizedBox(
      height: 40,
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          // Connect Google Sign-In here.
        },
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF17213A),
          side: const BorderSide(
            color: Color(0xFFEDEDF4),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'G',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF4285F4),
              ),
            ),
            const SizedBox(width: 9),
            const Text(
              'Sign up with Google Workspace',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Sign in
  Widget _buildSignIn() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Already registered on SupplyLink? ',
          style: TextStyle(
            fontSize: 10,
            color: Color(0xFF42475A),
          ),
        ),

        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: const Text(
            'Sign In',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: primaryBlue,
            ),
          ),
        ),
      ],
    );
  }

  // Small label
  Widget _smallLabel(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFE7E9FC),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 8,
          color: Color(0xFF343A50),
        ),
      ),
    );
  }

  // Reusable input decoration
  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontSize: 10.5,
        color: Color(0xFF656A7E),
      ),
      prefixIcon: Icon(
        icon,
        size: 15,
        color: const Color(0xFF62677A),
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFFEDEDF4),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: Color(0xFFEDEDF4),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(
          color: primaryBlue,
          width: 1.2,
        ),
      ),
    );
  }
}
