import 'package:crm_app/presentation/screens/add_lead_screen.dart';
import 'package:crm_app/presentation/screens/edit_lead_screen.dart';
import 'package:crm_app/presentation/screens/reassign_lead_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LeadsScreen extends StatefulWidget {
  const LeadsScreen({super.key});

  @override
  State<LeadsScreen> createState() => _LeadsScreenState();
}

class _LeadsScreenState extends State<LeadsScreen> {
  // Color scheme
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  // Sample leads data
  final List<Lead> leads = [
    Lead(
      id: '1',
      name: 'John Smith',
      company: 'TechCorp Inc.',
      email: 'john@techcorp.com',
      phone: '+1 (555) 123-4567',
      status: LeadStatus.hot,
      assignedTo: 'Sarah Johnson',
      nextFollowUp: DateTime.now().add(const Duration(days: 1)),
      stage: 'Contacted',
      value: 25000,
      source: 'Website',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Lead(
      id: '2',
      name: 'Maria Garcia',
      company: 'Global Solutions',
      email: 'maria@globalsolutions.com',
      phone: '+1 (555) 987-6543',
      status: LeadStatus.warm,
      assignedTo: 'Mike Chen',
      nextFollowUp: DateTime.now().add(const Duration(days: 3)),
      stage: 'Proposal',
      value: 15000,
      source: 'Referral',
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    Lead(
      id: '3',
      name: 'David Wilson',
      company: 'Innovate LLC',
      email: 'david@innovate.com',
      phone: '+1 (555) 456-7890',
      status: LeadStatus.cold,
      assignedTo: 'Lisa Wang',
      nextFollowUp: DateTime.now().add(const Duration(days: 7)),
      stage: 'Qualified',
      value: 5000,
      source: 'Conference',
      createdAt: DateTime.now().subtract(const Duration(days: 14)),
    ),
    Lead(
      id: '4',
      name: 'Emma Thompson',
      company: 'Digital Works',
      email: 'emma@digitalworks.com',
      phone: '+1 (555) 321-6547',
      status: LeadStatus.converted,
      assignedTo: 'Robert Kim',
      nextFollowUp: DateTime.now().add(const Duration(days: -2)),
      stage: 'Closed Won',
      value: 35000,
      source: 'LinkedIn',
      createdAt: DateTime.now().subtract(const Duration(days: 30)),
    ),
    Lead(
      id: '5',
      name: 'James Miller',
      company: 'Cloud Systems',
      email: 'james@cloudsystems.com',
      phone: '+1 (555) 654-3210',
      status: LeadStatus.lost,
      assignedTo: 'Sarah Johnson',
      nextFollowUp: null,
      stage: 'Closed Lost',
      value: 18000,
      source: 'Email Campaign',
      createdAt: DateTime.now().subtract(const Duration(days: 45)),
    ),
    Lead(
      id: '6',
      name: 'Sophia Davis',
      company: 'NextGen Tech',
      email: 'sophia@nextgen.com',
      phone: '+1 (555) 789-0123',
      status: LeadStatus.hot,
      assignedTo: 'Mike Chen',
      nextFollowUp: DateTime.now().add(const Duration(hours: 4)),
      stage: 'Negotiation',
      value: 42000,
      source: 'Partner',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  bool _showFilterPanel = false;
  LeadStatus? _selectedStatusFilter;
  String _selectedStageFilter = 'All';
  final List<String> _stageFilters = [
    'All',
    'New',
    'Qualified',
    'Contacted',
    'Proposal',
    'Negotiation',
    'Closed Won',
    'Closed Lost',
  ];

  // Sort options
  String _selectedSortOption = 'Newest';
  final List<String> _sortOptions = [
    'Newest',
    'Oldest',
    'Highest Value',
    'Lowest Value',
    'A to Z',
    'Z to A',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // App Bar - Simplified with only title
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                decoration: BoxDecoration(
                  color: cardColor,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    // Title only - no icons
                    Expanded(
                      child: Center(
                        child: Text(
                          'Leads',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    ),
                    // Empty space where icons would be
                    const SizedBox(width: 16),
                  ],
                ),
              ),
              // Search and Filters
              _buildSearchAndFilters(),

              // Filter Panel (if visible)
              if (_showFilterPanel) _buildFilterPanel(),

              // Leads List
              _buildLeadsList(),
              const SizedBox(height: 100), // Extra space for FAB
            ],
          ),
        ),
      ),

      // Floating Action Button for Add Lead - positioned higher
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(
          bottom: 70,
        ), // Move up to avoid bottom nav
        child: FloatingActionButton(
          onPressed: _addNewLead,
          backgroundColor: primaryBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.add, color: Colors.white, size: 28),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildSearchAndFilters() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: cardColor,
      child: Column(
        children: [
          // Search Bar
          Container(
            height: 48,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.03),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search leads...',
                hintStyle: TextStyle(
                  color: textSecondary.withOpacity(0.6),
                  fontFamily: 'Inter',
                ),
                prefixIcon: Icon(
                  Icons.search,
                  color: textSecondary.withOpacity(0.6),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              onChanged: (value) {
                setState(() {});
              },
            ),
          ),

          const SizedBox(height: 16),

          // Action Buttons Row
          Row(
            children: [
              // Filter Button
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _showFilterPanel = !_showFilterPanel;
                    });
                  },
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: _showFilterPanel
                          ? primaryBlue.withOpacity(0.1)
                          : backgroundColor,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: _showFilterPanel
                            ? primaryBlue
                            : Colors.transparent,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.filter_list,
                          size: 18,
                          color: _showFilterPanel ? primaryBlue : textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          'Filter',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: _showFilterPanel
                                ? primaryBlue
                                : textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Sort Button with functionality
              Expanded(
                child: GestureDetector(
                  onTap: _showSortOptions,
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.sort, size: 18, color: textSecondary),
                        const SizedBox(width: 6),
                        Text(
                          'Sort',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Add Lead Button
              Expanded(
                flex: 2,
                child: GestureDetector(
                  onTap: _addNewLead,
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primaryBlue, primaryDarkBlue],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: primaryBlue.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.add, size: 18, color: Colors.white),
                        const SizedBox(width: 6),
                        Text(
                          'Add Lead',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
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
    );
  }

  Widget _buildFilterPanel() {
    return Container(
      padding: const EdgeInsets.all(16),
      color: cardColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filters',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedStatusFilter = null;
                    _selectedStageFilter = 'All';
                  });
                },
                child: Text(
                  'Clear All',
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

          const SizedBox(height: 16),

          // Status Filter
          Text(
            'Lead Status',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: textSecondary,
              fontFamily: 'Inter',
            ),
          ),

          const SizedBox(height: 8),

          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: LeadStatus.values.map((status) {
              final isSelected = _selectedStatusFilter == status;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedStatusFilter = isSelected ? null : status;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? _getStatusColor(status).withOpacity(0.1)
                        : backgroundColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? _getStatusColor(status)
                          : Colors.transparent,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: _getStatusColor(status),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        status.name.toUpperCase(),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: isSelected
                              ? _getStatusColor(status)
                              : textSecondary,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 16),

          // Stage Filter
          Text(
            'Pipeline Stage',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: textSecondary,
              fontFamily: 'Inter',
            ),
          ),

          const SizedBox(height: 8),

          SizedBox(
            height: 36,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _stageFilters.length,
              itemBuilder: (context, index) {
                final stage = _stageFilters[index];
                final isSelected = _selectedStageFilter == stage;
                return Padding(
                  padding: EdgeInsets.only(
                    right: index == _stageFilters.length - 1 ? 0 : 8,
                  ),
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedStageFilter = stage;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected ? primaryBlue : backgroundColor,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? primaryBlue : Colors.transparent,
                          width: 1,
                        ),
                      ),
                      child: Text(
                        stage,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: isSelected ? Colors.white : textSecondary,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeadsList() {
    // Get filtered leads first
    List<Lead> filteredLeads = leads.where((lead) {
      final searchText = _searchController.text.toLowerCase();
      final matchesSearch =
          searchText.isEmpty ||
          lead.name.toLowerCase().contains(searchText) ||
          lead.company.toLowerCase().contains(searchText) ||
          lead.email.toLowerCase().contains(searchText);

      final matchesStatus =
          _selectedStatusFilter == null || lead.status == _selectedStatusFilter;

      final matchesStage =
          _selectedStageFilter == 'All' || lead.stage == _selectedStageFilter;

      return matchesSearch && matchesStatus && matchesStage;
    }).toList();

    // Apply sorting
    filteredLeads = _sortLeads(filteredLeads);

    return Column(
      children: [
        if (filteredLeads.isEmpty)
          Container(
            padding: const EdgeInsets.all(40),
            child: Column(
              children: [
                Icon(
                  Icons.search_off,
                  size: 60,
                  color: textSecondary.withOpacity(0.3),
                ),
                const SizedBox(height: 16),
                Text(
                  'No leads found',
                  style: TextStyle(
                    fontSize: 16,
                    color: textSecondary,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Try adjusting your filters or search',
                  style: TextStyle(
                    fontSize: 14,
                    color: textSecondary.withOpacity(0.6),
                    fontFamily: 'Inter',
                  ),
                ),
              ],
            ),
          )
        else
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            itemCount: filteredLeads.length,
            itemBuilder: (context, index) {
              final lead = filteredLeads[index];
              return _buildLeadCard(lead, index);
            },
          ),
      ],
    );
  }

  List<Lead> _sortLeads(List<Lead> leadsToSort) {
    switch (_selectedSortOption) {
      case 'Newest':
        return List.from(leadsToSort)
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case 'Oldest':
        return List.from(leadsToSort)
          ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
      case 'Highest Value':
        return List.from(leadsToSort)
          ..sort((a, b) => b.value.compareTo(a.value));
      case 'Lowest Value':
        return List.from(leadsToSort)
          ..sort((a, b) => a.value.compareTo(b.value));
      case 'A to Z':
        return List.from(leadsToSort)..sort((a, b) => a.name.compareTo(b.name));
      case 'Z to A':
        return List.from(leadsToSort)..sort((a, b) => b.name.compareTo(a.name));
      default:
        return leadsToSort;
    }
  }

  Widget _buildLeadCard(Lead lead, int index) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _openLeadDetails(lead),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Lead Header Row
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Avatar
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            primaryBlue.withOpacity(0.1),
                            accentColor.withOpacity(0.1),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Text(
                          lead.name.substring(0, 1).toUpperCase(),
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: primaryBlue,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Lead Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      lead.name,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: textPrimary,
                                        fontFamily: 'Inter',
                                      ),
                                    ),

                                    const SizedBox(height: 2),

                                    Text(
                                      lead.company,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: textSecondary,
                                        fontFamily: 'Inter',
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Status Badge
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: _getStatusColor(
                                    lead.status,
                                  ).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  lead.status.name.toUpperCase(),
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: _getStatusColor(lead.status),
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          // Stage Indicator
                          Row(
                            children: [
                              Container(
                                width: 6,
                                height: 6,
                                decoration: BoxDecoration(
                                  color: _getStageColor(lead.stage),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                lead.stage,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: textSecondary,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    // More Options Button
                    PopupMenuButton<String>(
                      onSelected: (value) => _handleLeadAction(value, lead),
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          value: 'edit',
                          child: Row(
                            children: [
                              const Icon(
                                Icons.edit,
                                size: 18,
                                color: Color(0xFF6B7280),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Edit Lead',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: textPrimary,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ],
                          ),
                        ),
                        PopupMenuItem(
                          value: 'assign',
                          child: Row(
                            children: [
                              const Icon(
                                Icons.person_add,
                                size: 18,
                                color: Color(0xFF6B7280),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Reassign',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: textPrimary,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuDivider(),
                        PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              const Icon(
                                Icons.delete_outline,
                                size: 18,
                                color: Colors.red,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Delete',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.red,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          Icons.more_vert,
                          size: 18,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Lead Details Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Assigned To
                    Row(
                      children: [
                        Icon(
                          Icons.person_outline,
                          size: 14,
                          color: textSecondary.withOpacity(0.6),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          lead.assignedTo,
                          style: TextStyle(
                            fontSize: 12,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),

                    // Next Follow-up
                    if (lead.nextFollowUp != null)
                      Row(
                        children: [
                          Icon(
                            Icons.calendar_today,
                            size: 14,
                            color: textSecondary.withOpacity(0.6),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            DateFormat(
                              'MMM d, h:mm a',
                            ).format(lead.nextFollowUp!),
                            style: TextStyle(
                              fontSize: 12,
                              color: textSecondary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),

                    // Value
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
                        '\$${NumberFormat.compact().format(lead.value)}',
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(LeadStatus status) {
    switch (status) {
      case LeadStatus.hot:
        return const Color(0xFFEF4444); // Red
      case LeadStatus.warm:
        return const Color(0xFFF59E0B); // Amber
      case LeadStatus.cold:
        return const Color(0xFF6B7280); // Gray
      case LeadStatus.converted:
        return const Color(0xFF10B981); // Green
      case LeadStatus.lost:
        return const Color(0xFF6B7280); // Gray
    }
  }

  Color _getStageColor(String stage) {
    final stages = {
      'New': primaryBlue,
      'Qualified': const Color(0xFF4FC3F7),
      'Contacted': const Color(0xFF0B47B0),
      'Proposal': const Color(0xFF8B5CF6),
      'Negotiation': const Color(0xFFF59E0B),
      'Closed Won': const Color(0xFF10B981),
      'Closed Lost': const Color(0xFFEF4444),
    };
    return stages[stage] ?? textSecondary;
  }

  // Add new lead
  void _addNewLead() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddLeadScreen()),
    );
  }

  void _openLeadDetails(Lead lead) {
    // Navigate to lead details screen
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LeadDetailsScreen(lead: lead)),
    );
  }

  void _handleLeadAction(String action, Lead lead) {
    switch (action) {
      case 'edit':
        _navigateToEditLead(lead);
        break;
      case 'assign':
        _navigateToReassignLead(lead);
        break;
      case 'delete':
        _showDeleteConfirmation(lead);
        break;
    }
  }

  void _navigateToEditLead(Lead lead) async {
    final updatedLead = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditLeadScreen(lead: lead)),
    );

    // If lead was updated, update it in the list
    if (updatedLead != null && updatedLead is Lead) {
      setState(() {
        final index = leads.indexWhere((l) => l.id == updatedLead.id);
        if (index != -1) {
          leads[index] = updatedLead;
        }
      });
    }
  }

  void _navigateToReassignLead(Lead lead) async {
    final newAssignee = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReassignLeadScreen(
          lead: lead,
          onReassigned: (newAssignee) {
            // This callback can be used for immediate updates
          },
        ),
      ),
    );

    // If reassignment was successful, update the lead
    if (newAssignee != null && newAssignee is String) {
      setState(() {
        final index = leads.indexWhere((l) => l.id == lead.id);
        if (index != -1) {
          leads[index] = Lead(
            id: lead.id,
            name: lead.name,
            company: lead.company,
            email: lead.email,
            phone: lead.phone,
            status: lead.status,
            assignedTo: newAssignee,
            nextFollowUp: lead.nextFollowUp,
            stage: lead.stage,
            value: lead.value,
            source: lead.source,
            createdAt: lead.createdAt,
          );
        }
      });
    }
  }

  void _showDeleteConfirmation(Lead lead) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Delete Lead',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        content: Text(
          'Are you sure you want to delete ${lead.name}? This action cannot be undone.',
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
              // Remove lead from list
              setState(() {
                leads.removeWhere((l) => l.id == lead.id);
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Delete',
              style: TextStyle(color: Colors.white, fontFamily: 'Inter'),
            ),
          ),
        ],
      ),
    );
  }

  // Sort functionality
  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Sort By',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, size: 24),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ..._sortOptions.map((option) {
              final isSelected = _selectedSortOption == option;
              return ListTile(
                onTap: () {
                  setState(() {
                    _selectedSortOption = option;
                  });
                  Navigator.pop(context);
                },
                leading: Icon(
                  isSelected
                      ? Icons.radio_button_checked
                      : Icons.radio_button_unchecked,
                  color: isSelected ? primaryBlue : textSecondary,
                ),
                title: Text(
                  option,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? primaryBlue : textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}

// Lead Details Screen
class LeadDetailsScreen extends StatelessWidget {
  final Lead lead;

  const LeadDetailsScreen({super.key, required this.lead});

  @override
  Widget build(BuildContext context) {
    final primaryBlue = const Color(0xFF0B47B0);
    final textPrimary = const Color(0xFF1F2937);
    final textSecondary = const Color(0xFF6B7280);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          'Lead Details',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Lead Header
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              primaryBlue.withOpacity(0.1),
                              const Color(0xFF4FC3F7).withOpacity(0.1),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Text(
                            lead.name.substring(0, 1).toUpperCase(),
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: primaryBlue,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              lead.name,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: textPrimary,
                                fontFamily: 'Inter',
                              ),
                            ),
                            Text(
                              lead.company,
                              style: TextStyle(
                                fontSize: 16,
                                color: textSecondary,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Status and Stage
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(lead.status).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          lead.status.name.toUpperCase(),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _getStatusColor(lead.status),
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: primaryBlue.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          lead.stage,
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
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Contact Information
            Text(
              'Contact Information',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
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
                  _buildContactInfoRow(Icons.email, 'Email', lead.email),
                  const Divider(),
                  _buildContactInfoRow(Icons.phone, 'Phone', lead.phone),
                  const Divider(),
                  _buildContactInfoRow(
                    Icons.person,
                    'Assigned To',
                    lead.assignedTo,
                  ),
                  const Divider(),
                  _buildContactInfoRow(Icons.timeline, 'Source', lead.source),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Lead Value & Dates
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Lead Value',
                          style: TextStyle(
                            fontSize: 14,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '\$${NumberFormat.compact().format(lead.value)}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: primaryBlue,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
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
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Created',
                          style: TextStyle(
                            fontSize: 14,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          DateFormat('MMM d, yyyy').format(lead.createdAt),
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 20, color: const Color(0xFF6B7280)),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: const Color(0xFF6B7280),
                  fontFamily: 'Inter',
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF1F2937),
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _getStatusColor(LeadStatus status) {
    switch (status) {
      case LeadStatus.hot:
        return const Color(0xFFEF4444);
      case LeadStatus.warm:
        return const Color(0xFFF59E0B);
      case LeadStatus.cold:
        return const Color(0xFF6B7280);
      case LeadStatus.converted:
        return const Color(0xFF10B981);
      case LeadStatus.lost:
        return const Color(0xFF6B7280);
    }
  }
}

// Lead Model
class Lead {
  final String id;
  final String name;
  final String company;
  final String email;
  final String phone;
  final LeadStatus status;
  final String assignedTo;
  final DateTime? nextFollowUp;
  final String stage;
  final int value;
  final String source;
  final DateTime createdAt;

  Lead({
    required this.id,
    required this.name,
    required this.company,
    required this.email,
    required this.phone,
    required this.status,
    required this.assignedTo,
    this.nextFollowUp,
    required this.stage,
    required this.value,
    required this.source,
    required this.createdAt,
  });
}

enum LeadStatus { hot, warm, cold, converted, lost }

extension LeadStatusExtension on LeadStatus {
  String get name {
    switch (this) {
      case LeadStatus.hot:
        return 'hot';
      case LeadStatus.warm:
        return 'warm';
      case LeadStatus.cold:
        return 'cold';
      case LeadStatus.converted:
        return 'converted';
      case LeadStatus.lost:
        return 'lost';
    }
  }
}
