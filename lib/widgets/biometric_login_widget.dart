import 'package:material_ui/material_ui.dart';
import 'package:local_auth/local_auth.dart';

class BiometricLogin extends StatefulWidget {
  final VoidCallback onAuthenticated;

  const BiometricLogin({super.key, required this.onAuthenticated});

  @override
  State<BiometricLogin> createState() => _BiometricLoginState();
}

class _BiometricLoginState extends State<BiometricLogin> {
  final LocalAuthentication auth = LocalAuthentication();

  bool isLoading = false;

  Future<void> authenticateUser() async {
    if (isLoading) return;

    setState(() {
      isLoading = true;
    });

    try {
      final bool supported = await auth.isDeviceSupported();

      final List<BiometricType> available = await auth.getAvailableBiometrics();

      if (!supported || available.isEmpty) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Biometric authentication is not available. '
                'Please use your password.',
              ),
            ),
          );
        }
        return;
      }

      final bool authenticated = await auth.authenticate(
        localizedReason: 'Sign in to your SupplyLink account',
        biometricOnly: true,
        persistAcrossBackgrounding: true,
      );

      if (authenticated && mounted) {
        widget.onAuthenticated();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Authentication failed. Please try again.'),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: authenticateUser,
      borderRadius: BorderRadius.circular(17),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: const Color(0xFFF0F1FF),
          borderRadius: BorderRadius.circular(17),
        ),
        child: Row(
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFDCE3FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.fingerprint,
                size: 27,
                color: Color(0xFF092F9E),
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Sign in with Face ID / Fingerprint',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF17213D),
                    ),
                  ),

                  const SizedBox(height: 3),

                  const Text(
                    'Quick Enterprise Access',
                    style: TextStyle(fontSize: 12, color: Color(0xFF454B63)),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            isLoading
                ? const SizedBox(
                    height: 23,
                    width: 23,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.sensors, color: Color(0xFF0645C0), size: 20),
          ],
        ),
      ),
    );
  }
}
