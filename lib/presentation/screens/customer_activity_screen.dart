import 'package:crm_app/presentation/screens/customers_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomerActivityScreen extends StatefulWidget {
  final Customer customer;

  const CustomerActivityScreen({super.key, required this.customer});

  @override
  State<CustomerActivityScreen> createState() => _CustomerActivityScreenState();
}

class _CustomerActivityScreenState extends State<CustomerActivityScreen> {
  // Color scheme
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  // Filter state
  ActivityType? _selectedActivityType;
  bool _showDateFilter = false;
  DateTime? _selectedStartDate;
  DateTime? _selectedEndDate;

  // Sample activity data
  final List<CustomerActivity> activities = [
    CustomerActivity(
      type: ActivityType.order,
      title: 'New Order Placed',
      description: 'Order #ORD-2023-4567 for \$12,500',
      date: DateTime.now().subtract(const Duration(days: 2)),
      user: 'Sarah Johnson',
    ),
    CustomerActivity(
      type: ActivityType.call,
      title: 'Sales Call',
      description: 'Discussed new product features and pricing',
      date: DateTime.now().subtract(const Duration(days: 5)),
      user: 'Mike Chen',
      duration: '45 minutes',
    ),
    CustomerActivity(
      type: ActivityType.email,
      title: 'Follow-up Email',
      description: 'Sent proposal for enterprise package',
      date: DateTime.now().subtract(const Duration(days: 7)),
      user: 'Sarah Johnson',
    ),
    CustomerActivity(
      type: ActivityType.meeting,
      title: 'Product Demo',
      description: 'Live demo of premium features',
      date: DateTime.now().subtract(const Duration(days: 14)),
      user: 'Robert Kim',
      duration: '1.5 hours',
    ),
    CustomerActivity(
      type: ActivityType.support,
      title: 'Support Ticket',
      description: 'Resolved technical issue with integration',
      date: DateTime.now().subtract(const Duration(days: 21)),
      user: 'Lisa Wang',
    ),
    CustomerActivity(
      type: ActivityType.order,
      title: 'Order Completed',
      description: 'Order #ORD-2023-4321 delivered successfully',
      date: DateTime.now().subtract(const Duration(days: 30)),
      user: 'System',
    ),
    CustomerActivity(
      type: ActivityType.email,
      title: 'Monthly Newsletter',
      description: 'Sent monthly update with new features',
      date: DateTime.now().subtract(const Duration(days: 35)),
      user: 'Marketing Team',
    ),
    CustomerActivity(
      type: ActivityType.call,
      title: 'Follow-up Call',
      description: 'Check-in on previous order satisfaction',
      date: DateTime.now().subtract(const Duration(days: 40)),
      user: 'Mike Chen',
      duration: '30 minutes',
    ),
    CustomerActivity(
      type: ActivityType.order,
      title: 'Subscription Renewal',
      description: 'Annual subscription renewed for \$8,000',
      date: DateTime.now().subtract(const Duration(days: 45)),
      user: 'System',
    ),
    CustomerActivity(
      type: ActivityType.meeting,
      title: 'Quarterly Review',
      description: 'Performance review and future planning',
      date: DateTime.now().subtract(const Duration(days: 60)),
      user: 'Sarah Johnson',
      duration: '2 hours',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Filter activities based on selected filters
    final filteredActivities = activities.where((activity) {
      // Filter by activity type
      if (_selectedActivityType != null && activity.type != _selectedActivityType) {
        return false;
      }

      // Filter by date range
      if (_selectedStartDate != null || _selectedEndDate != null) {
        if (_selectedStartDate != null && activity.date.isBefore(_selectedStartDate!)) {
          return false;
        }
        if (_selectedEndDate != null && activity.date.isAfter(_selectedEndDate!)) {
          return false;
        }
      }

      return true;
    }).toList();

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
          color: textPrimary,
        ),
        title: Text(
          'Customer Activity',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        backgroundColor: cardColor,
        elevation: 0,
        actions: [
          // Filter Icon
          IconButton(
            onPressed: () {
              setState(() {
                _showDateFilter = !_showDateFilter;
                if (!_showDateFilter) {
                  _selectedStartDate = null;
                  _selectedEndDate = null;
                }
              });
            },
            icon: Icon(
              _showDateFilter ? Icons.filter_alt : Icons.filter_list,
              color: _showDateFilter ? primaryBlue : textPrimary,
            ),
          ),
          // Download Icon
          IconButton(
            onPressed: _exportActivity,
            icon: const Icon(Icons.download_outlined),
            color: textPrimary,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Customer Summary Card
            Container(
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
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            primaryBlue.withOpacity(0.1),
                            accentColor.withOpacity(0.1),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Icon(
                          Icons.business,
                          size: 32,
                          color: Color(0xFF0B47B0),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.customer.name,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: textPrimary,
                              fontFamily: 'Inter',
                            ),
                          ),
                          Text(
                            widget.customer.contactPerson,
                            style: TextStyle(
                              fontSize: 14,
                              color: textSecondary,
                              fontFamily: 'Inter',
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              _buildStatItem(
                                Icons.access_time,
                                'Last Activity',
                                _formatRelativeTime(widget.customer.lastActivity),
                              ),
                              const SizedBox(width: 16),
                              _buildStatItem(
                                Icons.attach_money,
                                'Total Spent',
                                '\$${NumberFormat.compact().format(widget.customer.totalSpent)}',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Activity Type Filters
            Row(
              children: [
                // All Activity Filter
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedActivityType = null;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: _selectedActivityType == null ? primaryBlue : backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedActivityType == null ? primaryBlue : Colors.transparent,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.list,
                            size: 16,
                            color: _selectedActivityType == null ? Colors.white : textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'All Activity',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _selectedActivityType == null ? Colors.white : textSecondary,
                                fontFamily: 'Inter',
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Orders Filter
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedActivityType = ActivityType.order;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: _selectedActivityType == ActivityType.order ? primaryBlue : backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedActivityType == ActivityType.order ? primaryBlue : Colors.transparent,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.shopping_cart,
                            size: 16,
                            color: _selectedActivityType == ActivityType.order ? Colors.white : textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'Orders',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _selectedActivityType == ActivityType.order ? Colors.white : textSecondary,
                                fontFamily: 'Inter',
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Calls Filter
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedActivityType = ActivityType.call;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: _selectedActivityType == ActivityType.call ? primaryBlue : backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedActivityType == ActivityType.call ? primaryBlue : Colors.transparent,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.phone,
                            size: 16,
                            color: _selectedActivityType == ActivityType.call ? Colors.white : textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'Calls',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _selectedActivityType == ActivityType.call ? Colors.white : textSecondary,
                                fontFamily: 'Inter',
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // More Activity Type Filters
            Row(
              children: [
                // Email Filter
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedActivityType = ActivityType.email;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: _selectedActivityType == ActivityType.email ? primaryBlue : backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedActivityType == ActivityType.email ? primaryBlue : Colors.transparent,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.email,
                            size: 16,
                            color: _selectedActivityType == ActivityType.email ? Colors.white : textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'Emails',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _selectedActivityType == ActivityType.email ? Colors.white : textSecondary,
                                fontFamily: 'Inter',
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Meetings Filter
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedActivityType = ActivityType.meeting;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: _selectedActivityType == ActivityType.meeting ? primaryBlue : backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedActivityType == ActivityType.meeting ? primaryBlue : Colors.transparent,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.video_call,
                            size: 16,
                            color: _selectedActivityType == ActivityType.meeting ? Colors.white : textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'Meetings',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _selectedActivityType == ActivityType.meeting ? Colors.white : textSecondary,
                                fontFamily: 'Inter',
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Support Filter
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedActivityType = ActivityType.support;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: _selectedActivityType == ActivityType.support ? primaryBlue : backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: _selectedActivityType == ActivityType.support ? primaryBlue : Colors.transparent,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.support_agent,
                            size: 16,
                            color: _selectedActivityType == ActivityType.support ? Colors.white : textSecondary,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              'Support',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _selectedActivityType == ActivityType.support ? Colors.white : textSecondary,
                                fontFamily: 'Inter',
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Date Range Filter (if enabled)
            if (_showDateFilter) ...[
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Date Range Filter',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        if (_selectedStartDate != null || _selectedEndDate != null)
                          GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedStartDate = null;
                                _selectedEndDate = null;
                              });
                            },
                            child: Text(
                              'Clear',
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
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _selectStartDate(),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: backgroundColor,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: textSecondary.withOpacity(0.2),
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'From',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: textSecondary,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _selectedStartDate != null
                                        ? DateFormat('MMM d, yyyy').format(_selectedStartDate!)
                                        : 'Select start date',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: _selectedStartDate != null ? textPrimary : textSecondary.withOpacity(0.6),
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _selectEndDate(),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: backgroundColor,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: textSecondary.withOpacity(0.2),
                                  width: 1,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'To',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: textSecondary,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    _selectedEndDate != null
                                        ? DateFormat('MMM d, yyyy').format(_selectedEndDate!)
                                        : 'Select end date',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: _selectedEndDate != null ? textPrimary : textSecondary.withOpacity(0.6),
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ],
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

            // Clear All Filters Button (if any filter is active)
            if (_selectedActivityType != null || _selectedStartDate != null || _selectedEndDate != null) ...[
              const SizedBox(height: 12),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedActivityType = null;
                    _selectedStartDate = null;
                    _selectedEndDate = null;
                    _showDateFilter = false;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: primaryBlue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: primaryBlue.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.filter_alt_off,
                        size: 16,
                        color: primaryBlue,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Clear All Filters',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: primaryBlue,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],

            const SizedBox(height: 20),

            // Activity Timeline Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Recent Activity Timeline',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
                if (filteredActivities.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: primaryBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${filteredActivities.length} activities',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: primaryBlue,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),
              ],
            ),

            const SizedBox(height: 12),

            // Activity List or Empty State
            if (filteredActivities.isEmpty)
              Container(
                padding: const EdgeInsets.all(40),
                child: Column(
                  children: [
                    Icon(
                      Icons.filter_list_off,
                      size: 60,
                      color: textSecondary.withOpacity(0.3),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No activities found',
                      style: TextStyle(
                        fontSize: 16,
                        color: textSecondary,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Try adjusting your filters',
                      style: TextStyle(
                        fontSize: 14,
                        color: textSecondary.withOpacity(0.6),
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _selectedActivityType = null;
                          _selectedStartDate = null;
                          _selectedEndDate = null;
                          _showDateFilter = false;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        'Clear Filters',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                  ],
                ),
              )
            else
              Column(
                children: filteredActivities.map((activity) {
                  return _buildActivityItem(activity, context);
                }).toList(),
              ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 14, color: textSecondary),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
          ],
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
      ],
    );
  }

  Widget _buildActivityItem(CustomerActivity activity, BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Activity Icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _getActivityColor(activity.type).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Icon(
                  _getActivityIcon(activity.type),
                  size: 20,
                  color: _getActivityColor(activity.type),
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Activity Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          activity.title,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                            fontFamily: 'Inter',
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatRelativeTime(activity.date),
                        style: TextStyle(
                          fontSize: 12,
                          color: textSecondary,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 4),

                  Text(
                    activity.description,
                    style: TextStyle(
                      fontSize: 13,
                      color: textSecondary,
                      fontFamily: 'Inter',
                    ),
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      Flexible(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: backgroundColor,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.person_outline,
                                size: 12,
                                color: textSecondary,
                              ),
                              const SizedBox(width: 4),
                              Flexible(
                                child: Text(
                                  activity.user,
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: textSecondary,
                                    fontFamily: 'Inter',
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      if (activity.duration != null) ...[
                        const SizedBox(width: 8),
                        Flexible(
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: backgroundColor,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.timer_outlined,
                                  size: 12,
                                  color: textSecondary,
                                ),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    activity.duration!,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: textSecondary,
                                      fontFamily: 'Inter',
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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

  Color _getActivityColor(ActivityType type) {
    switch (type) {
      case ActivityType.order:
        return primaryBlue;
      case ActivityType.call:
        return const Color(0xFF10B981);
      case ActivityType.email:
        return const Color(0xFF8B5CF6);
      case ActivityType.meeting:
        return const Color(0xFFF59E0B);
      case ActivityType.support:
        return const Color(0xFFEF4444);
    }
  }

  IconData _getActivityIcon(ActivityType type) {
    switch (type) {
      case ActivityType.order:
        return Icons.shopping_cart;
      case ActivityType.call:
        return Icons.phone;
      case ActivityType.email:
        return Icons.email;
      case ActivityType.meeting:
        return Icons.video_call;
      case ActivityType.support:
        return Icons.support_agent;
    }
  }

  String _formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 30) {
      return '${(difference.inDays / 30).floor()}mo ago';
    } else if (difference.inDays > 0) {
      return '${difference.inDays}d ago';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}h ago';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  Future<void> _selectStartDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedStartDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryBlue,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedStartDate = picked;
      });
    }
  }

  Future<void> _selectEndDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedEndDate ?? DateTime.now(),
      firstDate: _selectedStartDate ?? DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryBlue,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        _selectedEndDate = picked;
      });
    }
  }

  void _exportActivity() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Export Activity',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        content: Text(
          'Export ${widget.customer.name}\'s activity data as CSV?',
          style: TextStyle(color: textSecondary, fontFamily: 'Inter'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: TextStyle(color: textSecondary, fontFamily: 'Inter'),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showExportSuccess();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Export',
              style: TextStyle(color: Colors.white, fontFamily: 'Inter'),
            ),
          ),
        ],
      ),
    );
  }

  void _showExportSuccess() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.download_done,
                size: 32,
                color: Color(0xFF10B981),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Export Successful!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Activity data has been exported successfully.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'OK',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                fontFamily: 'Inter',
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Activity Models
class CustomerActivity {
  final ActivityType type;
  final String title;
  final String description;
  final DateTime date;
  final String user;
  final String? duration;

  CustomerActivity({
    required this.type,
    required this.title,
    required this.description,
    required this.date,
    required this.user,
    this.duration,
  });
}

enum ActivityType { order, call, email, meeting, support }