import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PerformanceReportsScreen extends StatefulWidget {
  const PerformanceReportsScreen({super.key});

  @override
  State<PerformanceReportsScreen> createState() =>
      _PerformanceReportsScreenState();
}

class _PerformanceReportsScreenState extends State<PerformanceReportsScreen> {
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  String _selectedPeriod = 'This Month';
  final List<String> _periodOptions = [
    'Today',
    'This Week',
    'This Month',
    'This Quarter',
    'This Year',
  ];

  // Sample performance data
  final Map<String, dynamic> performanceData = {
    'totalLeads': 42,
    'convertedLeals': 18,
    'totalDeals': 25,
    'wonDeals': 15,
    'totalValue': 285000,
    'averageDealSize': 19000,
    'conversionRate': 43,
    'responseTime': '2.5',
  };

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
          'Performance Reports',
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
          IconButton(
            onPressed: _exportReport,
            icon: Icon(Icons.download, color: primaryBlue),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Period Selector
            _buildPeriodSelector(),
            const SizedBox(height: 20),

            // Performance Overview
            _buildPerformanceOverview(),
            const SizedBox(height: 20),

            // Performance Metrics
            _buildPerformanceMetrics(),
            const SizedBox(height: 20),

            // Performance Chart
            _buildPerformanceChart(),
            const SizedBox(height: 20),

            // Detailed Reports
            _buildDetailedReports(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.calendar_today_outlined, color: primaryBlue, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Performance Period',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedPeriod,
                  onChanged: (value) {
                    setState(() {
                      _selectedPeriod = value!;
                    });
                  },
                  items: _periodOptions.map((String period) {
                    return DropdownMenuItem<String>(
                      value: period,
                      child: Text(
                        period,
                        style: TextStyle(
                          fontSize: 14,
                          color: textPrimary,
                          fontFamily: 'Inter',
                        ),
                      ),
                    );
                  }).toList(),
                  icon: Icon(Icons.arrow_drop_down, color: textSecondary),
                  style: TextStyle(
                    fontSize: 14,
                    color: textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceOverview() {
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
              'Performance Overview',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2, // Increased significantly to 2.2
              children: [
                _buildMetricCard(
                  title: 'Total Leads',
                  value: performanceData['totalLeads'].toString(),
                  icon: Icons.people_outline,
                  color: primaryBlue,
                  trend: '+12%',
                ),
                _buildMetricCard(
                  title: 'Converted',
                  value: performanceData['convertedLeals'].toString(),
                  icon: Icons.check_circle_outline,
                  color: const Color(0xFF10B981),
                  trend: '+8%',
                ),
                _buildMetricCard(
                  title: 'Total Deals',
                  value: performanceData['totalDeals'].toString(),
                  icon: Icons.handshake_outlined,
                  color: const Color(0xFF8B5CF6),
                  trend: '+15%',
                ),
                _buildMetricCard(
                  title: 'Won Deals',
                  value: performanceData['wonDeals'].toString(),
                  icon: Icons.emoji_events_outlined,
                  color: const Color(0xFFF59E0B),
                  trend: '+10%',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required String trend,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, size: 18, color: color),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    trend,
                    style: TextStyle(
                      fontSize: 11, // Reduced from 12 to 11
                      color: const Color(0xFF10B981),
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10), // Reduced from 12 to 10
            Text(
              value,
              style: TextStyle(
                fontSize: 18, // Reduced from 20 to 18
                fontWeight: FontWeight.w700,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              style: TextStyle(
                fontSize: 11, // Reduced from 12 to 11
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPerformanceMetrics() {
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
              'Key Performance Metrics',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 16),
            ..._buildMetricRows(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildMetricRows() {
    final metrics = [
      {
        'label': 'Total Deal Value',
        'value':
            '\$${NumberFormat.compact().format(performanceData['totalValue'])}',
        'icon': Icons.attach_money_outlined,
      },
      {
        'label': 'Average Deal Size',
        'value':
            '\$${NumberFormat.compact().format(performanceData['averageDealSize'])}',
        'icon': Icons.trending_up_outlined,
      },
      {
        'label': 'Conversion Rate',
        'value': '${performanceData['conversionRate']}%',
        'icon': Icons.percent_outlined,
      },
      {
        'label': 'Avg. Response Time',
        'value': '${performanceData['responseTime']} hours',
        'icon': Icons.access_time_outlined,
      },
    ];

    return metrics.map((metric) {
      return Column(
        children: [
          Row(
            children: [
              Icon(metric['icon'] as IconData, size: 20, color: primaryBlue),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  metric['label'] as String,
                  style: TextStyle(
                    fontSize: 15,
                    color: textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
              ),
              Text(
                metric['value'] as String,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
          const Divider(height: 24),
        ],
      );
    }).toList();
  }

  Widget _buildPerformanceChart() {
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
              'Performance Trend',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.bar_chart_outlined,
                      size: 48,
                      color: textSecondary.withOpacity(0.3),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Performance Chart',
                      style: TextStyle(
                        fontSize: 16,
                        color: textSecondary,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Chart visualization would appear here',
                      style: TextStyle(
                        fontSize: 14,
                        color: textSecondary.withOpacity(0.6),
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailedReports() {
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
              'Detailed Reports',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 16),
            ..._buildReportItems(),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildReportItems() {
    final reports = [
      {
        'title': 'Lead Conversion Report',
        'subtitle': 'Detailed analysis of lead conversion rates',
      },
      {
        'title': 'Deal Pipeline Report',
        'subtitle': 'Complete pipeline analysis and forecast',
      },
      {
        'title': 'Activity Summary',
        'subtitle': 'Daily activities and engagement metrics',
      },
      {
        'title': 'Revenue Analysis',
        'subtitle': 'Revenue breakdown by source and product',
      },
    ];

    return reports.map((report) {
      return Column(
        children: [
          ListTile(
            onTap: () {},
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: primaryBlue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.description_outlined,
                size: 20,
                color: primaryBlue,
              ),
            ),
            title: Text(
              report['title'] as String,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            subtitle: Text(
              report['subtitle'] as String,
              style: TextStyle(
                fontSize: 13,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
            trailing: IconButton(
              onPressed: () {},
              icon: Icon(Icons.download_outlined, color: primaryBlue),
            ),
          ),
          const Divider(height: 1),
        ],
      );
    }).toList();
  }

  void _exportReport() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Exporting performance report...'),
        backgroundColor: primaryBlue,
      ),
    );
  }
}
