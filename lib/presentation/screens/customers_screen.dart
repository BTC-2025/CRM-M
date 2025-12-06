import 'package:crm_app/presentation/screens/add_customer_screen.dart';
import 'package:crm_app/presentation/screens/customer_activity_screen.dart';
import 'package:crm_app/presentation/screens/edit_customer_screen.dart';
import 'package:crm_app/presentation/screens/reassign_customer_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Customer Model - Define only once
class Customer {
  final String id;
  final String name;
  final String contactPerson;
  final String email;
  final String phone;
  final CustomerStatus status;
  final CustomerType type;
  final String assignedTo;
  final DateTime lastActivity;
  final int totalSpent;
  final int ordersCount;
  final DateTime joinDate;
  final String address;

  Customer({
    required this.id,
    required this.name,
    required this.contactPerson,
    required this.email,
    required this.phone,
    required this.status,
    required this.type,
    required this.assignedTo,
    required this.lastActivity,
    required this.totalSpent,
    required this.ordersCount,
    required this.joinDate,
    required this.address,
  });
}

enum CustomerStatus { active, inactive }

enum CustomerType { vip, regular }

extension CustomerStatusExtension on CustomerStatus {
  String get name {
    switch (this) {
      case CustomerStatus.active:
        return 'active';
      case CustomerStatus.inactive:
        return 'inactive';
    }
  }
}

extension CustomerTypeExtension on CustomerType {
  String get name {
    switch (this) {
      case CustomerType.vip:
        return 'vip';
      case CustomerType.regular:
        return 'regular';
    }
  }
}

class CustomersScreen extends StatefulWidget {
  const CustomersScreen({super.key});

  @override
  State<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends State<CustomersScreen> {
  // Color scheme
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  // Sample customers data
  final List<Customer> customers = [
    Customer(
      id: '1',
      name: 'TechCorp Inc.',
      contactPerson: 'John Smith',
      email: 'john@techcorp.com',
      phone: '+1 (555) 123-4567',
      status: CustomerStatus.active,
      type: CustomerType.vip,
      assignedTo: 'Sarah Johnson',
      lastActivity: DateTime.now().subtract(const Duration(days: 2)),
      totalSpent: 125000,
      ordersCount: 15,
      joinDate: DateTime.now().subtract(const Duration(days: 180)),
      address: '123 Tech Street, San Francisco, CA',
    ),
    Customer(
      id: '2',
      name: 'Global Solutions',
      contactPerson: 'Maria Garcia',
      email: 'maria@globalsolutions.com',
      phone: '+1 (555) 987-6543',
      status: CustomerStatus.active,
      type: CustomerType.regular,
      assignedTo: 'Mike Chen',
      lastActivity: DateTime.now().subtract(const Duration(days: 7)),
      totalSpent: 75000,
      ordersCount: 9,
      joinDate: DateTime.now().subtract(const Duration(days: 365)),
      address: '456 Business Ave, New York, NY',
    ),
    Customer(
      id: '3',
      name: 'Innovate LLC',
      contactPerson: 'David Wilson',
      email: 'david@innovate.com',
      phone: '+1 (555) 456-7890',
      status: CustomerStatus.inactive,
      type: CustomerType.regular,
      assignedTo: 'Lisa Wang',
      lastActivity: DateTime.now().subtract(const Duration(days: 90)),
      totalSpent: 25000,
      ordersCount: 4,
      joinDate: DateTime.now().subtract(const Duration(days: 540)),
      address: '789 Innovation Blvd, Austin, TX',
    ),
    Customer(
      id: '4',
      name: 'Digital Works',
      contactPerson: 'Emma Thompson',
      email: 'emma@digitalworks.com',
      phone: '+1 (555) 321-6547',
      status: CustomerStatus.active,
      type: CustomerType.vip,
      assignedTo: 'Robert Kim',
      lastActivity: DateTime.now().subtract(const Duration(hours: 12)),
      totalSpent: 200000,
      ordersCount: 22,
      joinDate: DateTime.now().subtract(const Duration(days: 270)),
      address: '101 Digital Lane, Seattle, WA',
    ),
    Customer(
      id: '5',
      name: 'Cloud Systems',
      contactPerson: 'James Miller',
      email: 'james@cloudsystems.com',
      phone: '+1 (555) 654-3210',
      status: CustomerStatus.active,
      type: CustomerType.regular,
      assignedTo: 'Sarah Johnson',
      lastActivity: DateTime.now().subtract(const Duration(days: 30)),
      totalSpent: 45000,
      ordersCount: 6,
      joinDate: DateTime.now().subtract(const Duration(days: 450)),
      address: '222 Cloud Drive, Denver, CO',
    ),
    Customer(
      id: '6',
      name: 'NextGen Tech',
      contactPerson: 'Sophia Davis',
      email: 'sophia@nextgen.com',
      phone: '+1 (555) 789-0123',
      status: CustomerStatus.active,
      type: CustomerType.vip,
      assignedTo: 'Mike Chen',
      lastActivity: DateTime.now().subtract(const Duration(hours: 2)),
      totalSpent: 300000,
      ordersCount: 28,
      joinDate: DateTime.now().subtract(const Duration(days: 90)),
      address: '333 Future Street, Boston, MA',
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  bool _showFilterPanel = false;
  CustomerStatus? _selectedStatusFilter;
  CustomerType? _selectedTypeFilter;
  String _sortBy = 'Recent Activity';

  // Sort options
  final List<String> _sortOptions = [
    'Recent Activity',
    'Total Spent',
    'Name A-Z',
    'Name Z-A',
    'Join Date',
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
                    const SizedBox(width: 16),
                    // Title only - no icons
                    Expanded(
                      child: Text(
                        'Customers',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                          fontFamily: 'Inter',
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

              // Customers List
              _buildCustomersList(),
              const SizedBox(height: 100), // Extra space for FAB
            ],
          ),
        ),
      ),

      // Floating Action Button for Add Customer - positioned higher
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 70), // Move up to avoid bottom nav
        child: FloatingActionButton(
          onPressed: _addNewCustomer,
          backgroundColor: primaryBlue,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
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
                hintText: 'Search customers...',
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
                        Icon(
                          Icons.sort,
                          size: 18,
                          color: textSecondary,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _sortBy.split(' ')[0],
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

              // Add Customer Button
              Expanded(
                flex: 2,
                child: GestureDetector(
                  onTap: _addNewCustomer,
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
                          'Add Customer',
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
                    _selectedTypeFilter = null;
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
            'Customer Status',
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
            children: CustomerStatus.values.map((status) {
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

          // Type Filter
          Text(
            'Customer Type',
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
            children: CustomerType.values.map((type) {
              final isSelected = _selectedTypeFilter == type;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedTypeFilter = isSelected ? null : type;
                  });
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? _getTypeColor(type).withOpacity(0.1)
                        : backgroundColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? _getTypeColor(type)
                          : Colors.transparent,
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _getTypeIcon(type),
                        size: 14,
                        color: isSelected ? _getTypeColor(type) : textSecondary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        type.name.toUpperCase(),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: isSelected
                              ? _getTypeColor(type)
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
        ],
      ),
    );
  }

  Widget _buildCustomersList() {
    // Get filtered customers first
    List<Customer> filteredCustomers = customers.where((customer) {
      final searchText = _searchController.text.toLowerCase();
      final matchesSearch =
          searchText.isEmpty ||
          customer.name.toLowerCase().contains(searchText) ||
          customer.contactPerson.toLowerCase().contains(searchText) ||
          customer.email.toLowerCase().contains(searchText);

      final matchesStatus =
          _selectedStatusFilter == null ||
          customer.status == _selectedStatusFilter;

      final matchesType =
          _selectedTypeFilter == null || customer.type == _selectedTypeFilter;

      return matchesSearch && matchesStatus && matchesType;
    }).toList();

    // Apply sorting
    filteredCustomers = _sortCustomers(filteredCustomers);

    return Column(
      children: [
        // Customers Count
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${filteredCustomers.length} Customers',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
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
                  _sortBy,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: primaryBlue,
                    fontFamily: 'Inter',
                  ),
                ),
              ),
            ],
          ),
        ),

        if (filteredCustomers.isEmpty)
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
                  'No customers found',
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
          Column(
            children: filteredCustomers.map((customer) {
              return _buildCustomerCard(customer);
            }).toList(),
          ),
        const SizedBox(height: 20),
      ],
    );
  }

  List<Customer> _sortCustomers(List<Customer> customersToSort) {
    switch (_sortBy) {
      case 'Recent Activity':
        return List.from(customersToSort)
          ..sort((a, b) => b.lastActivity.compareTo(a.lastActivity));
      case 'Total Spent':
        return List.from(customersToSort)
          ..sort((a, b) => b.totalSpent.compareTo(a.totalSpent));
      case 'Name A-Z':
        return List.from(customersToSort)
          ..sort((a, b) => a.name.compareTo(b.name));
      case 'Name Z-A':
        return List.from(customersToSort)
          ..sort((a, b) => b.name.compareTo(a.name));
      case 'Join Date':
        return List.from(customersToSort)
          ..sort((a, b) => b.joinDate.compareTo(a.joinDate));
      default:
        return customersToSort;
    }
  }

  Widget _buildCustomerCard(Customer customer) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
          onTap: () => _openCustomerDetails(customer),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Customer Header Row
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
                        child: Icon(
                          Icons.business,
                          size: 24,
                          color: primaryBlue,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Customer Info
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
                                      customer.name,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: textPrimary,
                                        fontFamily: 'Inter',
                                      ),
                                    ),

                                    const SizedBox(height: 2),

                                    Text(
                                      customer.contactPerson,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: textSecondary,
                                        fontFamily: 'Inter',
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Status & Type Badges
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _getStatusColor(
                                        customer.status,
                                      ).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      customer.status.name.toUpperCase(),
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: _getStatusColor(customer.status),
                                        fontFamily: 'Inter',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: _getTypeColor(
                                        customer.type,
                                      ).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          _getTypeIcon(customer.type),
                                          size: 10,
                                          color: _getTypeColor(customer.type),
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          customer.type.name.toUpperCase(),
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.w600,
                                            color: _getTypeColor(customer.type),
                                            fontFamily: 'Inter',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // Progress Indicator
                          Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: backgroundColor,
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  flex: customer.ordersCount,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [primaryBlue, accentColor],
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                      ),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                ),
                                Expanded(
                                  flex: 30 - customer.ordersCount,
                                  child: const SizedBox(),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 4),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${customer.ordersCount} Orders',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: textSecondary,
                                  fontFamily: 'Inter',
                                ),
                              ),
                              Text(
                                '\$${NumberFormat.compact().format(customer.totalSpent)}',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: primaryBlue,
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
                      onSelected: (value) =>
                          _handleCustomerAction(value, customer),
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
                                'Edit Customer',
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
                        PopupMenuItem(
                          value: 'activity',
                          child: Row(
                            children: [
                              const Icon(
                                Icons.timeline,
                                size: 18,
                                color: Color(0xFF6B7280),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'View Activity',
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

                // Customer Details Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Assigned To
                    Row(
                      children: [
                        Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: primaryBlue.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.person_outline,
                            size: 14,
                            color: primaryBlue,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          customer.assignedTo,
                          style: TextStyle(
                            fontSize: 12,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),

                    // Last Activity
                    Row(
                      children: [
                        Icon(
                          Icons.access_time,
                          size: 14,
                          color: textSecondary.withOpacity(0.6),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          _formatLastActivity(customer.lastActivity),
                          style: TextStyle(
                            fontSize: 12,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),

                    // Email Button
                    GestureDetector(
                      onTap: () => _sendEmail(customer),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: accentColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.email_outlined,
                              size: 12,
                              color: accentColor,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Email',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                                color: accentColor,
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
        ),
      ),
    );
  }

  Color _getStatusColor(CustomerStatus status) {
    switch (status) {
      case CustomerStatus.active:
        return const Color(0xFF10B981); // Green
      case CustomerStatus.inactive:
        return const Color(0xFF6B7280); // Gray
    }
  }

  Color _getTypeColor(CustomerType type) {
    switch (type) {
      case CustomerType.vip:
        return const Color(0xFF8B5CF6); // Purple
      case CustomerType.regular:
        return primaryBlue; // Blue
    }
  }

  IconData _getTypeIcon(CustomerType type) {
    switch (type) {
      case CustomerType.vip:
        return Icons.star;
      case CustomerType.regular:
        return Icons.person;
    }
  }

  String _formatLastActivity(DateTime date) {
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

  void _addNewCustomer() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddCustomerScreen()),
    );
  }

  void _openCustomerDetails(Customer customer) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CustomerDetailsScreen(customer: customer),
      ),
    );
  }

  void _handleCustomerAction(String action, Customer customer) {
    switch (action) {
      case 'edit':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EditCustomerScreen(
              customer: customer,
              onCustomerUpdated: (updatedCustomer) {
                setState(() {
                  final index = customers.indexWhere(
                    (c) => c.id == customer.id,
                  );
                  if (index != -1) {
                    customers[index] = updatedCustomer;
                  }
                });
              },
            ),
          ),
        );
        break;
      case 'assign':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ReassignCustomerScreen(
              customer: customer,
              onReassigned: (newAssignee) {
                setState(() {
                  final index = customers.indexWhere(
                    (c) => c.id == customer.id,
                  );
                  if (index != -1) {
                    customers[index] = Customer(
                      id: customer.id,
                      name: customer.name,
                      contactPerson: customer.contactPerson,
                      email: customer.email,
                      phone: customer.phone,
                      status: customer.status,
                      type: customer.type,
                      assignedTo: newAssignee,
                      lastActivity: DateTime.now(),
                      totalSpent: customer.totalSpent,
                      ordersCount: customer.ordersCount,
                      joinDate: customer.joinDate,
                      address: customer.address,
                    );
                  }
                });
              },
            ),
          ),
        );
        break;
      case 'activity':
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CustomerActivityScreen(customer: customer),
          ),
        );
        break;
      case 'delete':
        _showDeleteConfirmation(customer);
        break;
    }
  }

  void _sendEmail(Customer customer) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Send Email',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        content: Text(
          'Send email to ${customer.contactPerson} at ${customer.email}',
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
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Send',
              style: TextStyle(color: Colors.white, fontFamily: 'Inter'),
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(Customer customer) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Delete Customer',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        content: Text(
          'Are you sure you want to delete ${customer.name}? This action cannot be undone.',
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
              setState(() {
                customers.removeWhere((c) => c.id == customer.id);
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
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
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
              final isSelected = _sortBy == option;
              return ListTile(
                onTap: () {
                  setState(() {
                    _sortBy = option;
                  });
                  Navigator.pop(context);
                },
                leading: Icon(
                  isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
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

// Customer Details Screen
class CustomerDetailsScreen extends StatelessWidget {
  final Customer customer;

  const CustomerDetailsScreen({super.key, required this.customer});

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
          'Customer Details',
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
            // Customer Header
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
                              customer.name,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: textPrimary,
                                fontFamily: 'Inter',
                              ),
                            ),
                            Text(
                              customer.contactPerson,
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

                  // Status and Type
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getStatusColor(
                            customer.status,
                          ).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          customer.status.name.toUpperCase(),
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: _getStatusColor(customer.status),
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
                          color: _getTypeColor(customer.type).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              _getTypeIcon(customer.type),
                              size: 14,
                              color: _getTypeColor(customer.type),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              customer.type.name.toUpperCase(),
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: _getTypeColor(customer.type),
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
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
                  _buildDetailRow(Icons.email, 'Email', customer.email),
                  const Divider(),
                  _buildDetailRow(Icons.phone, 'Phone', customer.phone),
                  const Divider(),
                  _buildDetailRow(
                    Icons.person,
                    'Assigned To',
                    customer.assignedTo,
                  ),
                  const Divider(),
                  _buildDetailRow(
                    Icons.location_on,
                    'Address',
                    customer.address,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Customer Stats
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
                          'Total Spent',
                          style: TextStyle(
                            fontSize: 14,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '\$${NumberFormat.compact().format(customer.totalSpent)}',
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
                          'Orders',
                          style: TextStyle(
                            fontSize: 14,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          customer.ordersCount.toString(),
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
              ],
            ),

            const SizedBox(height: 20),

            // Join Date & Last Activity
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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Join Date',
                            style: TextStyle(
                              fontSize: 14,
                              color: textSecondary,
                              fontFamily: 'Inter',
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('MMM d, yyyy').format(customer.joinDate),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: textPrimary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Last Activity',
                            style: TextStyle(
                              fontSize: 14,
                              color: textSecondary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat(
                              'MMM d, yyyy',
                            ).format(customer.lastActivity),
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: textPrimary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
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

  Color _getStatusColor(CustomerStatus status) {
    switch (status) {
      case CustomerStatus.active:
        return const Color(0xFF10B981);
      case CustomerStatus.inactive:
        return const Color(0xFF6B7280);
    }
  }

  Color _getTypeColor(CustomerType type) {
    switch (type) {
      case CustomerType.vip:
        return const Color(0xFF8B5CF6);
      case CustomerType.regular:
        return const Color(0xFF0B47B0);
    }
  }

  IconData _getTypeIcon(CustomerType type) {
    switch (type) {
      case CustomerType.vip:
        return Icons.star;
      case CustomerType.regular:
        return Icons.person;
    }
  }
}