import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  // Notification settings
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  bool _smsNotifications = false;
  bool _newLeadsNotification = true;
  bool _dealUpdatesNotification = true;
  bool _taskRemindersNotification = true;
  bool _meetingRemindersNotification = true;
  bool _weeklyReportsNotification = true;
  bool _dailyDigestNotification = false;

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
          'Notification Settings',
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
        actions: [
          TextButton(
            onPressed: _saveSettings,
            child: Text(
              'Save',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: primaryBlue,
                fontFamily: 'Inter',
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Notification Channels
            _buildSectionCard(
              title: 'Notification Channels',
              icon: Icons.notifications_active_outlined,
              children: [
                _buildNotificationChannel(
                  title: 'Email Notifications',
                  subtitle: 'Receive notifications via email',
                  value: _emailNotifications,
                  onChanged: (value) {
                    setState(() {
                      _emailNotifications = value!;
                    });
                  },
                ),
                _buildNotificationChannel(
                  title: 'Push Notifications',
                  subtitle: 'Receive push notifications on your device',
                  value: _pushNotifications,
                  onChanged: (value) {
                    setState(() {
                      _pushNotifications = value!;
                    });
                  },
                ),
                _buildNotificationChannel(
                  title: 'SMS Notifications',
                  subtitle: 'Receive SMS notifications (carrier charges may apply)',
                  value: _smsNotifications,
                  onChanged: (value) {
                    setState(() {
                      _smsNotifications = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Deal & Lead Notifications
            _buildSectionCard(
              title: 'Deal & Lead Notifications',
              icon: Icons.handshake_outlined,
              children: [
                _buildNotificationType(
                  title: 'New Leads',
                  subtitle: 'Get notified when new leads are assigned',
                  value: _newLeadsNotification,
                  onChanged: (value) {
                    setState(() {
                      _newLeadsNotification = value!;
                    });
                  },
                ),
                _buildNotificationType(
                  title: 'Deal Updates',
                  subtitle: 'Updates on deal progress and stage changes',
                  value: _dealUpdatesNotification,
                  onChanged: (value) {
                    setState(() {
                      _dealUpdatesNotification = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Activity Notifications
            _buildSectionCard(
              title: 'Activity Notifications',
              icon: Icons.calendar_today_outlined,
              children: [
                _buildNotificationType(
                  title: 'Task Reminders',
                  subtitle: 'Reminders for upcoming tasks',
                  value: _taskRemindersNotification,
                  onChanged: (value) {
                    setState(() {
                      _taskRemindersNotification = value!;
                    });
                  },
                ),
                _buildNotificationType(
                  title: 'Meeting Reminders',
                  subtitle: 'Reminders for scheduled meetings',
                  value: _meetingRemindersNotification,
                  onChanged: (value) {
                    setState(() {
                      _meetingRemindersNotification = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Report Notifications
            _buildSectionCard(
              title: 'Report Notifications',
              icon: Icons.bar_chart_outlined,
              children: [
                _buildNotificationType(
                  title: 'Weekly Reports',
                  subtitle: 'Receive weekly performance reports',
                  value: _weeklyReportsNotification,
                  onChanged: (value) {
                    setState(() {
                      _weeklyReportsNotification = value!;
                    });
                  },
                ),
                _buildNotificationType(
                  title: 'Daily Digest',
                  subtitle: 'Daily summary of activities and updates',
                  value: _dailyDigestNotification,
                  onChanged: (value) {
                    setState(() {
                      _dailyDigestNotification = value!;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Notification Preferences
            _buildNotificationPreferencesCard(),
            const SizedBox(height: 32),

            // Action Buttons
            _buildActionButtons(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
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
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: primaryBlue),
                ),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationChannel({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: textPrimary,
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: textSecondary,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: primaryBlue,
            ),
          ],
        ),
        const Divider(height: 24),
      ],
    );
  }

  Widget _buildNotificationType({
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool?) onChanged,
  }) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: textPrimary,
                      fontFamily: 'Inter',
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      color: textSecondary,
                      fontFamily: 'Inter',
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: value,
              onChanged: onChanged,
              activeColor: primaryBlue,
            ),
          ],
        ),
        const Divider(height: 24),
      ],
    );
  }

  Widget _buildNotificationPreferencesCard() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFEF3C7).withOpacity(0.3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF59E0B).withOpacity(0.2)),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, color: const Color(0xFFF59E0B), size: 20),
              const SizedBox(width: 8),
              Text(
                'Notification Preferences',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '• Notifications will be sent according to your selected channels\n'
            '• You can change these settings anytime\n'
            '• Important alerts will always be sent regardless of settings\n'
            '• Push notifications require app permissions\n'
            '• Email notifications may take a few minutes to arrive',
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
  }

  Widget _buildActionButtons() {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: () => Navigator.pop(context),
            style: OutlinedButton.styleFrom(
              foregroundColor: textSecondary,
              backgroundColor: Colors.transparent,
              side: BorderSide(color: textSecondary.withOpacity(0.3)),
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Cancel',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton(
            onPressed: _saveSettings,
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            child: Text(
              'Save Settings',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _saveSettings() {
    // Save notification settings logic
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Notification settings saved'),
        backgroundColor: primaryBlue,
      ),
    );
    Navigator.pop(context);
  }
}