import 'package:crm_app/presentation/screens/profile/change_password_screen.dart';
import 'package:crm_app/presentation/screens/profile/edit_profile_screen.dart';
import 'package:crm_app/presentation/screens/profile/help_support_screen.dart';
import 'package:crm_app/presentation/screens/profile/notification_settings_screen.dart';
import 'package:crm_app/presentation/screens/profile/performance_reports_screen.dart';
import 'package:crm_app/presentation/screens/profile/terms_privacy_screen.dart';
import 'package:flutter/material.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryBlue = const Color(0xFF0B47B0);
    final Color primaryDarkBlue = const Color(0xFF011096);
    final Color accentColor = const Color(0xFF4FC3F7);
    final Color backgroundColor = const Color(0xFFF8FAFD);
    final Color cardColor = Colors.white;
    final Color textPrimary = const Color(0xFF1F2937);
    final Color textSecondary = const Color(0xFF6B7280);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        leading: Container(),
        title: Text(
          'Profile',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        centerTitle: true,
        backgroundColor: cardColor,
        elevation: 0,
        actions: [Container(width: 48)],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildUserProfileCard(
              primaryBlue: primaryBlue,
              primaryDarkBlue: primaryDarkBlue,
              accentColor: accentColor,
              cardColor: cardColor,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              context: context,
            ),
            const SizedBox(height: 24),
            _buildMenuOptions(
              primaryBlue: primaryBlue,
              textPrimary: textPrimary,
              textSecondary: textSecondary,
              backgroundColor: backgroundColor,
              cardColor: cardColor,
              context: context,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserProfileCard({
    required Color primaryBlue,
    required Color primaryDarkBlue,
    required Color accentColor,
    required Color cardColor,
    required Color textPrimary,
    required Color textSecondary,
    required BuildContext context,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [primaryBlue, primaryDarkBlue],
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 50, color: primaryBlue),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const EditProfileScreen(),
                          ),
                        );
                      },
                      icon: Icon(Icons.edit, size: 16, color: primaryBlue),
                      padding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Rajesh Kumar',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: Colors.white,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Sales Executive – Sales Department',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.9),
                fontFamily: 'Inter',
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white.withOpacity(0.2)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.email_outlined,
                        size: 18,
                        color: Colors.white.withOpacity(0.9),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'rajesh.kumar@company.com',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.phone_outlined,
                        size: 18,
                        color: Colors.white.withOpacity(0.9),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          '+91 98765 43210',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Icon(
                        Icons.business_outlined,
                        size: 18,
                        color: Colors.white.withOpacity(0.9),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'ABC Enterprises Pvt. Ltd.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                            fontFamily: 'Inter',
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
      ),
    );
  }

  Widget _buildMenuOptions({
    required Color primaryBlue,
    required Color textPrimary,
    required Color textSecondary,
    required Color backgroundColor,
    required Color cardColor,
    required BuildContext context,
  }) {
    final List<MenuItem> menuItems = [
      MenuItem(
        icon: Icons.person_outline,
        title: 'My Details / Edit Profile',
        color: primaryBlue,
        screen: const EditProfileScreen(),
      ),
      MenuItem(
        icon: Icons.lock_outline,
        title: 'Change Password',
        color: const Color(0xFF10B981),
        screen: const ChangePasswordScreen(),
      ),
      MenuItem(
        icon: Icons.notifications_outlined,
        title: 'Notification Settings',
        color: const Color(0xFFF59E0B),
        screen: const NotificationSettingsScreen(),
      ),
      MenuItem(
        icon: Icons.bar_chart_outlined,
        title: 'My Performance / Reports',
        color: const Color(0xFF6366F1),
        screen: const PerformanceReportsScreen(),
      ),
      MenuItem(
        icon: Icons.help_outline,
        title: 'Help & Support',
        color: const Color(0xFF3B82F6),
        screen: const HelpSupportScreen(),
      ),
      MenuItem(
        icon: Icons.privacy_tip_outlined,
        title: 'Terms & Privacy Policy',
        color: textSecondary,
        screen: const TermsPrivacyScreen(),
      ),
    ];

    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            children: menuItems.map((item) {
              return _buildMenuItem(
                item: item,
                textPrimary: textPrimary,
                textSecondary: textSecondary,
                context: context,
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ListTile(
            onTap: _showLogoutDialog,
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFFFEE2E2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.logout,
                color: Color(0xFFDC2626),
                size: 20,
              ),
            ),
            title: Text(
              'Logout',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFDC2626),
                fontFamily: 'Inter',
              ),
            ),
            trailing: const Icon(Icons.chevron_right, color: Color(0xFFDC2626)),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMenuItem({
    required MenuItem item,
    required Color textPrimary,
    required Color textSecondary,
    required BuildContext context,
  }) {
    return Column(
      children: [
        ListTile(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => item.screen),
            );
          },
          leading: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: item.color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: item.color, size: 20),
          ),
          title: Text(
            item.title,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: textPrimary,
              fontFamily: 'Inter',
            ),
          ),
          trailing: Icon(Icons.chevron_right, color: textSecondary),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Divider(height: 1, color: textSecondary.withOpacity(0.1)),
        ),
      ],
    );
  }

  void _showLogoutDialog() {
    // This would need to be called from a StatefulWidget or using a context
    // For now, it's just a placeholder
  }
}

class MenuItem {
  final IconData icon;
  final String title;
  final Color color;
  final Widget screen;

  MenuItem({
    required this.icon,
    required this.title,
    required this.color,
    required this.screen,
  });
}