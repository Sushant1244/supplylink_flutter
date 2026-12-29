import 'package:material_ui/material_ui.dart';
import 'package:local_auth/local_auth.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_preferences.dart';

class BiometricLogin extends StatefulWidget {
  final VoidCallback onAuthenticated;

  const BiometricLogin({super.key, required this.onAuthenticated});

  @override
  State<BiometricLogin> createState() => _BiometricLoginState();
}

class _BiometricLoginState extends State<BiometricLogin> {
  final LocalAuthentication auth = LocalAuthentication();

  bool isLoading = false;
  bool isEnabled = true;

  @override
  void initState() {
    super.initState();
    _loadPreference();
  }

  Future<void> _loadPreference() async {
    final preferences = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      isEnabled =
          preferences.getBool(AppPreferences.biometricSignInEnabled) ?? true;
    });
  }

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
    } on LocalAuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(_authenticationError(e))));
      }
    } on PlatformException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e.message?.isNotEmpty == true
                  ? e.message!
                  : 'Authentication failed. Please try again.',
            ),
          ),
        );
      }
    } catch (_) {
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

  String _authenticationError(LocalAuthException error) {
    switch (error.code) {
      case LocalAuthExceptionCode.userCanceled:
      case LocalAuthExceptionCode.systemCanceled:
        return 'Authentication canceled.';
      case LocalAuthExceptionCode.noBiometricHardware:
        return 'This device does not support biometric authentication.';
      case LocalAuthExceptionCode.noBiometricsEnrolled:
      case LocalAuthExceptionCode.noCredentialsSet:
        return 'Set up Face ID or fingerprint in device settings, then try again.';
      case LocalAuthExceptionCode.temporaryLockout:
      case LocalAuthExceptionCode.biometricLockout:
        return 'Biometric authentication is locked. Try again later or use your password.';
      case LocalAuthExceptionCode.userRequestedFallback:
        return 'Use your password to sign in.';
      default:
        return error.description?.isNotEmpty == true
            ? error.description!
            : 'Authentication failed. Please try again.';
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!isEnabled) return const SizedBox.shrink();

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
