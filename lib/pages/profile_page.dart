import 'package:local_auth/local_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_preferences.dart';
import '../app_routes.dart';
import '../widgets/bottom_navigation_widget.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  static const _profileDefaults = {
    'name': 'Sarah Mitchell',
    'email': 'sarah@apexretail.np',
    'phone': '+977 9800000000',
    'company': 'Apex Retail Group',
    'address': 'East District, Kathmandu',
    'registration': '',
  };

  static const _profileKeys = {
    'name': 'profile.name',
    'email': 'profile.email',
    'phone': 'profile.phone',
    'company': 'profile.company',
    'address': 'profile.address',
    'registration': 'profile.registration',
  };

  static const _notificationKeys = {
    'orders': 'notifications.orders',
    'messages': 'notifications.messages',
    'offers': 'notifications.offers',
  };

  final Map<String, String> _profile = Map.of(_profileDefaults);
  bool _orderNotifications = true;
  bool _messageNotifications = true;
  bool _offerNotifications = false;
  bool _biometricEnabled = true;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadPreferences();
  }

  Future<void> _loadPreferences() async {
    final preferences = await SharedPreferences.getInstance();
    if (!mounted) return;

    setState(() {
      for (final entry in _profileKeys.entries) {
        _profile[entry.key] =
            preferences.getString(entry.value) ?? _profileDefaults[entry.key]!;
      }
      _orderNotifications =
          preferences.getBool(_notificationKeys['orders']!) ?? true;
      _messageNotifications =
          preferences.getBool(_notificationKeys['messages']!) ?? true;
      _offerNotifications =
          preferences.getBool(_notificationKeys['offers']!) ?? false;
      _biometricEnabled =
          preferences.getBool(AppPreferences.biometricSignInEnabled) ?? true;
      _loading = false;
    });
  }

  Future<void> _editDetails({
    required String title,
    required Map<String, String> values,
  }) async {
    final updatedValues = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => _EditDetailsDialog(title: title, values: values),
    );
    if (updatedValues == null || !mounted) return;

    final preferences = await SharedPreferences.getInstance();
    for (final entry in updatedValues.entries) {
      final key = _profileKeys[entry.key]!;
      final saved = await preferences.setString(key, entry.value.trim());
      if (!saved) {
        _showNotice('Could not save $title. Please try again.');
        return;
      }
    }

    setState(() => _profile.addAll(updatedValues));
    _showNotice('$title saved.');
  }

  Future<void> _showNotifications() async {
    var orders = _orderNotifications;
    var messages = _messageNotifications;
    var offers = _offerNotifications;

    final shouldSave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Notification preferences'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Order updates'),
                value: orders,
                onChanged: (value) => setDialogState(() => orders = value),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Messages'),
                value: messages,
                onChanged: (value) => setDialogState(() => messages = value),
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Offers and announcements'),
                value: offers,
                onChanged: (value) => setDialogState(() => offers = value),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (shouldSave != true || !mounted) return;

    final preferences = await SharedPreferences.getInstance();
    final results = await Future.wait([
      preferences.setBool(_notificationKeys['orders']!, orders),
      preferences.setBool(_notificationKeys['messages']!, messages),
      preferences.setBool(_notificationKeys['offers']!, offers),
    ]);
    if (results.contains(false)) {
      _showNotice('Could not save notification preferences. Please try again.');
      return;
    }

    setState(() {
      _orderNotifications = orders;
      _messageNotifications = messages;
      _offerNotifications = offers;
    });
    _showNotice('Notification preferences saved.');
  }

  Future<void> _showSecuritySettings() async {
    var enabled = _biometricEnabled;
    final shouldSave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Security settings'),
          content: SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Biometric sign-in'),
            subtitle: const Text('Use this device’s fingerprint or Face ID'),
            value: enabled,
            onChanged: (value) => setDialogState(() => enabled = value),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (shouldSave != true || !mounted) return;

    if (enabled) {
      final auth = LocalAuthentication();
      final supported = await auth.isDeviceSupported();
      final biometrics = await auth.getAvailableBiometrics();
      if (!supported || biometrics.isEmpty) {
        _showNotice(
          'Set up biometrics on this device before enabling sign-in.',
        );
        return;
      }
    }

    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setBool(
      AppPreferences.biometricSignInEnabled,
      enabled,
    );
    if (!saved) {
      _showNotice('Could not save security settings. Please try again.');
      return;
    }

    setState(() => _biometricEnabled = enabled);
    _showNotice('Security settings saved.');
  }

  Future<void> _signOut() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Sign out?'),
        content: const Text('You will return to the sign-in screen.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Sign out'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginPage()),
      (_) => false,
    );
  }

  void _showNotice(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(title: const Text('Profile')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(18),
              children: [
                _profileCard(),
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.only(left: 4, bottom: 8),
                  child: Text(
                    'ACCOUNT',
                    style: TextStyle(
                      color: Color(0xFF6D7483),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.6,
                    ),
                  ),
                ),
                _ProfileOption(
                  icon: Icons.person_outline,
                  title: 'Personal information',
                  subtitle: '${_profile['email']} · ${_profile['phone']}',
                  onTap: () => _editDetails(
                    title: 'Personal information',
                    values: {
                      'name': _profile['name']!,
                      'email': _profile['email']!,
                      'phone': _profile['phone']!,
                    },
                  ),
                ),
                _ProfileOption(
                  icon: Icons.apartment_outlined,
                  title: 'Business details',
                  subtitle: '${_profile['company']} · ${_profile['address']}',
                  onTap: () => _editDetails(
                    title: 'Business details',
                    values: {
                      'company': _profile['company']!,
                      'address': _profile['address']!,
                      'registration': _profile['registration']!,
                    },
                  ),
                ),
                _ProfileOption(
                  icon: Icons.notifications_none,
                  title: 'Notifications',
                  subtitle: _notificationSummary,
                  onTap: _showNotifications,
                ),
                _ProfileOption(
                  icon: Icons.security_outlined,
                  title: 'Security',
                  subtitle: _biometricEnabled
                      ? 'Biometric sign-in is on'
                      : 'Biometric sign-in is off',
                  onTap: _showSecuritySettings,
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: _signOut,
                  icon: const Icon(Icons.logout),
                  label: const Text('Sign out'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFB42318),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ],
            ),
      bottomNavigationBar: BottomNavigationWidget(
        selectedIndex: 4,
        onTap: (index) => navigateToSection(context, index, 4),
      ),
    );
  }

  String get _notificationSummary {
    final enabled = [
      if (_orderNotifications) 'orders',
      if (_messageNotifications) 'messages',
      if (_offerNotifications) 'offers',
    ];
    return enabled.isEmpty ? 'All notifications are off' : enabled.join(', ');
  }

  Widget _profileCard() {
    final name = _profile['name']!;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE6EAF1)),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 38,
            backgroundColor: const Color(0xFFE5EDFF),
            child: Text(
              name.isEmpty ? '?' : name[0].toUpperCase(),
              style: const TextStyle(
                color: Color(0xFF123B8C),
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            name,
            style: const TextStyle(
              color: Color(0xFF182033),
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Buyer / Retailer',
            style: TextStyle(color: Color(0xFF6D7483)),
          ),
          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.business_outlined, color: Color(0xFF2146B8)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _profile['company']!,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
              const Icon(Icons.verified, color: Color(0xFF087A62), size: 18),
            ],
          ),
        ],
      ),
    );
  }
}

class _EditDetailsDialog extends StatefulWidget {
  final String title;
  final Map<String, String> values;

  const _EditDetailsDialog({required this.title, required this.values});

  @override
  State<_EditDetailsDialog> createState() => _EditDetailsDialogState();
}

class _EditDetailsDialogState extends State<_EditDetailsDialog> {
  final _formKey = GlobalKey<FormState>();
  late final Map<String, TextEditingController> _controllers;

  static const _labels = {
    'name': 'Full name',
    'email': 'Email address',
    'phone': 'Phone number',
    'company': 'Company name',
    'address': 'Business address',
    'registration': 'Business registration number',
  };

  @override
  void initState() {
    super.initState();
    _controllers = {
      for (final entry in widget.values.entries)
        entry.key: TextEditingController(text: entry.value),
    };
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.title),
      content: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final entry in _controllers.entries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: TextFormField(
                    key: ValueKey('profile-${entry.key}'),
                    controller: entry.value,
                    keyboardType: entry.key == 'email'
                        ? TextInputType.emailAddress
                        : entry.key == 'phone'
                        ? TextInputType.phone
                        : TextInputType.text,
                    decoration: InputDecoration(
                      labelText: _labels[entry.key],
                      border: const OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (entry.key == 'registration' &&
                          (value == null || value.trim().isEmpty)) {
                        return null;
                      }
                      if (value == null || value.trim().isEmpty) {
                        return 'Required';
                      }
                      if (entry.key == 'email' &&
                          !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                              .hasMatch(value.trim())) {
                        return 'Enter a valid email address';
                      }
                      return null;
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (!_formKey.currentState!.validate()) return;
            Navigator.pop(
              context,
              _controllers.map((key, value) => MapEntry(key, value.text)),
            );
          },
          child: const Text('Save'),
        ),
      ],
    );
  }
}

class _ProfileOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ProfileOption({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: Color(0xFFE6EAF1)),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: const Color(0xFF2146B8)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
        trailing: const Icon(Icons.chevron_right, color: Color(0xFF8A91A0)),
      ),
    );
  }
}
