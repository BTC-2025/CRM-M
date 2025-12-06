import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class PipelineScreen extends StatefulWidget {
  const PipelineScreen({super.key});

  @override
  State<PipelineScreen> createState() => _PipelineScreenState();
}

class _PipelineScreenState extends State<PipelineScreen> {
  // Color scheme
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);
  final Color borderColor = const Color(0xFFE5E7EB);

  // Filter state
  String _selectedFilter = 'All';
  final List<String> _filters = [
    'All',
    'This Month',
    'Last Month',
    'This Quarter',
    'Custom',
  ];

  // Pipeline stages
  final List<PipelineStage> pipelineStages = [
    PipelineStage(
      name: 'Lead',
      color: const Color(0xFFEF4444),
      icon: Icons.person_add,
      deals: [
        Deal(
          id: '1',
          title: 'TechCorp Inc.',
          value: 45000,
          probability: 95,
          daysInStage: 2,
          contact: 'John Smith',
          email: 'john@techcorp.com',
          phone: '+1 (555) 123-4567',
          notes: 'Interested in enterprise solution',
        ),
        Deal(
          id: '2',
          title: 'Global Solutions',
          value: 28000,
          probability: 90,
          daysInStage: 5,
          contact: 'Sarah Johnson',
          email: 'sarah@globalsolutions.com',
          phone: '+1 (555) 987-6543',
          notes: 'Requested demo next week',
        ),
        Deal(
          id: '3',
          title: 'Innovate LLC',
          value: 15000,
          probability: 85,
          daysInStage: 1,
          contact: 'Mike Chen',
          email: 'mike@innovate.com',
          phone: '+1 (555) 456-7890',
          notes: 'Quick follow-up needed',
        ),
      ],
    ),
    PipelineStage(
      name: 'Contacted',
      color: const Color(0xFFF59E0B),
      icon: Icons.phone,
      deals: [
        Deal(
          id: '4',
          title: 'Digital Works',
          value: 75000,
          probability: 75,
          daysInStage: 7,
          contact: 'Lisa Wang',
          email: 'lisa@digitalworks.com',
          phone: '+1 (555) 234-5678',
          notes: 'Discussion scheduled for Friday',
        ),
        Deal(
          id: '5',
          title: 'Cloud Systems',
          value: 52000,
          probability: 70,
          daysInStage: 3,
          contact: 'Robert Kim',
          email: 'robert@cloudsystems.com',
          phone: '+1 (555) 876-5432',
          notes: 'Waiting for requirements doc',
        ),
      ],
    ),
    PipelineStage(
      name: 'Proposal',
      color: const Color(0xFF3B82F6),
      icon: Icons.description,
      deals: [
        Deal(
          id: '6',
          title: 'Enterprise Corp',
          value: 125000,
          probability: 60,
          daysInStage: 14,
          contact: 'David Lee',
          email: 'david@enterprise.com',
          phone: '+1 (555) 345-6789',
          notes: 'Proposal sent, reviewing terms',
        ),
        Deal(
          id: '7',
          title: 'Future Tech',
          value: 89000,
          probability: 55,
          daysInStage: 10,
          contact: 'Emma Wilson',
          email: 'emma@futuretech.com',
          phone: '+1 (555) 765-4321',
          notes: 'Negotiating pricing',
        ),
      ],
    ),
    PipelineStage(
      name: 'Negotiation',
      color: const Color(0xFF8B5CF6),
      icon: Icons.handshake,
      deals: [
        Deal(
          id: '8',
          title: 'Visionary Labs',
          value: 68000,
          probability: 40,
          daysInStage: 21,
          contact: 'Alex Turner',
          email: 'alex@visionarylabs.com',
          phone: '+1 (555) 567-8901',
          notes: 'Final contract review',
        ),
      ],
    ),
    PipelineStage(
      name: 'Won',
      color: const Color(0xFF10B981),
      icon: Icons.check_circle,
      deals: [
        Deal(
          id: '9',
          title: 'Smart Solutions',
          value: 95000,
          probability: 20,
          daysInStage: 30,
          contact: 'Maria Garcia',
          email: 'maria@smartsolutions.com',
          phone: '+1 (555) 678-9012',
          notes: 'Signed, awaiting payment',
          closedDate: DateTime.now().subtract(const Duration(days: 5)),
        ),
        Deal(
          id: '10',
          title: 'NextGen Tech',
          value: 112000,
          probability: 15,
          daysInStage: 45,
          contact: 'James Brown',
          email: 'james@nextgentech.com',
          phone: '+1 (555) 789-0123',
          notes: 'Project kickoff next week',
          closedDate: DateTime.now().subtract(const Duration(days: 10)),
        ),
      ],
    ),
    PipelineStage(
      name: 'Lost',
      color: const Color(0xFF6B7280),
      icon: Icons.cancel,
      deals: [
        Deal(
          id: '11',
          title: 'Old Systems',
          value: 35000,
          probability: 5,
          daysInStage: 60,
          contact: 'Tom Harris',
          email: 'tom@oldsystems.com',
          phone: '+1 (555) 890-1234',
          notes: 'Went with competitor',
          closedDate: DateTime.now().subtract(const Duration(days: 15)),
        ),
      ],
    ),
  ];

  // View mode (list or kanban)
  bool _isKanbanView = true;

  // Selected deal for details
  Deal? _selectedDeal;

  // Scroll controller
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            // App Bar (Sliver version)
            SliverToBoxAdapter(child: _buildAppBar()),

            // Filters
            SliverToBoxAdapter(child: _buildFilters()),

            // Stats Overview
            SliverToBoxAdapter(child: _buildStatsOverview()),

            // View Toggle
            SliverToBoxAdapter(child: _buildViewToggle()),

            // Pipeline Content - Kanban View
            if (_isKanbanView) _buildKanbanSliver(),

            // Pipeline Content - List View
            if (!_isKanbanView) _buildListSliver(),

            // Add some bottom padding
            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewDeal,
        backgroundColor: primaryBlue,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }

  Widget _buildAppBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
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
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            color: textPrimary,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sales Pipeline',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Total Value: \$${_calculateTotalValue()}',
                  style: TextStyle(
                    fontSize: 14,
                    color: textSecondary,
                    fontFamily: 'Inter',
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: IconButton(
              onPressed: () => _showSettings(),
              icon: Icon(Icons.more_vert, color: textPrimary, size: 24),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      color: cardColor,
      child: SizedBox(
        height: 36,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: _filters.length,
          itemBuilder: (context, index) {
            final filter = _filters[index];
            final isSelected = _selectedFilter == filter;
            return Padding(
              padding: EdgeInsets.only(
                right: index == _filters.length - 1 ? 0 : 8,
              ),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedFilter = filter;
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
                      color: isSelected ? primaryBlue : borderColor,
                      width: 1,
                    ),
                  ),
                  child: Text(
                    filter,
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
    );
  }

  Widget _buildStatsOverview() {
    final totalDeals = pipelineStages.fold(
      0,
      (sum, stage) => sum + stage.deals.length,
    );
    final wonDeals = pipelineStages
        .firstWhere((stage) => stage.name == 'Won')
        .deals
        .length;
    final lostDeals = pipelineStages
        .firstWhere((stage) => stage.name == 'Lost')
        .deals
        .length;
    final conversionRate = totalDeals > 0
        ? (wonDeals / (wonDeals + lostDeals) * 100)
        : 0;

    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildStatItem(
              'Total Deals',
              totalDeals.toString(),
              Icons.bar_chart,
            ),
            const SizedBox(width: 20),
            _buildStatItem(
              'Active',
              (totalDeals - wonDeals - lostDeals).toString(),
              Icons.trending_up,
            ),
            const SizedBox(width: 20),
            _buildStatItem('Won', wonDeals.toString(), Icons.check_circle),
            const SizedBox(width: 20),
            _buildStatItem(
              'Conversion',
              '${conversionRate.toStringAsFixed(1)}%',
              Icons.show_chart,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: primaryBlue.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: primaryBlue),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: textSecondary,
            fontFamily: 'Inter',
          ),
        ),
      ],
    );
  }

  Widget _buildViewToggle() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          GestureDetector(
            onTap: () {
              setState(() {
                _isKanbanView = true;
              });
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: _isKanbanView ? primaryBlue : backgroundColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _isKanbanView ? primaryBlue : borderColor,
                ),
              ),
              child: Icon(
                Icons.grid_view,
                color: _isKanbanView ? Colors.white : textSecondary,
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              setState(() {
                _isKanbanView = false;
              });
            },
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: !_isKanbanView ? primaryBlue : backgroundColor,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: !_isKanbanView ? primaryBlue : borderColor,
                ),
              ),
              child: Icon(
                Icons.format_list_bulleted,
                color: !_isKanbanView ? Colors.white : textSecondary,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  SliverList _buildKanbanSliver() {
    return SliverList(
      delegate: SliverChildListDelegate([
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.7,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: pipelineStages.length,
            itemBuilder: (context, index) {
              final stage = pipelineStages[index];
              return Container(
                width: 300,
                margin: EdgeInsets.only(
                  left: index == 0 ? 0 : 16,
                  right: index == pipelineStages.length - 1 ? 16 : 0,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Stage Header
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: stage.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(stage.icon, size: 16, color: stage.color),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              stage.name,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: stage.color,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ),
                          Text(
                            '${stage.deals.length}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: stage.color,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Stage Total Value
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: borderColor),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total Value',
                            style: TextStyle(
                              fontSize: 12,
                              color: textSecondary,
                              fontFamily: 'Inter',
                            ),
                          ),
                          Text(
                            '\$${NumberFormat.compact().format(_calculateStageValue(stage))}',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: textPrimary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Deal Cards
                    Expanded(
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: stage.deals.length,
                        itemBuilder: (context, dealIndex) {
                          final deal = stage.deals[dealIndex];
                          return _buildDealCard(deal, stage);
                        },
                      ),
                    ),

                    // Add Deal Button
                    Container(
                      margin: const EdgeInsets.only(top: 8),
                      child: OutlinedButton(
                        onPressed: () => _addDealToStage(stage),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: stage.color,
                          side: BorderSide(color: stage.color),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          minimumSize: const Size(double.infinity, 50),
                        ),
                        child: const Text('Add New Deal'),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              );
            },
          ),
        ),
      ]),
    );
  }

  SliverList _buildListSliver() {
    return SliverList(
      delegate: SliverChildListDelegate([
        // Pipeline visualization
        _buildPipelineVisualization(),
        const SizedBox(height: 24),

        // All deals list
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: pipelineStages
                .expand(
                  (stage) => stage.deals.map((deal) {
                    return Column(
                      children: [
                        _buildDealListItem(deal, stage),
                        const SizedBox(height: 12),
                      ],
                    );
                  }),
                )
                .toList(),
          ),
        ),
      ]),
    );
  }

  Widget _buildPipelineVisualization() {
    final maxDeals = pipelineStages.fold<int>(
      0,
      (prev, stage) => stage.deals.length > prev ? stage.deals.length : prev,
    );

    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.symmetric(horizontal: 16),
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Pipeline Flow',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
              IconButton(
                onPressed: () => _showPipelineAnalysis(),
                icon: const Icon(Icons.insights, size: 20),
                color: textSecondary,
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 150,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SizedBox(
                width:
                    pipelineStages.length *
                    80.0, // Calculate width based on number of stages
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: pipelineStages.map((stage) {
                    final double height = maxDeals > 0
                        ? ((stage.deals.length / maxDeals) * 100).toDouble()
                        : 0.0;

                    return SizedBox(
                      width: 60,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            width: 40,
                            height: height,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  stage.color,
                                  stage.color.withOpacity(0.7),
                                ],
                              ),
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(8),
                                topRight: Radius.circular(8),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Column(
                            children: [
                              Text(
                                stage.name,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: textSecondary,
                                  fontFamily: 'Inter',
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                '${stage.deals.length}',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: stage.color,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  primaryBlue.withOpacity(0.1),
                  primaryDarkBlue.withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Total Pipeline Value',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
                Text(
                  '\$${_calculateTotalValue()}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDealCard(Deal deal, PipelineStage stage) {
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
        border: Border.all(color: borderColor),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showDealDetails(deal, stage),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        deal.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: textPrimary,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: stage.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${deal.probability}%',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: stage.color,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  deal.contact,
                  style: TextStyle(
                    fontSize: 14,
                    color: textSecondary,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.attach_money, size: 16, color: textSecondary),
                    const SizedBox(width: 4),
                    Text(
                      '\$${NumberFormat.compact().format(deal.value)}',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const Spacer(),
                    Icon(Icons.schedule, size: 16, color: textSecondary),
                    const SizedBox(width: 4),
                    Text(
                      '${deal.daysInStage}d',
                      style: TextStyle(
                        fontSize: 14,
                        color: textSecondary,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                LinearProgressIndicator(
                  value: deal.probability / 100,
                  backgroundColor: textSecondary.withOpacity(0.1),
                  color: stage.color,
                  borderRadius: BorderRadius.circular(10),
                  minHeight: 6,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDealListItem(Deal deal, PipelineStage stage) {
    return Container(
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => _showDealDetails(deal, stage),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: stage.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(stage.icon, size: 20, color: stage.color),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        deal.title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: textPrimary,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        deal.contact,
                        style: TextStyle(
                          fontSize: 13,
                          color: textSecondary,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '\$${NumberFormat.compact().format(deal.value)}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: textPrimary,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(height: 2),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: stage.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        stage.name,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: stage.color,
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

  void _showDealDetails(Deal deal, PipelineStage stage) {
    setState(() {
      _selectedDeal = deal;
    });

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => _buildDealDetailsSheet(deal, stage),
    );
  }

  Widget _buildDealDetailsSheet(Deal deal, PipelineStage stage) {
    return Container(
      padding: const EdgeInsets.all(20),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.85,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        deal.title,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: stage.color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(stage.icon, size: 14, color: stage.color),
                            const SizedBox(width: 6),
                            Text(
                              stage.name,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: stage.color,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, size: 24),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Deal Value & Probability
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Deal Value',
                          style: TextStyle(
                            fontSize: 13,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '\$${NumberFormat.compact().format(deal.value)}',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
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
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: backgroundColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Probability',
                          style: TextStyle(
                            fontSize: 13,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${deal.probability}%',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: stage.color,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Contact Information
            _buildDetailSection('Contact Information', [
              _buildDetailItem(Icons.person, 'Contact', deal.contact),
              _buildDetailItem(Icons.email, 'Email', deal.email),
              _buildDetailItem(Icons.phone, 'Phone', deal.phone),
            ]),

            const SizedBox(height: 24),

            // Deal Information
            _buildDetailSection('Deal Information', [
              _buildDetailItem(
                Icons.calendar_today,
                'Days in Stage',
                '${deal.daysInStage} days',
              ),
              _buildDetailItem(Icons.notes, 'Notes', deal.notes),
              if (deal.closedDate != null)
                _buildDetailItem(
                  Icons.event_available,
                  'Closed Date',
                  DateFormat('MMM dd, yyyy').format(deal.closedDate!),
                ),
            ]),

            const SizedBox(height: 32),

            // Action Buttons
            Row(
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
                    child: const Text('Close'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _editDeal(deal),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: const Text('Edit Deal'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailSection(String title, List<Widget> children) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: primaryBlue),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: textSecondary,
                    fontFamily: 'Inter',
                  ),
                ),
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
            ),
          ),
        ],
      ),
    );
  }

  void _addNewDeal() {
    // Implement add new deal functionality
    _showSnackBar('Add new deal feature coming soon!');
  }

  void _addDealToStage(PipelineStage stage) {
    // Implement add deal to specific stage
    _showSnackBar('Add deal to ${stage.name} stage');
  }

  void _editDeal(Deal deal) {
    // Implement edit deal functionality
    _showSnackBar('Edit ${deal.title}');
  }

  void _showPipelineAnalysis() {
    // Show pipeline analysis
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Pipeline Analysis',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildAnalysisItem(
              'Total Pipeline Value',
              '\$${_calculateTotalValue()}',
            ),
            _buildAnalysisItem(
              'Average Deal Size',
              '\$${_calculateAverageDealSize()}',
            ),
            _buildAnalysisItem('Total Deals', '${_countTotalDeals()}'),
            _buildAnalysisItem(
              'Conversion Rate',
              '${_calculateConversionRate()}%',
            ),
            _buildAnalysisItem(
              'Average Time in Pipeline',
              '${_calculateAverageTime()} days',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Close',
              style: TextStyle(
                color: primaryBlue,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
          ),
        ],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  Widget _buildAnalysisItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: textSecondary,
              fontFamily: 'Inter',
            ),
          ),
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
      ),
    );
  }

  void _showSettings() {
    // Show pipeline settings
    _showSnackBar('Pipeline settings feature coming soon!');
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

  // Calculation methods
  String _calculateTotalValue() {
    final total = pipelineStages.fold(
      0,
      (sum, stage) => sum + _calculateStageValue(stage),
    );
    return NumberFormat.compact().format(total);
  }

  int _calculateStageValue(PipelineStage stage) {
    return stage.deals.fold(0, (sum, deal) => sum + deal.value);
  }

  String _calculateAverageDealSize() {
    final totalDeals = _countTotalDeals();
    if (totalDeals == 0) return '0';
    final totalValue = pipelineStages.fold(
      0,
      (sum, stage) => sum + _calculateStageValue(stage),
    );
    return NumberFormat.compact().format(totalValue ~/ totalDeals);
  }

  int _countTotalDeals() {
    return pipelineStages.fold(0, (sum, stage) => sum + stage.deals.length);
  }

  double _calculateConversionRate() {
    final wonDeals = pipelineStages
        .firstWhere((stage) => stage.name == 'Won')
        .deals
        .length;
    final lostDeals = pipelineStages
        .firstWhere((stage) => stage.name == 'Lost')
        .deals
        .length;
    final totalClosed = wonDeals + lostDeals;
    if (totalClosed == 0) return 0;
    return (wonDeals / totalClosed * 100).roundToDouble();
  }

  int _calculateAverageTime() {
    final totalDays = pipelineStages.fold(0, (sum, stage) {
      return sum +
          stage.deals.fold(0, (stageSum, deal) => stageSum + deal.daysInStage);
    });
    final totalDeals = _countTotalDeals();
    if (totalDeals == 0) return 0;
    return totalDays ~/ totalDeals;
  }
}

// Data Models
class PipelineStage {
  final String name;
  final Color color;
  final IconData icon;
  final List<Deal> deals;

  PipelineStage({
    required this.name,
    required this.color,
    required this.icon,
    required this.deals,
  });
}

class Deal {
  final String id;
  final String title;
  final int value;
  final int probability;
  final int daysInStage;
  final String contact;
  final String email;
  final String phone;
  final String notes;
  final DateTime? closedDate;

  Deal({
    required this.id,
    required this.title,
    required this.value,
    required this.probability,
    required this.daysInStage,
    required this.contact,
    required this.email,
    required this.phone,
    required this.notes,
    this.closedDate,
  });
}
