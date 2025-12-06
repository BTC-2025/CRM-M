import 'package:crm_app/presentation/screens/dashboard/add_deal_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DealsScreen extends StatefulWidget {
  const DealsScreen({super.key});

  @override
  State<DealsScreen> createState() => _DealsScreenState();
}

class _DealsScreenState extends State<DealsScreen> {
  // Color scheme matching the dashboard
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  // Filter and search states
  String _selectedFilter = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();

  // Deal stages
  final List<String> dealStages = [
    'All',
    'Qualified',
    'Proposal',
    'Negotiation',
    'Closed Won',
    'Closed Lost',
  ];

  // Sample deal data
  final List<Deal> deals = [
    Deal(
      id: 'DL-001',
      name: 'TechCorp Enterprise Suite',
      company: 'TechCorp Inc.',
      value: 75000,
      stage: 'Proposal',
      probability: 65,
      closeDate: DateTime.now().add(const Duration(days: 15)),
      contactPerson: 'Sarah Johnson',
      status: 'active',
      lastActivity: 'Proposal sent yesterday',
    ),
    Deal(
      id: 'DL-002',
      name: 'Global Solutions CRM',
      company: 'Global Solutions',
      value: 125000,
      stage: 'Negotiation',
      probability: 85,
      closeDate: DateTime.now().add(const Duration(days: 7)),
      contactPerson: 'Michael Chen',
      status: 'hot',
      lastActivity: 'Contract review in progress',
    ),
    Deal(
      id: 'DL-003',
      name: 'Innovate LLC Analytics',
      company: 'Innovate LLC',
      value: 45000,
      stage: 'Qualified',
      probability: 40,
      closeDate: DateTime.now().add(const Duration(days: 30)),
      contactPerson: 'Robert Davis',
      status: 'active',
      lastActivity: 'Initial meeting completed',
    ),
    Deal(
      id: 'DL-004',
      name: 'Acme Corp Cloud Migration',
      company: 'Acme Corporation',
      value: 95000,
      stage: 'Closed Won',
      probability: 100,
      closeDate: DateTime.now().subtract(const Duration(days: 3)),
      contactPerson: 'Jennifer Wilson',
      status: 'won',
      lastActivity: 'Deal closed successfully',
    ),
    Deal(
      id: 'DL-005',
      name: 'StartupX Platform',
      company: 'StartupX Technologies',
      value: 32000,
      stage: 'Closed Lost',
      probability: 0,
      closeDate: DateTime.now().subtract(const Duration(days: 10)),
      contactPerson: 'David Kim',
      status: 'lost',
      lastActivity: 'Budget constraints',
    ),
    Deal(
      id: 'DL-006',
      name: 'MediCare EHR System',
      company: 'MediCare Health',
      value: 185000,
      stage: 'Proposal',
      probability: 75,
      closeDate: DateTime.now().add(const Duration(days: 21)),
      contactPerson: 'Dr. Amanda Rodriguez',
      status: 'hot',
      lastActivity: 'Demo scheduled for tomorrow',
    ),
    Deal(
      id: 'DL-007',
      name: 'RetailPlus POS System',
      company: 'RetailPlus Group',
      value: 68000,
      stage: 'Qualified',
      probability: 50,
      closeDate: DateTime.now().add(const Duration(days: 45)),
      contactPerson: 'Thomas Brown',
      status: 'active',
      lastActivity: 'Requirements gathered',
    ),
    Deal(
      id: 'DL-008',
      name: 'EduTech Learning Platform',
      company: 'EduTech Solutions',
      value: 52000,
      stage: 'Negotiation',
      probability: 90,
      closeDate: DateTime.now().add(const Duration(days: 5)),
      contactPerson: 'Lisa Thompson',
      status: 'hot',
      lastActivity: 'Final pricing discussion',
    ),
  ];

  // Analytics data
  final Map<String, int> stageCounts = {
    'Qualified': 12,
    'Proposal': 8,
    'Negotiation': 5,
    'Closed Won': 15,
    'Closed Lost': 4,
  };

  double get totalPipelineValue {
    return deals
        .where(
          (deal) => deal.stage != 'Closed Won' && deal.stage != 'Closed Lost',
        )
        .map((deal) => deal.value)
        .fold(0, (a, b) => a + b)
        .toDouble();
  }

  double get wonDealsValue {
    return deals
        .where((deal) => deal.stage == 'Closed Won')
        .map((deal) => deal.value)
        .fold(0, (a, b) => a + b)
        .toDouble();
  }

  int get activeDealsCount {
    return deals
        .where(
          (deal) => deal.stage != 'Closed Won' && deal.stage != 'Closed Lost',
        )
        .length;
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Deal> get filteredDeals {
    List<Deal> filtered = deals;

    // Apply search filter
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((deal) {
        return deal.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            deal.company.toLowerCase().contains(_searchQuery.toLowerCase()) ||
            deal.contactPerson.toLowerCase().contains(
              _searchQuery.toLowerCase(),
            ) ||
            deal.id.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }

    // Apply stage filter
    if (_selectedFilter != 'All') {
      filtered = filtered
          .where((deal) => deal.stage == _selectedFilter)
          .toList();
    }

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddDealDialog,
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        icon: const Icon(Icons.add, size: 24),
        label: const Text(
          'New Deal',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            fontFamily: 'Inter',
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          // Header Sliver
          SliverAppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            pinned: true,
            floating: true,
            leading: Padding(
              padding: const EdgeInsets.only(
                top: 23.0, // move down
              ),
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(CupertinoIcons.back, color: Colors.white),
                iconSize: 32, // increase icon size (default is 24)
              ),
            ),
            expandedHeight: 130,
            flexibleSpace: FlexibleSpaceBar(
              background: _buildHeader(),
              collapseMode: CollapseMode.pin,
            ),
          ),

          // Analytics Cards Sliver
          SliverToBoxAdapter(child: _buildAnalyticsCards()),

          // Filter Chips Sliver
          SliverToBoxAdapter(child: _buildFilterChips()),

          // Search Bar Sliver
          SliverToBoxAdapter(child: _buildSearchBar()),

          // Deals List Sliver
          _buildDealsListSliver(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [primaryBlue, primaryDarkBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            offset: const Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.only(
          left: 24,
          right: 24,
          top: 70,
          bottom: 24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const SizedBox(width: 40), // space for back button
                Expanded(
                  child: Text(
                    'Deals',
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      fontFamily: 'Inter',
                    ),
                  ),
                ),

                // Filter Icon with Circle Background
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _showFiltersDialog,
                    icon: const Icon(
                      Icons.filter_alt_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                    splashRadius: 24,
                  ),
                ),
                const SizedBox(width: 12),

                // Download Icon with Circle Background
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.15),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _exportDeals,
                    icon: const Icon(
                      Icons.file_download_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                    splashRadius: 24,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Manage and track your sales deals',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white.withOpacity(0.9),
                fontFamily: 'Inter',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnalyticsCards() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: _buildAnalyticsCard(
              title: 'Pipeline Value',
              value: '\$${NumberFormat.compact().format(totalPipelineValue)}',
              icon: Icons.trending_up_rounded,
              color: primaryBlue,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildAnalyticsCard(
              title: 'Won Deals',
              value: '\$${NumberFormat.compact().format(wonDealsValue)}',
              icon: Icons.check_circle_rounded,
              color: const Color(0xFF10B981),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildAnalyticsCard(
              title: 'Active Deals',
              value: activeDealsCount.toString(),
              icon: Icons.bar_chart_rounded,
              color: const Color(0xFF8B5CF6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnalyticsCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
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
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: textPrimary,
              fontFamily: 'Inter',
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              color: textSecondary,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: dealStages.length,
        itemBuilder: (context, index) {
          final stage = dealStages[index];
          return Container(
            margin: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(
                stage,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: _selectedFilter == stage
                      ? Colors.white
                      : textSecondary,
                  fontFamily: 'Inter',
                ),
              ),
              selected: _selectedFilter == stage,
              onSelected: (selected) {
                setState(() {
                  _selectedFilter = selected ? stage : 'All';
                });
              },
              backgroundColor: Colors.white,
              selectedColor: primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: _selectedFilter == stage
                      ? primaryBlue
                      : Colors.grey.shade300,
                  width: 1,
                ),
              ),
              checkmarkColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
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
        child: TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search deals, companies, contacts...',
            hintStyle: TextStyle(
              color: textSecondary.withOpacity(0.7),
              fontFamily: 'Inter',
            ),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: textSecondary.withOpacity(0.7),
            ),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon: Icon(
                      Icons.clear_rounded,
                      color: textSecondary.withOpacity(0.7),
                    ),
                    onPressed: () {
                      _searchController.clear();
                    },
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
          style: TextStyle(
            fontSize: 15,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
      ),
    );
  }

  Widget _buildDealsListSliver() {
    if (filteredDeals.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.inbox_rounded,
                size: 64,
                color: textSecondary.withOpacity(0.3),
              ),
              const SizedBox(height: 16),
              Text(
                _searchQuery.isEmpty && _selectedFilter == 'All'
                    ? 'No deals found'
                    : 'No matching deals',
                style: TextStyle(
                  fontSize: 16,
                  color: textSecondary,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SliverList(
      delegate: SliverChildBuilderDelegate((context, index) {
        final deal = filteredDeals[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: _buildDealCard(deal),
        );
      }, childCount: filteredDeals.length),
    );
  }

  Widget _buildDealCard(Deal deal) {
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => _showDealDetails(deal),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header with ID and status
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getStageColor(deal.stage).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        deal.id,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: _getStageColor(deal.stage),
                          fontFamily: 'Inter',
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(deal.status),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        deal.status.toUpperCase(),
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          fontFamily: 'Inter',
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Deal name and company
                Text(
                  deal.name,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Icon(
                      Icons.business_rounded,
                      size: 14,
                      color: textSecondary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      deal.company,
                      style: TextStyle(
                        fontSize: 14,
                        color: textSecondary,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Value and probability
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '\$${NumberFormat.compact().format(deal.value)}',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: textPrimary,
                              fontFamily: 'Inter',
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Deal Value',
                            style: TextStyle(
                              fontSize: 12,
                              color: textSecondary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Probability circle
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 60,
                          height: 60,
                          child: CircularProgressIndicator(
                            value: deal.probability / 100,
                            backgroundColor: Colors.grey.shade200,
                            color: _getProbabilityColor(deal.probability),
                            strokeWidth: 6,
                          ),
                        ),
                        Text(
                          '${deal.probability}%',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: _getProbabilityColor(deal.probability),
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Stage and close date
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _getStageColor(deal.stage),
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          deal.stage,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: _getStageColor(deal.stage),
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_rounded,
                          size: 14,
                          color: textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          DateFormat('MMM dd').format(deal.closeDate),
                          style: TextStyle(
                            fontSize: 13,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Divider and footer
                const Divider(height: 1),
                const SizedBox(height: 12),

                Row(
                  children: [
                    CircleAvatar(
                      radius: 12,
                      backgroundColor: primaryBlue.withOpacity(0.1),
                      child: Text(
                        deal.contactPerson.substring(0, 1),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: primaryBlue,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        deal.contactPerson,
                        style: TextStyle(
                          fontSize: 13,
                          color: textSecondary,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                    Icon(
                      Icons.access_time_rounded,
                      size: 14,
                      color: textSecondary,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      deal.lastActivity,
                      style: TextStyle(
                        fontSize: 12,
                        color: textSecondary.withOpacity(0.7),
                        fontFamily: 'Inter',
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

  Color _getStageColor(String stage) {
    switch (stage) {
      case 'Qualified':
        return const Color(0xFF3B82F6);
      case 'Proposal':
        return const Color(0xFF8B5CF6);
      case 'Negotiation':
        return const Color(0xFFF59E0B);
      case 'Closed Won':
        return const Color(0xFF10B981);
      case 'Closed Lost':
        return const Color(0xFFEF4444);
      default:
        return primaryBlue;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'hot':
        return const Color(0xFFEF4444);
      case 'won':
        return const Color(0xFF10B981);
      case 'lost':
        return const Color(0xFF6B7280);
      case 'active':
        return const Color(0xFF3B82F6);
      default:
        return primaryBlue;
    }
  }

  Color _getProbabilityColor(int probability) {
    if (probability >= 80) return const Color(0xFF10B981);
    if (probability >= 60) return const Color(0xFFF59E0B);
    if (probability >= 40) return const Color(0xFF3B82F6);
    return const Color(0xFF6B7280);
  }

  void _showAddDealDialog() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddDealScreen()),
    );
  }

  void _showDealDetails(Deal deal) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            deal.name,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                              color: textPrimary,
                              fontFamily: 'Inter',
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            deal.company,
                            style: TextStyle(
                              fontSize: 15,
                              color: textSecondary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded, size: 24),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    children: [
                      // Deal details card
                      _buildDetailCard(deal),

                      const SizedBox(height: 20),

                      // Actions
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.edit_rounded, size: 20),
                              label: const Text('Edit Deal'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: primaryBlue,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.phone_rounded, size: 20),
                              label: const Text('Call Contact'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: primaryBlue,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 0,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDetailCard(Deal deal) {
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
      child: Column(
        children: [
          _buildDetailRow(
            'Deal Value',
            '\$${NumberFormat.compact().format(deal.value)}',
          ),
          _buildDetailRow('Stage', deal.stage),
          _buildDetailRow('Probability', '${deal.probability}%'),
          _buildDetailRow(
            'Close Date',
            DateFormat('MMMM dd, yyyy').format(deal.closeDate),
          ),
          _buildDetailRow('Contact Person', deal.contactPerson),
          _buildDetailRow('Last Activity', deal.lastActivity),
          _buildDetailRow('Status', deal.status.toUpperCase()),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: textPrimary,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
    );
  }

  void _showFiltersDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: const Text(
            'Filter Deals',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              fontFamily: 'Inter',
            ),
          ),
          content: SizedBox(
            width: MediaQuery.of(context).size.width * 0.8,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ...dealStages.map((stage) {
                  return CheckboxListTile(
                    title: Text(stage),
                    value: _selectedFilter == stage,
                    onChanged: (value) {
                      setState(() {
                        _selectedFilter = stage;
                      });
                      Navigator.pop(context);
                    },
                    contentPadding: EdgeInsets.zero,
                  );
                }).toList(),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                setState(() {
                  _selectedFilter = 'All';
                });
                Navigator.pop(context);
              },
              child: const Text('Reset Filters'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: primaryBlue, // Button background
                foregroundColor: Colors.white, // Text color
              ),
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );
  }

  void _exportDeals() {
    _showSnackBar('Exporting deals data...');
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        backgroundColor: primaryBlue,
      ),
    );
  }
}

class Deal {
  final String id;
  final String name;
  final String company;
  final int value;
  final String stage;
  final int probability;
  final DateTime closeDate;
  final String contactPerson;
  final String status;
  final String lastActivity;

  Deal({
    required this.id,
    required this.name,
    required this.company,
    required this.value,
    required this.stage,
    required this.probability,
    required this.closeDate,
    required this.contactPerson,
    required this.status,
    required this.lastActivity,
  });
}
