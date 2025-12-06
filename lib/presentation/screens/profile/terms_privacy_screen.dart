import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TermsPrivacyScreen extends StatefulWidget {
  const TermsPrivacyScreen({super.key});

  @override
  State<TermsPrivacyScreen> createState() => _TermsPrivacyScreenState();
}

class _TermsPrivacyScreenState extends State<TermsPrivacyScreen> {
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  int _selectedTab = 0; // 0: Terms, 1: Privacy

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(CupertinoIcons.back),
          color: textPrimary,
        ),
        title: Text(
          'Terms & Privacy',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        backgroundColor: cardColor,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Tab Bar
          _buildTabBar(),
          const SizedBox(height: 16),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: _selectedTab == 0 ? _buildTermsContent() : _buildPrivacyContent(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildTabButton(
              text: 'Terms of Service',
              isSelected: _selectedTab == 0,
              onTap: () {
                setState(() {
                  _selectedTab = 0;
                });
              },
            ),
          ),
          Expanded(
            child: _buildTabButton(
              text: 'Privacy Policy',
              isSelected: _selectedTab == 1,
              onTap: () {
                setState(() {
                  _selectedTab = 1;
                });
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabButton({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? primaryBlue : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: isSelected ? Colors.white : textSecondary,
              fontFamily: 'Inter',
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTermsContent() {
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
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Terms of Service',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Last Updated: December 2024',
              style: TextStyle(
                fontSize: 14,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 24),
            ..._buildTermsSections(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildTermsSections() {
    final sections = [
      {
        'title': '1. Acceptance of Terms',
        'content': 'By accessing and using this CRM application, you accept and agree to be bound by the terms and provisions of this agreement.',
      },
      {
        'title': '2. User Account',
        'content': 'You are responsible for maintaining the confidentiality of your account and password and for restricting access to your computer or device.',
      },
      {
        'title': '3. Data Usage',
        'content': 'You agree that the application may collect and use technical data and related information about your use of the software.',
      },
      {
        'title': '4. Prohibited Activities',
        'content': 'You may not use the service for any illegal purpose or in any manner inconsistent with these Terms of Service.',
      },
      {
        'title': '5. Service Modifications',
        'content': 'We reserve the right to modify or discontinue, temporarily or permanently, the service with or without notice.',
      },
      {
        'title': '6. Termination',
        'content': 'We may terminate your access to the service, without cause or notice, which may result in the forfeiture and destruction of all information associated with your account.',
      },
      {
        'title': '7. Limitation of Liability',
        'content': 'In no event shall the company be liable for any special, direct, indirect, consequential, or incidental damages arising out of or in connection with your use of the service.',
      },
    ];

    return sections.map((section) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              section['title'] as String,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              section['content'] as String,
              style: TextStyle(
                fontSize: 14,
                color: textSecondary,
                fontFamily: 'Inter',
                height: 1.5,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }

  Widget _buildPrivacyContent() {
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
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Privacy Policy',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Last Updated: December 2024',
              style: TextStyle(
                fontSize: 14,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 24),
            ..._buildPrivacySections(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPrivacySections() {
    final sections = [
      {
        'title': '1. Information We Collect',
        'content': 'We collect information you provide directly to us, such as when you create an account, update your profile, or use our services.',
      },
      {
        'title': '2. How We Use Your Information',
        'content': 'We use the information we collect to provide, maintain, and improve our services, to communicate with you, and to personalize your experience.',
      },
      {
        'title': '3. Information Sharing',
        'content': 'We do not sell your personal information. We may share your information with service providers who assist us in operating our services.',
      },
      {
        'title': '4. Data Security',
        'content': 'We implement appropriate technical and organizational security measures to protect your personal information against unauthorized access or disclosure.',
      },
      {
        'title': '5. Your Rights',
        'content': 'You have the right to access, correct, or delete your personal information. You can update your information in your account settings.',
      },
      {
        'title': '6. Cookies',
        'content': 'We use cookies and similar tracking technologies to track activity on our service and hold certain information.',
      },
      {
        'title': '7. Changes to This Policy',
        'content': 'We may update our Privacy Policy from time to time. We will notify you of any changes by posting the new Privacy Policy on this page.',
      },
    ];

    return sections.map((section) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              section['title'] as String,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              section['content'] as String,
              style: TextStyle(
                fontSize: 14,
                color: textSecondary,
                fontFamily: 'Inter',
                height: 1.5,
              ),
            ),
          ],
        ),
      );
    }).toList();
  }
}