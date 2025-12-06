import 'package:crm_app/presentation/screens/dashboard/calendar_screen.dart';
import 'package:crm_app/presentation/screens/dashboard/contacts_screen.dart';
import 'package:crm_app/presentation/screens/dashboard/deals_screen.dart';
import 'package:crm_app/presentation/screens/dashboard/help_screen.dart';
import 'package:crm_app/presentation/screens/dashboard/pipeline_screen.dart';
import 'package:crm_app/presentation/screens/dashboard/reports_screen.dart';
import 'package:crm_app/presentation/screens/dashboard/settings_screen.dart';
import 'package:crm_app/presentation/screens/dashboard/tasks_screen.dart';
import 'package:crm_app/presentation/screens/leads_screen.dart';
import 'package:crm_app/presentation/screens/profile/help_support_screen.dart';
import 'package:crm_app/presentation/screens/profile/performance_reports_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'dart:math';


class CRMDashboardScreen extends StatefulWidget {
  const CRMDashboardScreen({super.key});

  @override
  State<CRMDashboardScreen> createState() => _CRMDashboardScreenState();
}

class _CRMDashboardScreenState extends State<CRMDashboardScreen> {
  // Color scheme
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  // Drawer related
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  String _selectedMenuItem = 'Dashboard';
  String _userName = 'John Doe';
  String _userEmail = 'john.doe@company.com';
  String _userRole = 'Sales Manager';

  // Notification popup state
  bool _showNotificationPopup = false;

  // Sample data (same as before)
  final List<FollowUpTask> todayTasks = [
    FollowUpTask(
      icon: Icons.phone,
      title: 'Call',
      time: '10:30 AM',
      status: 'Pending',
    ),
    FollowUpTask(
      icon: Icons.video_call,
      title: 'Meeting',
      time: '2:00 PM',
      status: 'Confirmed',
    ),
    FollowUpTask(
      icon: Icons.email,
      title: 'Email',
      time: '4:45 PM',
      status: 'Completed',
    ),
  ];

  final List<LeadMetric> leadMetrics = [
    LeadMetric(title: 'New Leads', count: 42, icon: Icons.person_add),
    LeadMetric(title: 'In Progress', count: 28, icon: Icons.trending_up),
    LeadMetric(title: 'Converted', count: 16, icon: Icons.check_circle),
    LeadMetric(title: 'Lost', count: 8, icon: Icons.cancel),
  ];

  final List<PipelineStage> pipelineStages = [
    PipelineStage('Lead', 0.95),
    PipelineStage('Contacted', 0.75),
    PipelineStage('Proposal', 0.60),
    PipelineStage('Negotiation', 0.40),
    PipelineStage('Won', 0.20),
  ];

  final List<MonthlySales> monthlySales = [
    MonthlySales('Jan', 45000),
    MonthlySales('Feb', 52000),
    MonthlySales('Mar', 48000),
    MonthlySales('Apr', 61000),
    MonthlySales('May', 58000),
    MonthlySales('Jun', 72000),
  ];

  final List<UpcomingTask> upcomingTasks = [
    UpcomingTask(
      company: 'TechCorp Inc.',
      date: 'Today, 3:00 PM',
      type: 'Meeting',
    ),
    UpcomingTask(
      company: 'Global Solutions',
      date: 'Tomorrow, 11:00 AM',
      type: 'Call',
    ),
    UpcomingTask(
      company: 'Innovate LLC',
      date: 'June 25, 2:30 PM',
      type: 'Proposal Review',
    ),
  ];

  final List<NotificationItem> notifications = [
    NotificationItem(
      title: 'New lead assigned',
      subtitle: 'John Smith from Acme Corp',
      time: '10 min ago',
      isRead: false,
    ),
    NotificationItem(
      title: 'Meeting reminder',
      subtitle: 'Demo with TechCorp in 30 mins',
      time: '1 hour ago',
      isRead: true,
    ),
    NotificationItem(
      title: 'Proposal sent',
      subtitle: 'Sent to Global Solutions',
      time: '2 hours ago',
      isRead: false,
    ),
    NotificationItem(
      title: 'Payment received',
      subtitle: '\$5,000 from Innovate LLC',
      time: '3 hours ago',
      isRead: true,
    ),
    NotificationItem(
      title: 'Follow up required',
      subtitle: 'Contact Global Solutions',
      time: '5 hours ago',
      isRead: false,
    ),
  ];

  // Drawer menu items
  final List<DrawerMenuItem> menuItems = [
    DrawerMenuItem(
      title: 'Dashboard',
      icon: Icons.dashboard_rounded,
      route: '/dashboard',
    ),
    DrawerMenuItem(
      title: 'Leads',
      icon: Icons.people_alt_rounded,
      route: '/leads',
      badgeCount: 12,
    ),
    DrawerMenuItem(
      title: 'Contacts',
      icon: Icons.contacts_rounded,
      route: '/contacts',
    ),
    DrawerMenuItem(
      title: 'Deals',
      icon: Icons.handshake_rounded,
      route: '/deals',
      badgeCount: 8,
    ),
    DrawerMenuItem(
      title: 'Tasks',
      icon: Icons.task_alt_rounded,
      route: '/tasks',
      badgeCount: 5,
    ),
    DrawerMenuItem(
      title: 'Calendar',
      icon: Icons.calendar_month_rounded,
      route: '/calendar',
    ),
  ];

  final List<DrawerMenuItem> settingsItems = [
    DrawerMenuItem(
      title: 'Reports',
      icon: Icons.analytics_rounded,
      route: '/reports',
    ),
    DrawerMenuItem(
      title: 'Pipeline',
      icon: Icons.account_tree_rounded,
      route: '/pipeline',
    ),
    DrawerMenuItem(
      title: 'Settings',
      icon: Icons.settings_rounded,
      route: '/settings',
    ),
    DrawerMenuItem(title: 'Help', icon: Icons.help_rounded, route: '/help'),
    DrawerMenuItem(
      title: 'Logout',
      icon: Icons.logout_rounded,
      route: '/logout',
      isLogout: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: backgroundColor,
      drawer: _buildDrawer(),
      body: Stack(
        children: [
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top App Bar
                  _buildAppBar(),
                  const SizedBox(height: 24),

                  // Rest of your existing content...
                  _buildTodayFollowUps(),
                  const SizedBox(height: 24),
                  _buildLeadStatusSummary(),
                  const SizedBox(height: 24),
                  _buildPipelineFunnel(),
                  const SizedBox(height: 24),
                  _buildMonthlySalesChart(),
                  const SizedBox(height: 24),
                  _buildUpcomingTasks(),
                  const SizedBox(height: 24),
                  _buildNotifications(),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),

          // Notification Popup
          if (_showNotificationPopup) _buildNotificationPopup(),
        ],
      ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      width: MediaQuery.of(context).size.width * 0.75, // Reduced width
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(24)),
      ),
      elevation: 16,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Profile Section
            Container(
              padding: const EdgeInsets.fromLTRB(20, 40, 20, 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [primaryBlue.withOpacity(0.95), primaryDarkBlue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                ),
              ),

              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: 300,
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 2.5,
                              ),
                              image: const DecorationImage(
                                image: NetworkImage(
                                  'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=60',
                                ),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Container(
                              width: 16,
                              height: 16,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),
                      Text(
                        _userName,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _userEmail,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.white.withOpacity(0.9),
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 8),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.workspace_premium_rounded,
                              size: 14,
                              color: Colors.white.withOpacity(0.9),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              _userRole,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Quick Stats
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: primaryBlue.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: primaryBlue.withOpacity(0.1),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildQuickStat('Leads', '156', Icons.people_alt_rounded),
                    _buildQuickStat('Deals', '42', Icons.handshake_rounded),
                    _buildQuickStat('Tasks', '23', Icons.task_alt_rounded),
                  ],
                ),
              ),
            ),

            // Menu Section Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
              child: Text(
                'MAIN MENU',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: textSecondary.withOpacity(0.6),
                  letterSpacing: 1.2,
                  fontFamily: 'Inter',
                ),
              ),
            ),

            // Main Menu Items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: menuItems.map((item) {
                  return _buildDrawerItem(
                    item,
                    isSelected: _selectedMenuItem == item.title,
                    onTap: () {
                      _handleMenuItemTap(item, context);
                    },
                  );
                }).toList(),
              ),
            ),

            // Settings Section Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Text(
                'SETTINGS',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: textSecondary.withOpacity(0.6),
                  letterSpacing: 1.2,
                  fontFamily: 'Inter',
                ),
              ),
            ),

            // Settings Items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: settingsItems.map((item) {
                  return _buildDrawerItem(
                    item,
                    isSelected: _selectedMenuItem == item.title,
                    onTap: () {
                      _handleMenuItemTap(item, context);
                    },
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 20),

            // App Version and Info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'CRM Pro v2.1.0',
                    style: TextStyle(
                      fontSize: 11,
                      color: textSecondary.withOpacity(0.5),
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '© 2024 SalesForce Inc.',
                    style: TextStyle(
                      fontSize: 10,
                      color: textSecondary.withOpacity(0.4),
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    DrawerMenuItem item, {
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isSelected ? primaryBlue.withOpacity(0.08) : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: isSelected ? primaryBlue : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(
            item.icon,
            color: isSelected ? Colors.white : textSecondary,
            size: 18,
          ),
        ),
        title: Text(
          item.title,
          style: TextStyle(
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? primaryBlue : textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        trailing: item.badgeCount != null && item.badgeCount! > 0
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: primaryBlue,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  item.badgeCount.toString(),
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Inter',
                  ),
                ),
              )
            : null,
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
        dense: true,
        visualDensity: const VisualDensity(vertical: -3),
      ),
    );
  }

  Widget _buildQuickStat(String title, String value, IconData icon) {
    return Column(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [primaryBlue.withOpacity(0.8), primaryDarkBlue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: primaryBlue.withOpacity(0.2),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Icon(icon, color: Colors.white, size: 18),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        Text(
          title,
          style: TextStyle(
            fontSize: 11,
            color: textSecondary,
            fontFamily: 'Inter',
          ),
        ),
      ],
    );
  }

  Widget _buildNotificationPopup() {
    return Positioned.fill(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _showNotificationPopup = false;
          });
        },
        child: Container(
          color: Colors.black.withOpacity(0.3),
          child: Center(
            child: GestureDetector(
              onTap: () {}, // Prevent closing when tapping inside popup
              child: Container(
                width: MediaQuery.of(context).size.width * 0.9,
                height: MediaQuery.of(context).size.height * 0.8,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.15),
                      blurRadius: 40,
                      offset: const Offset(0, 20),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Popup Header
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: primaryBlue,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(24),
                          topRight: Radius.circular(24),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.notifications_active_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Notifications',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                                Text(
                                  '${notifications.where((n) => !n.isRead).length} unread',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white.withOpacity(0.9),
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                _showNotificationPopup = false;
                              });
                            },
                            icon: const Icon(
                              Icons.close_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Notification List
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(0),
                        itemCount: notifications.length,
                        itemBuilder: (context, index) {
                          final notification = notifications[index];
                          return Container(
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: Colors.grey.withOpacity(0.1),
                                  width: 1,
                                ),
                              ),
                            ),
                            child: ListTile(
                              leading: Stack(
                                children: [
                                  Container(
                                    width: 44,
                                    height: 44,
                                    decoration: BoxDecoration(
                                      color: primaryBlue.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(
                                      Icons.notifications_none_rounded,
                                      color: primaryBlue,
                                      size: 22,
                                    ),
                                  ),
                                  if (!notification.isRead)
                                    Positioned(
                                      right: 0,
                                      top: 0,
                                      child: Container(
                                        width: 10,
                                        height: 10,
                                        decoration: const BoxDecoration(
                                          color: Colors.red,
                                          shape: BoxShape.circle,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              title: Text(
                                notification.title,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: textPrimary,
                                  fontFamily: 'Inter',
                                ),
                              ),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 2),
                                  Text(
                                    notification.subtitle,
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: textSecondary,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    notification.time,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: textSecondary.withOpacity(0.6),
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ],
                              ),
                              trailing: Icon(
                                Icons.chevron_right_rounded,
                                color: textSecondary.withOpacity(0.5),
                              ),
                              onTap: () {
                                // Handle notification tap
                                _showSnackBar('Opening: ${notification.title}');
                              },
                            ),
                          );
                        },
                      ),
                    ),

                    // Footer Actions
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        border: Border(
                          top: BorderSide(
                            color: Colors.grey.withOpacity(0.1),
                            width: 1,
                          ),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          TextButton(
                            onPressed: () {
                              // Mark all as read
                              setState(() {
                                for (var notification in notifications) {
                                  notification.isRead = true;
                                }
                              });
                              _showSnackBar('All notifications marked as read');
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: primaryBlue,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Mark All Read',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () {
                              // View all notifications
                              _showSnackBar('Opening all notifications');
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryBlue,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 24,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'View All',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _handleMenuItemTap(DrawerMenuItem item, BuildContext context) {
    setState(() {
      _selectedMenuItem = item.title;
    });

    // Close drawer
    Navigator.pop(context);

    // Handle different menu item actions
    switch (item.route) {
      case '/dashboard':
        // Already on dashboard
        break;
      case '/leads':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const LeadsScreen()),
        );
        break;
      case '/contacts':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ContactsScreen()),
        );
        break;
      case '/deals':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const DealsScreen()),
        );
        break;
      case '/tasks':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const TasksScreen()),
        );
        break;
      case '/calendar':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CalendarScreen()),
        );
        break;
      case '/reports':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PerformanceReportsScreen()),
        );
        break;
      case '/pipeline':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const PipelineScreen()),
        );
        break;
      case '/settings':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SettingsScreen()),
        );
        break;
      case '/help':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const HelpSupportScreen()),
        );
        break;
      case '/logout':
        _showLogoutDialog();
        break;
    }
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: primaryBlue,
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.logout_rounded, color: Colors.red, size: 24),
            ),
            const SizedBox(width: 12),
            const Text(
              'Logout',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        content: const Text(
          'Are you sure you want to logout from CRM Pro?',
          style: TextStyle(fontSize: 14, color: Colors.black54),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: textSecondary,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showSnackBar('Logged out successfully');
              // Add your logout logic here
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return Row(
      children: [
        // Hamburger menu - now opens drawer
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: IconButton(
            onPressed: () {
              _scaffoldKey.currentState?.openDrawer();
            },
            icon: const Icon(Icons.menu_rounded, size: 20),
            color: textSecondary,
          ),
        ),

        const Spacer(),

        // Title
        Text(
          'Dashboard',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),

        const Spacer(),

        // Notification bell
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Stack(
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    _showNotificationPopup = true;
                  });
                },
                icon: const Icon(Icons.notifications_none_rounded, size: 20),
                color: textSecondary,
              ),
              Positioned(
                right: 10,
                top: 10,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Rest of your existing methods...
  Widget _buildTodayFollowUps() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            'Today Follow-ups',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: textPrimary,
              fontFamily: 'Inter',
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 150,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: todayTasks.length,
            itemBuilder: (context, index) {
              final task = todayTasks[index];
              return Container(
                width: 150,
                margin: EdgeInsets.only(left: index == 0 ? 8 : 0, right: 12),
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
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: primaryBlue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              task.icon,
                              size: 20,
                              color: primaryBlue,
                            ),
                          ),
                          const Spacer(),
                          Text(
                            task.time,
                            style: TextStyle(
                              fontSize: 12,
                              color: textSecondary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        task.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: textPrimary,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(task.status).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          task.status,
                          style: TextStyle(
                            fontSize: 12,
                            color: _getStatusColor(task.status),
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Pending':
        return Colors.orange;
      case 'Confirmed':
        return Colors.green;
      case 'Completed':
        return primaryBlue;
      default:
        return textSecondary;
    }
  }

  Widget _buildLeadStatusSummary() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            'Lead Status Summary',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: textPrimary,
              fontFamily: 'Inter',
            ),
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.8,
          ),
          itemCount: leadMetrics.length,
          itemBuilder: (context, index) {
            final metric = leadMetrics[index];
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
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: _getMetricBgColor(index),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        metric.icon,
                        color: _getMetricColor(index),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            metric.count.toString(),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: textPrimary,
                              fontFamily: 'Inter',
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            metric.title,
                            style: TextStyle(
                              fontSize: 13,
                              color: textSecondary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Color _getMetricColor(int index) {
    switch (index) {
      case 0:
        return primaryBlue;
      case 1:
        return const Color(0xFF10B981);
      case 2:
        return const Color(0xFF8B5CF6);
      case 3:
        return const Color(0xFFEF4444);
      default:
        return primaryBlue;
    }
  }

  Color _getMetricBgColor(int index) {
    switch (index) {
      case 0:
        return primaryBlue.withOpacity(0.1);
      case 1:
        return const Color(0xFF10B981).withOpacity(0.1);
      case 2:
        return const Color(0xFF8B5CF6).withOpacity(0.1);
      case 3:
        return const Color(0xFFEF4444).withOpacity(0.1);
      default:
        return primaryBlue.withOpacity(0.1);
    }
  }

  Widget _buildPipelineFunnel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            'Pipeline Funnel Overview',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: textPrimary,
              fontFamily: 'Inter',
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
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
          child: Column(
            children: [
              SizedBox(
                height: 150,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: pipelineStages.map((stage) {
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 40,
                          height: stage.percentage * 120,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [primaryBlue, primaryDarkBlue],
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: 60,
                          child: Text(
                            stage.name,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: textSecondary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      primaryBlue.withOpacity(0.1),
                      primaryDarkBlue.withOpacity(0.1),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: primaryBlue,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Total Pipeline Value: \$284,500',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMonthlySalesChart() {
    final maxValue = monthlySales.map((e) => e.value).reduce(max);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Text(
            'Monthly Sales',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: textPrimary,
              fontFamily: 'Inter',
            ),
          ),
        ),
        const SizedBox(height: 12),
        Container(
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
          child: Column(
            children: [
              SizedBox(
                height: 150,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: monthlySales.map((sale) {
                    final heightPercentage = sale.value / maxValue;
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          width: 24,
                          height: heightPercentage * 100,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [primaryBlue, accentColor],
                            ),
                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          sale.month,
                          style: TextStyle(
                            fontSize: 12,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '\$${NumberFormat.compact().format(sale.value)}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 16),
              const Divider(height: 1),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Total Revenue',
                    style: TextStyle(
                      fontSize: 14,
                      color: textSecondary,
                      fontFamily: 'Inter',
                    ),
                  ),
                  Text(
                    '\$336,000',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildUpcomingTasks() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Upcoming Tasks',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                ),
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 14,
                    color: primaryBlue,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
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
          child: Column(
            children: upcomingTasks.map((task) {
              return Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: primaryBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          Icons.calendar_today,
                          size: 20,
                          color: primaryBlue,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              task.company,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: textPrimary,
                                fontFamily: 'Inter',
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              task.type,
                              style: TextStyle(
                                fontSize: 13,
                                color: textSecondary,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        task.date,
                        style: TextStyle(
                          fontSize: 13,
                          color: primaryBlue,
                          fontWeight: FontWeight.w500,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),
                  if (upcomingTasks.last != task)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(height: 1),
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildNotifications() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Notifications',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
              TextButton(
                onPressed: () {
                  setState(() {
                    _showNotificationPopup = true;
                  });
                },
                style: TextButton.styleFrom(
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                ),
                child: Text(
                  'View All',
                  style: TextStyle(
                    fontSize: 14,
                    color: primaryBlue,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Inter',
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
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
          child: Column(
            children: notifications.take(3).map((notification) {
              return Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: primaryBlue.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.notifications_none_rounded,
                              size: 20,
                              color: primaryBlue,
                            ),
                          ),
                          if (!notification.isRead)
                            Positioned(
                              right: 0,
                              top: 0,
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notification.title,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: textPrimary,
                                fontFamily: 'Inter',
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              notification.subtitle,
                              style: TextStyle(
                                fontSize: 13,
                                color: textSecondary,
                                fontFamily: 'Inter',
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              notification.time,
                              style: TextStyle(
                                fontSize: 12,
                                color: textSecondary.withOpacity(0.7),
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (notifications.take(3).last != notification)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 12),
                      child: Divider(height: 1),
                    ),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// New Drawer Menu Item Model
class DrawerMenuItem {
  final String title;
  final IconData icon;
  final String route;
  final int? badgeCount;
  final bool isLogout;

  DrawerMenuItem({
    required this.title,
    required this.icon,
    required this.route,
    this.badgeCount,
    this.isLogout = false,
  });
}

// Existing Data Models
class FollowUpTask {
  final IconData icon;
  final String title;
  final String time;
  final String status;

  FollowUpTask({
    required this.icon,
    required this.title,
    required this.time,
    required this.status,
  });
}

class LeadMetric {
  final String title;
  final int count;
  final IconData icon;

  LeadMetric({required this.title, required this.count, required this.icon});
}

class PipelineStage {
  final String name;
  final double percentage;

  PipelineStage(this.name, this.percentage);
}

class MonthlySales {
  final String month;
  final int value;

  MonthlySales(this.month, this.value);
}

class UpcomingTask {
  final String company;
  final String date;
  final String type;

  UpcomingTask({required this.company, required this.date, required this.type});
}

class NotificationItem {
  String title;
  String subtitle;
  String time;
  bool isRead;

  NotificationItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.isRead,
  });
}