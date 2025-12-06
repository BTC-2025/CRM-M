import 'package:crm_app/presentation/screens/dashboard/edit_contact_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  // Color scheme (matching your CRM)
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  // Sample contacts data
  final List<Contact> contacts = [
    Contact(
      name: 'John Smith',
      company: 'Acme Corporation',
      email: 'john.smith@acme.com',
      phone: '+1 (555) 123-4567',
      status: 'Active',
      lastContact: '2 days ago',
      profileImage:
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
    ),
    Contact(
      name: 'Sarah Johnson',
      company: 'TechCorp Inc.',
      email: 'sarah.j@techcorp.com',
      phone: '+1 (555) 987-6543',
      status: 'Lead',
      lastContact: 'Today',
      profileImage:
          'https://images.unsplash.com/photo-1494790108755-2616b612b786?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
    ),
    Contact(
      name: 'Michael Chen',
      company: 'Global Solutions',
      email: 'michael.chen@global.com',
      phone: '+1 (555) 456-7890',
      status: 'Prospect',
      lastContact: '1 week ago',
      profileImage:
          'https://images.unsplash.com/photo-1506794778202-cad84cf45f1d?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
    ),
    Contact(
      name: 'Emily Rodriguez',
      company: 'Innovate LLC',
      email: 'emily.r@innovate.com',
      phone: '+1 (555) 234-5678',
      status: 'Active',
      lastContact: 'Yesterday',
      profileImage:
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
    ),
    Contact(
      name: 'David Kim',
      company: 'Future Tech',
      email: 'david.kim@futuretech.com',
      phone: '+1 (555) 876-5432',
      status: 'Inactive',
      lastContact: '3 months ago',
      profileImage:
          'https://images.unsplash.com/photo-1507591064344-4c6ce005-128?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
    ),
    Contact(
      name: 'Lisa Wang',
      company: 'Digital Solutions',
      email: 'lisa.wang@digital.com',
      phone: '+1 (555) 345-6789',
      status: 'Lead',
      lastContact: '5 days ago',
      profileImage:
          'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
    ),
    Contact(
      name: 'Robert Garcia',
      company: 'Enterprise Systems',
      email: 'robert.g@enterprise.com',
      phone: '+1 (555) 765-4321',
      status: 'Active',
      lastContact: '1 hour ago',
      profileImage:
          'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
    ),
    Contact(
      name: 'Maria Gonzalez',
      company: 'Cloud Services',
      email: 'maria.g@cloud.com',
      phone: '+1 (555) 654-3210',
      status: 'Prospect',
      lastContact: '2 weeks ago',
      profileImage:
          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&auto=format&fit=crop&w=200&q=80',
    ),
  ];

  String _searchQuery = '';
  String _selectedFilter = 'All';
  List<Contact> _filteredContacts = [];

  final List<String> _filterOptions = [
    'All',
    'Active',
    'Lead',
    'Prospect',
    'Inactive',
  ];

  @override
  void initState() {
    super.initState();
    _filteredContacts = contacts;
  }

  void _filterContacts() {
    setState(() {
      if (_searchQuery.isEmpty && _selectedFilter == 'All') {
        _filteredContacts = contacts;
      } else {
        _filteredContacts = contacts.where((contact) {
          final matchesSearch =
              contact.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              contact.company.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              ) ||
              contact.email.toLowerCase().contains(_searchQuery.toLowerCase());

          final matchesFilter =
              _selectedFilter == 'All' || contact.status == _selectedFilter;

          return matchesSearch && matchesFilter;
        }).toList();
      }
    });
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return Colors.green;
      case 'Lead':
        return primaryBlue;
      case 'Prospect':
        return Colors.orange;
      case 'Inactive':
        return Colors.grey;
      default:
        return textSecondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: CustomScrollView(
        slivers: [
          // App Bar with Search
          SliverAppBar(
            backgroundColor: cardColor,
            elevation: 0,
            pinned: true,
            floating: true,
            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(CupertinoIcons.back),
              color: textSecondary,
            ),
            title: Text(
              'Contacts',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  _showAddContactDialog(context);
                },
                icon: Icon(Icons.person_add_rounded, color: primaryBlue),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(140),
              child: Container(
                color: cardColor,
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  children: [
                    // Search Bar
                    Container(
                      height: 50,
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Row(
                        children: [
                          const SizedBox(width: 12),
                          Icon(
                            Icons.search_rounded,
                            color: textSecondary,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              onChanged: (value) {
                                _searchQuery = value;
                                _filterContacts();
                              },
                              decoration: InputDecoration(
                                hintText: 'Search contacts...',
                                hintStyle: TextStyle(
                                  color: textSecondary.withOpacity(0.7),
                                  fontSize: 14,
                                  fontFamily: 'Inter',
                                ),
                                border: InputBorder.none,
                              ),
                              style: TextStyle(
                                fontSize: 14,
                                color: textPrimary,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ),
                          if (_searchQuery.isNotEmpty)
                            IconButton(
                              onPressed: () {
                                _searchQuery = '';
                                _filterContacts();
                              },
                              icon: Icon(
                                Icons.close_rounded,
                                color: textSecondary,
                                size: 18,
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Filter Chips
                    SizedBox(
                      height: 40,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _filterOptions.length,
                        itemBuilder: (context, index) {
                          final filter = _filterOptions[index];
                          final isSelected = _selectedFilter == filter;

                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedFilter = filter;
                                _filterContacts();
                              });
                            },
                            child: Container(
                              margin: EdgeInsets.only(
                                left: index == 0 ? 0 : 8,
                                right: index == _filterOptions.length - 1
                                    ? 0
                                    : 8,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? primaryBlue
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isSelected
                                      ? primaryBlue
                                      : Colors.grey.shade300,
                                  width: 1,
                                ),
                              ),
                              child: Text(
                                filter,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: isSelected
                                      ? Colors.white
                                      : textPrimary,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Stats Summary
          SliverToBoxAdapter(
            child: Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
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
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildContactStat(
                    'Total',
                    contacts.length.toString(),
                    Icons.people_rounded,
                  ),
                  _buildContactStat(
                    'Active',
                    contacts
                        .where((c) => c.status == 'Active')
                        .length
                        .toString(),
                    Icons.check_circle_rounded,
                  ),
                  _buildContactStat(
                    'Leads',
                    contacts.where((c) => c.status == 'Lead').length.toString(),
                    Icons.trending_up_rounded,
                  ),
                  _buildContactStat('New', '12', Icons.person_add_rounded),
                ],
              ),
            ),
          ),

          // Contacts List Header
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${_filteredContacts.length} Contacts',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: textPrimary,
                      fontFamily: 'Inter',
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      _showSortDialog(context);
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: Size.zero,
                    ),
                    child: Row(
                      children: [
                        Text(
                          'Sort by: Name',
                          style: TextStyle(
                            fontSize: 12,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(width: 4),
                        Icon(
                          Icons.sort_rounded,
                          size: 16,
                          color: textSecondary,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Contacts List
          _filteredContacts.isEmpty
              ? SliverFillRemaining(
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.people_outline_rounded,
                          size: 60,
                          color: textSecondary.withOpacity(0.3),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No contacts found',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Try a different search or filter',
                          style: TextStyle(
                            fontSize: 14,
                            color: textSecondary.withOpacity(0.7),
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final contact = _filteredContacts[index];
                    return GestureDetector(
                      onTap: () {
                        _showContactDetails(contact);
                      },
                      child: Container(
                        margin: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                        decoration: BoxDecoration(
                          color: cardColor,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 6,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 24,
                            backgroundColor: primaryBlue.withOpacity(0.1),
                            backgroundImage: NetworkImage(contact.profileImage),
                          ),
                          title: Text(
                            contact.name,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: textPrimary,
                              fontFamily: 'Inter',
                            ),
                          ),
                          subtitle: Text(
                            contact.company,
                            style: TextStyle(
                              fontSize: 13,
                              color: textSecondary,
                              fontFamily: 'Inter',
                            ),
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: _getStatusColor(
                                    contact.status,
                                  ).withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  contact.status,
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: _getStatusColor(contact.status),
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Icon(
                                Icons.chevron_right_rounded,
                                color: textSecondary.withOpacity(0.5),
                                size: 20,
                              ),
                            ],
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                        ),
                      ),
                    );
                  }, childCount: _filteredContacts.length),
                ),
        ],
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddContactDialog(context);
        },
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: const Icon(Icons.add_rounded, size: 24),
      ),
    );
  }

  Widget _buildContactStat(String title, String value, IconData icon) {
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

  void _showAddContactDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // TITLE + ICON
              Row(
                children: [
                  CircleAvatar(
                    backgroundColor: primaryBlue.withOpacity(0.1),
                    radius: 22,
                    child: Icon(
                      Icons.person_add_alt_1_rounded,
                      color: primaryBlue,
                      size: 22,
                    ),
                  ),
                  const SizedBox(width: 14),
                  const Text(
                    "Add New Contact",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),

              // INPUT FIELDS
              _buildInputField("Full Name", Icons.person),
              const SizedBox(height: 16),
              _buildInputField("Company", Icons.business_rounded),
              const SizedBox(height: 16),
              _buildInputField("Email", Icons.email_rounded),
              const SizedBox(height: 16),
              _buildInputField("Phone", Icons.phone_rounded),

              const SizedBox(height: 28),

              // BUTTONS
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey.shade600,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 12,
                      ),
                    ),
                    child: const Text(
                      "Cancel",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: const Text("Contact added successfully 🎉"),
                          backgroundColor: primaryBlue,
                          behavior: SnackBarBehavior.floating,
                          margin: const EdgeInsets.all(16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryBlue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 28,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: const Text(
                      "Add Contact",
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputField(String label, IconData icon) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: primaryBlue),
        labelStyle: TextStyle(color: Colors.grey.shade600),
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: primaryBlue, width: 2),
        ),
      ),
    );
  }

  void _showSortDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Sort Contacts',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildSortOption('Name (A-Z)', true),
            _buildSortOption('Name (Z-A)', false),
            _buildSortOption('Company', false),
            _buildSortOption('Last Contact', false),
            _buildSortOption('Status', false),
          ],
        ),
      ),
    );
  }

  Widget _buildSortOption(String label, bool selected) {
    return ListTile(
      title: Text(
        label,
        style: TextStyle(
          color: selected ? primaryBlue : textPrimary,
          fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
        ),
      ),
      trailing: selected ? Icon(Icons.check_rounded, color: primaryBlue) : null,
      onTap: () {
        Navigator.pop(context);
      },
    );
  }

  void _showContactDetails(Contact contact) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(
                child: Container(
                  width: 60,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // ---------- Avatar + Name + Edit Button ----------
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: primaryBlue.withOpacity(0.1),
                    backgroundImage: NetworkImage(contact.profileImage),
                  ),
                  const SizedBox(width: 16),

                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                contact.name,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: textPrimary,
                                  fontFamily: 'Inter',
                                ),
                              ),
                            ),

                            // ✏️ EDIT ICON BUTTON
                            IconButton(
                              icon: const Icon(Icons.edit_rounded, size: 22),
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.pop(
                                  context,
                                ); // Close the bottom sheet
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        EditContactScreen(contact: contact),
                                  ),
                                ).then((result) {
                                  if (result != null) {
                                    if (result == 'deleted') {
                                      // Contact was deleted
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: const Text(
                                            'Contact deleted successfully',
                                          ),
                                          backgroundColor: primaryBlue,
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                      // Refresh contact list (in real app, you'd fetch from database/API)
                                      // _refreshContacts();
                                    } else if (result is Contact) {
                                      // Contact was updated
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: const Text(
                                            'Contact updated successfully',
                                          ),
                                          backgroundColor: Colors.green,
                                          behavior: SnackBarBehavior.floating,
                                        ),
                                      );
                                      // Update the contact in your list
                                      // _updateContact(result);
                                    }
                                  }
                                });
                              },
                            ),
                          ],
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
                              contact.company,
                              style: TextStyle(
                                fontSize: 14,
                                color: textSecondary,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor(
                              contact.status,
                            ).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            contact.status,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _getStatusColor(contact.status),
                              fontFamily: 'Inter',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              // ------------------------------------------
              const SizedBox(height: 24),
              Text(
                'Contact Information',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
              const SizedBox(height: 16),
              _buildDetailItem(Icons.email_rounded, 'Email', contact.email),
              _buildDetailItem(Icons.phone_rounded, 'Phone', contact.phone),
              _buildDetailItem(
                Icons.access_time_rounded,
                'Last Contact',
                contact.lastContact,
              ),

              const SizedBox(height: 24),

              // ---------- Bottom Action Buttons ----------
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.phone_rounded, size: 20),
                      label: const Text('Call'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey.shade100,
                        foregroundColor: textPrimary,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: Icon(
                        Icons.email_rounded,
                        size: 20,
                        color: textPrimary,
                      ),
                      label: const Text('Email'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String title, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: primaryBlue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: primaryBlue),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: textSecondary,
                    fontFamily: 'Inter',
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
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
}

// Contact Model
class Contact {
  final String name;
  final String company;
  final String email;
  final String phone;
  final String status;
  final String lastContact;
  final String profileImage;

  Contact({
    required this.name,
    required this.company,
    required this.email,
    required this.phone,
    required this.status,
    required this.lastContact,
    required this.profileImage,
  });
}
