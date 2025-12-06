import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  // Color scheme matching dashboard
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);
  
  // Settings state
  bool _notificationsEnabled = true;
  bool _emailNotifications = true;
  bool _darkMode = false;
  bool _twoFactorAuth = true;
  bool _biometricLogin = false;
  String _selectedLanguage = 'English';
  String _selectedCurrency = 'USD';
  String _selectedTimezone = 'GMT-5 (EST)';
  String _selectedDateFormat = 'MM/dd/yyyy';

  final List<String> languages = ['English', 'Spanish', 'French', 'German', 'Chinese'];
  final List<String> currencies = ['USD', 'EUR', 'GBP', 'JPY', 'CAD'];
  final List<String> timezones = [
    'GMT-5 (EST)',
    'GMT-8 (PST)',
    'GMT+0 (GMT)',
    'GMT+1 (CET)',
    'GMT+5:30 (IST)'
  ];
  final List<String> dateFormats = [
    'MM/dd/yyyy',
    'dd/MM/yyyy',
    'yyyy-MM-dd',
    'MMMM dd, yyyy'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Profile Section
            _buildProfileSection(),
            const SizedBox(height: 24),
            
            // Account Settings
            _buildSectionHeader('Account Settings'),
            const SizedBox(height: 12),
            _buildAccountSettings(),
            const SizedBox(height: 24),
            
            // Notification Settings
            _buildSectionHeader('Notifications'),
            const SizedBox(height: 12),
            _buildNotificationSettings(),
            const SizedBox(height: 24),
            
            // Display & Language
            _buildSectionHeader('Display & Language'),
            const SizedBox(height: 12),
            _buildDisplaySettings(),
            const SizedBox(height: 24),
            
            // Privacy & Security
            _buildSectionHeader('Privacy & Security'),
            const SizedBox(height: 12),
            _buildPrivacySettings(),
            const SizedBox(height: 24),
            
            // Support & About
            _buildSectionHeader('Support & About'),
            const SizedBox(height: 12),
            _buildSupportSection(),
            const SizedBox(height: 32),
            
            // Logout Button
            _buildLogoutButton(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_rounded, color: Color(0xFF1F2937)),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'Settings',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: textPrimary,
          fontFamily: 'Inter',
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: Icon(Icons.save_rounded, color: primaryBlue),
          onPressed: _saveSettings,
        ),
      ],
    );
  }

  Widget _buildProfileSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: primaryBlue.withOpacity(0.2), width: 2),
                  image: const DecorationImage(
                    image: NetworkImage(
                      'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: GestureDetector(
                  onTap: _changeProfilePicture,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: primaryBlue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(Icons.edit, color: Colors.white, size: 14),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'John Doe',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'john.doe@company.com',
                  style: TextStyle(
                    fontSize: 14,
                    color: textSecondary,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: primaryBlue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.workspace_premium_rounded,
                              size: 14, color: primaryBlue),
                          const SizedBox(width: 4),
                          Text(
                            'Sales Manager',
                            style: TextStyle(
                              fontSize: 12,
                              color: primaryBlue,
                              fontWeight: FontWeight.w600,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: _editProfile,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          'Edit Profile',
                          style: TextStyle(
                            fontSize: 12,
                            color: textSecondary,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: textPrimary,
          fontFamily: 'Inter',
        ),
      ),
    );
  }

  Widget _buildAccountSettings() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildSettingItem(
            icon: Icons.email_rounded,
            title: 'Email Address',
            subtitle: 'john.doe@company.com',
            onTap: _changeEmail,
            showTrailing: true,
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.phone_rounded,
            title: 'Phone Number',
            subtitle: '+1 (555) 123-4567',
            onTap: _changePhone,
            showTrailing: true,
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.lock_rounded,
            title: 'Change Password',
            subtitle: 'Last changed 30 days ago',
            onTap: _changePassword,
            showTrailing: true,
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.payment_rounded,
            title: 'Billing & Subscription',
            subtitle: 'Professional Plan - \$29.99/month',
            onTap: _manageSubscription,
            showTrailing: true,
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationSettings() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildToggleItem(
            icon: Icons.notifications_active_rounded,
            title: 'Push Notifications',
            subtitle: 'Receive push notifications',
            value: _notificationsEnabled,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),
          _buildDivider(),
          _buildToggleItem(
            icon: Icons.email_rounded,
            title: 'Email Notifications',
            subtitle: 'Receive email updates',
            value: _emailNotifications,
            onChanged: (value) {
              setState(() {
                _emailNotifications = value;
              });
            },
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.schedule_rounded,
            title: 'Notification Schedule',
            subtitle: '9:00 AM - 6:00 PM',
            onTap: _setNotificationSchedule,
            showTrailing: true,
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.topic_rounded,
            title: 'Notification Topics',
            subtitle: 'Customize what you receive',
            onTap: _customizeTopics,
            showTrailing: true,
          ),
        ],
      ),
    );
  }

  Widget _buildDisplaySettings() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildToggleItem(
            icon: Icons.dark_mode_rounded,
            title: 'Dark Mode',
            subtitle: 'Switch to dark theme',
            value: _darkMode,
            onChanged: (value) {
              setState(() {
                _darkMode = value;
              });
            },
          ),
          _buildDivider(),
          _buildDropdownItem(
            icon: Icons.language_rounded,
            title: 'Language',
            subtitle: _selectedLanguage,
            items: languages,
            selectedValue: _selectedLanguage,
            onChanged: (value) {
              setState(() {
                _selectedLanguage = value!;
              });
            },
          ),
          _buildDivider(),
          _buildDropdownItem(
            icon: Icons.currency_exchange_rounded,
            title: 'Currency',
            subtitle: _selectedCurrency,
            items: currencies,
            selectedValue: _selectedCurrency,
            onChanged: (value) {
              setState(() {
                _selectedCurrency = value!;
              });
            },
          ),
          _buildDivider(),
          _buildDropdownItem(
            icon: Icons.access_time_rounded,
            title: 'Timezone',
            subtitle: _selectedTimezone,
            items: timezones,
            selectedValue: _selectedTimezone,
            onChanged: (value) {
              setState(() {
                _selectedTimezone = value!;
              });
            },
          ),
          _buildDivider(),
          _buildDropdownItem(
            icon: Icons.calendar_today_rounded,
            title: 'Date Format',
            subtitle: _selectedDateFormat,
            items: dateFormats,
            selectedValue: _selectedDateFormat,
            onChanged: (value) {
              setState(() {
                _selectedDateFormat = value!;
              });
            },
          ),
        ],
      ),
    );
  }

  Widget _buildPrivacySettings() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildToggleItem(
            icon: Icons.security_rounded,
            title: 'Two-Factor Authentication',
            subtitle: 'Enhanced security',
            value: _twoFactorAuth,
            onChanged: (value) {
              setState(() {
                _twoFactorAuth = value;
              });
            },
          ),
          _buildDivider(),
          _buildToggleItem(
            icon: Icons.fingerprint_rounded,
            title: 'Biometric Login',
            subtitle: 'Use fingerprint or face ID',
            value: _biometricLogin,
            onChanged: (value) {
              setState(() {
                _biometricLogin = value;
              });
            },
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.privacy_tip_rounded,
            title: 'Privacy Policy',
            subtitle: 'View our privacy practices',
            onTap: _viewPrivacyPolicy,
            showTrailing: true,
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.shield_rounded,
            title: 'Data Export',
            subtitle: 'Download your data',
            onTap: _exportData,
            showTrailing: true,
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.delete_forever_rounded,
            title: 'Delete Account',
            subtitle: 'Permanently remove account',
            onTap: _deleteAccount,
            showTrailing: true,
            isDestructive: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSupportSection() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildSettingItem(
            icon: Icons.help_center_rounded,
            title: 'Help Center',
            subtitle: 'Get answers to FAQs',
            onTap: _openHelpCenter,
            showTrailing: true,
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.contact_support_rounded,
            title: 'Contact Support',
            subtitle: 'Get in touch with our team',
            onTap: _contactSupport,
            showTrailing: true,
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.bug_report_rounded,
            title: 'Report a Bug',
            subtitle: 'Found an issue? Let us know',
            onTap: _reportBug,
            showTrailing: true,
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.update_rounded,
            title: 'App Version',
            subtitle: 'CRM Pro v2.1.0',
            onTap: _checkForUpdates,
            showTrailing: false,
          ),
          _buildDivider(),
          _buildSettingItem(
            icon: Icons.info_rounded,
            title: 'About CRM Pro',
            subtitle: 'Learn more about our app',
            onTap: _viewAbout,
            showTrailing: true,
          ),
        ],
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    bool showTrailing = false,
    bool isDestructive = false,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: isDestructive
              ? Colors.red.withOpacity(0.1)
              : primaryBlue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: isDestructive ? Colors.red : primaryBlue,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: isDestructive ? Colors.red : textPrimary,
          fontFamily: 'Inter',
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 13,
          color: textSecondary,
          fontFamily: 'Inter',
        ),
      ),
      trailing: showTrailing
          ? Icon(
              Icons.chevron_right_rounded,
              color: textSecondary.withOpacity(0.5),
            )
          : null,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }

  Widget _buildToggleItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: primaryBlue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: primaryBlue,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: textPrimary,
          fontFamily: 'Inter',
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 13,
          color: textSecondary,
          fontFamily: 'Inter',
        ),
      ),
      trailing: Switch.adaptive(
        value: value,
        onChanged: onChanged,
        activeColor: primaryBlue,
        activeTrackColor: primaryBlue.withOpacity(0.3),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }

  Widget _buildDropdownItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required List<String> items,
    required String selectedValue,
    required ValueChanged<String?> onChanged,
  }) {
    return ListTile(
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: primaryBlue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          color: primaryBlue,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: textPrimary,
          fontFamily: 'Inter',
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 13,
          color: textSecondary,
          fontFamily: 'Inter',
        ),
      ),
      trailing: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedValue,
          icon: Icon(Icons.arrow_drop_down_rounded,
              color: textSecondary.withOpacity(0.5)),
          items: items.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
            );
          }).toList(),
          onChanged: onChanged,
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Divider(height: 1, color: Colors.grey.withOpacity(0.1)),
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: _confirmLogout,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          foregroundColor: Colors.red,
          elevation: 0,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
            side: BorderSide(color: Colors.red.withOpacity(0.3), width: 1.5),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.logout_rounded, size: 20),
            const SizedBox(width: 8),
            Text(
              'Log Out',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Action methods (stubs - implement as needed)
  void _saveSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Settings saved successfully'),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _changeProfilePicture() {
    // Implement profile picture change
  }

  void _editProfile() {
    // Implement edit profile
  }

  void _changeEmail() {
    // Implement change email
  }

  void _changePhone() {
    // Implement change phone
  }

  void _changePassword() {
    // Implement change password
  }

  void _manageSubscription() {
    // Implement subscription management
  }

  void _setNotificationSchedule() {
    // Implement notification schedule
  }

  void _customizeTopics() {
    // Implement topics customization
  }

  void _viewPrivacyPolicy() {
    // Implement privacy policy view
  }

  void _exportData() {
    // Implement data export
  }

  void _deleteAccount() {
    // Show confirmation dialog for account deletion
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Account'),
        content: Text('Are you sure you want to delete your account? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement account deletion
            },
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _openHelpCenter() {
    // Implement help center
  }

  void _contactSupport() {
    // Implement contact support
  }

  void _reportBug() {
    // Implement bug report
  }

  void _checkForUpdates() {
    // Implement update check
  }

  void _viewAbout() {
    // Implement about view
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            Icon(Icons.logout_rounded, color: Colors.red),
            SizedBox(width: 12),
            Text('Log Out'),
          ],
        ),
        content: Text('Are you sure you want to log out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement logout logic
              Navigator.pop(context); // Go back to dashboard
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: Text('Log Out'),
          ),
        ],
      ),
    );
  }
}