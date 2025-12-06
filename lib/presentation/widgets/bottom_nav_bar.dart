import 'package:crm_app/presentation/screens/ai_assistant_screen.dart';
import 'package:crm_app/presentation/screens/crm_dashboard_screen.dart';
import 'package:crm_app/presentation/screens/customers_screen.dart';
import 'package:crm_app/presentation/screens/leads_screen.dart';
import 'package:crm_app/presentation/screens/profile_screen.dart';
import 'package:flutter/material.dart';

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const CRMDashboardScreen(),
    const LeadsScreen(),
    const CustomersScreen(),
    const ProfileScreen(),
  ];

  final Color primaryBlue = const Color(0xFF1A5BC8);
  final Color primaryDarkBlue = const Color(0xFF0A32B8);
  final Color accentColor = const Color(0xFF6FD4FF);

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onAITapped() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AIAssistantScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _screens[_selectedIndex],
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: _BeautifulNavBar(
              currentIndex: _selectedIndex,
              onTap: _onItemTapped,
              onAITapped: _onAITapped,
              primaryBlue: primaryBlue,
              primaryDarkBlue: primaryDarkBlue,
              accentColor: accentColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _BeautifulNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final VoidCallback onAITapped;
  final Color primaryBlue;
  final Color primaryDarkBlue;
  final Color accentColor;

  const _BeautifulNavBar({
    required this.currentIndex,
    required this.onTap,
    required this.onAITapped,
    required this.primaryBlue,
    required this.primaryDarkBlue,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    final isSmall = width < 360;
    final isLarge = width > 400;

    final navHeight = isSmall ? 65.0 : (isLarge ? 75.0 : 70.0);
    final aiSize = isSmall ? 58.0 : (isLarge ? 68.0 : 64.0);
    final iconSize = isSmall ? 16.0 : (isLarge ? 20.0 : 18.0);
    final fontSize = isSmall ? 9.0 : (isLarge ? 11.0 : 10.0);
    final itemIconSize = isSmall ? 32.0 : (isLarge ? 38.0 : 36.0);

    return SizedBox(
      height: navHeight + 10,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Container(
            height: navHeight,
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: primaryDarkBlue.withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                _NavItem(
                  icon: Icons.dashboard_customize_rounded,
                  label: 'Dashboard',
                  isActive: currentIndex == 0,
                  onTap: () => onTap(0),
                  iconSize: iconSize,
                  fontSize: fontSize,
                  itemIconSize: itemIconSize,
                  primaryBlue: primaryBlue,
                  primaryDarkBlue: primaryDarkBlue,
                ),
                _NavItem(
                  icon: Icons.leaderboard_rounded,
                  label: 'Leads',
                  isActive: currentIndex == 1,
                  onTap: () => onTap(1),
                  iconSize: iconSize,
                  fontSize: fontSize,
                  itemIconSize: itemIconSize,
                  primaryBlue: primaryBlue,
                  primaryDarkBlue: primaryDarkBlue,
                ),
                const Expanded(child: SizedBox()),
                _NavItem(
                  icon: Icons.people_alt_rounded,
                  label: 'Customers',
                  isActive: currentIndex == 2,
                  onTap: () => onTap(2),
                  iconSize: iconSize,
                  fontSize: fontSize,
                  itemIconSize: itemIconSize,
                  primaryBlue: primaryBlue,
                  primaryDarkBlue: primaryDarkBlue,
                ),
                _NavItem(
                  icon: Icons.person_rounded,
                  label: 'Profile',
                  isActive: currentIndex == 3,
                  onTap: () => onTap(3),
                  iconSize: iconSize,
                  fontSize: fontSize,
                  itemIconSize: itemIconSize,
                  primaryBlue: primaryBlue,
                  primaryDarkBlue: primaryDarkBlue,
                ),
              ],
            ),
          ),
          Positioned(
            top: 0,
            child: _AICenterButton(
              onTap: onAITapped,
              buttonSize: aiSize,
              iconSize: iconSize * 1.6,
              primaryBlue: primaryBlue,
              primaryDarkBlue: primaryDarkBlue,
              accentColor: accentColor,
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback onTap;
  final double iconSize;
  final double fontSize;
  final double itemIconSize;
  final Color primaryBlue;
  final Color primaryDarkBlue;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.isActive,
    required this.onTap,
    required this.iconSize,
    required this.fontSize,
    required this.itemIconSize,
    required this.primaryBlue,
    required this.primaryDarkBlue,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: itemIconSize,
                height: itemIconSize,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: isActive
                      ? LinearGradient(colors: [primaryBlue, primaryDarkBlue])
                      : null,
                ),
                child: Icon(
                  icon,
                  size: iconSize,
                  color: isActive ? Colors.white : Colors.grey,
                ),
              ),
              Text(
                label,
                style: TextStyle(
                  color: isActive ? primaryBlue : Colors.grey,
                  fontSize: fontSize,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AICenterButton extends StatelessWidget {
  final VoidCallback onTap;
  final double buttonSize;
  final double iconSize;
  final Color primaryBlue;
  final Color primaryDarkBlue;
  final Color accentColor;

  const _AICenterButton({
    required this.onTap,
    required this.buttonSize,
    required this.iconSize,
    required this.primaryBlue,
    required this.primaryDarkBlue,
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      shape: const CircleBorder(),
      elevation: 12,
      shadowColor: primaryBlue.withOpacity(0.3),
      child: Container(
        width: buttonSize,
        height: buttonSize,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [primaryBlue, primaryDarkBlue],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: primaryBlue.withOpacity(0.3),
              blurRadius: 15,
              offset: const Offset(0, 8),
              spreadRadius: 2,
            ),
            BoxShadow(
              color: primaryDarkBlue.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
          border: Border.all(color: Colors.white.withOpacity(0.3), width: 3),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(buttonSize / 2),
            child: Center(
              child: Icon(
                Icons.auto_awesome_rounded,
                size: iconSize,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}


