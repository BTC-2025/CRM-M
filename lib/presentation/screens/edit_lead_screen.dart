// lib/presentation/screens/edit_lead_screen.dart
import 'package:crm_app/presentation/screens/leads_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class EditLeadScreen extends StatefulWidget {
  final Lead lead;

  const EditLeadScreen({super.key, required this.lead});

  @override
  State<EditLeadScreen> createState() => _EditLeadScreenState();
}

class _EditLeadScreenState extends State<EditLeadScreen> {
  // Color scheme
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  // Form controllers
  late TextEditingController _nameController;
  late TextEditingController _companyController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _valueController;
  LeadStatus? _selectedStatus;
  String? _selectedStage;
  String? _selectedSource;
  DateTime? _selectedFollowUpDate;
  TimeOfDay? _selectedFollowUpTime;

  // Available options
  final List<String> _stages = [
    'New',
    'Qualified',
    'Contacted',
    'Proposal',
    'Negotiation',
    'Closed Won',
    'Closed Lost',
  ];

  final List<String> _sources = [
    'Website',
    'Referral',
    'Conference',
    'LinkedIn',
    'Email Campaign',
    'Partner',
    'Social Media',
    'Direct Call',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.lead.name);
    _companyController = TextEditingController(text: widget.lead.company);
    _emailController = TextEditingController(text: widget.lead.email);
    _phoneController = TextEditingController(text: widget.lead.phone);
    _valueController = TextEditingController(
      text: widget.lead.value.toString(),
    );
    _selectedStatus = widget.lead.status;
    _selectedStage = widget.lead.stage;
    _selectedSource = widget.lead.source;
    if (widget.lead.nextFollowUp != null) {
      _selectedFollowUpDate = widget.lead.nextFollowUp;
      _selectedFollowUpTime = TimeOfDay.fromDateTime(widget.lead.nextFollowUp!);
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _companyController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _valueController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
          color: textPrimary,
        ),
        title: Text(
          'Edit Lead',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        backgroundColor: cardColor,
        elevation: 0,
        centerTitle: false,
        actions: [
          TextButton(
            onPressed: _saveChanges,
            child: Text(
              'Update',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Lead Info Card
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
                          child: Icon(
                            Icons.person_outline,
                            size: 18,
                            color: primaryBlue,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Lead Information',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Name Field
                    _buildFormField(
                      label: 'Full Name',
                      controller: _nameController,
                      icon: Icons.person_outline,
                      isRequired: true,
                    ),

                    const SizedBox(height: 16),

                    // Company Field
                    _buildFormField(
                      label: 'Company',
                      controller: _companyController,
                      icon: Icons.business_outlined,
                      isRequired: true,
                    ),

                    const SizedBox(height: 16),

                    // Email Field
                    _buildFormField(
                      label: 'Email Address',
                      controller: _emailController,
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      isRequired: true,
                    ),

                    const SizedBox(height: 16),

                    // Phone Field
                    _buildFormField(
                      label: 'Phone Number',
                      controller: _phoneController,
                      icon: Icons.phone_outlined,
                      keyboardType: TextInputType.phone,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Lead Details Card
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
                          child: Icon(
                            Icons.timeline_outlined,
                            size: 18,
                            color: primaryBlue,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Lead Details',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: textPrimary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    // Lead Value
                    _buildFormField(
                      label: 'Lead Value (\$)',
                      controller: _valueController,
                      icon: Icons.attach_money_outlined,
                      keyboardType: TextInputType.number,
                      isRequired: true,
                    ),

                    const SizedBox(height: 16),

                    // Status Dropdown
                    _buildDropdownField(
                      label: 'Lead Status',
                      value: _selectedStatus, // Direct enum
                      icon: Icons.whatshot_outlined,
                      items: LeadStatus.values.map((status) {
                        return DropdownMenuItem<LeadStatus>(
                          value: status,
                          child: Text(status.name.toUpperCase()),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedStatus = value;
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    // Stage Dropdown
                    _buildDropdownField(
                      label: 'Pipeline Stage',
                      value: _selectedStage,
                      icon: Icons.timeline_outlined,
                      items: _stages.map((stage) {
                        return DropdownMenuItem(
                          value: stage,
                          child: Text(
                            stage,
                            style: TextStyle(
                              fontSize: 14,
                              color: textPrimary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedStage = value;
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    // Source Dropdown
                    _buildDropdownField(
                      label: 'Lead Source',
                      value: _selectedSource,
                      icon: Icons.source_outlined,
                      items: _sources.map((source) {
                        return DropdownMenuItem(
                          value: source,
                          child: Text(
                            source,
                            style: TextStyle(
                              fontSize: 14,
                              color: textPrimary,
                              fontFamily: 'Inter',
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          _selectedSource = value;
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    // Next Follow-up
                    GestureDetector(
                      onTap: _selectFollowUpDateTime,
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: textSecondary.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.calendar_today_outlined,
                              size: 20,
                              color: textSecondary,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Next Follow-up',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: textSecondary,
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    _selectedFollowUpDate != null
                                        ? DateFormat(
                                            'MMM d, yyyy h:mm a',
                                          ).format(
                                            DateTime(
                                              _selectedFollowUpDate!.year,
                                              _selectedFollowUpDate!.month,
                                              _selectedFollowUpDate!.day,
                                              _selectedFollowUpTime?.hour ?? 0,
                                              _selectedFollowUpTime?.minute ??
                                                  0,
                                            ),
                                          )
                                        : 'Select date and time',
                                    style: TextStyle(
                                      fontSize: 14,
                                      color: _selectedFollowUpDate != null
                                          ? textPrimary
                                          : textSecondary.withOpacity(0.6),
                                      fontFamily: 'Inter',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (_selectedFollowUpDate != null)
                              IconButton(
                                onPressed: () {
                                  setState(() {
                                    _selectedFollowUpDate = null;
                                    _selectedFollowUpTime = null;
                                  });
                                },
                                icon: Icon(
                                  Icons.clear,
                                  size: 18,
                                  color: textSecondary,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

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
                    onPressed: _saveChanges,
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
                      'Save Changes',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildFormField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    bool isRequired = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
            if (isRequired)
              Text(
                ' *',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.red,
                  fontFamily: 'Inter',
                ),
              ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TextField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              prefixIcon: Icon(icon, size: 20, color: textSecondary),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
            style: TextStyle(
              fontSize: 14,
              color: textPrimary,
              fontFamily: 'Inter',
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownField<T>({
    required String label,
    required T? value,
    required IconData icon,
    required List<DropdownMenuItem<T>> items,
    required Function(T?) onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: textSecondary,
            fontFamily: 'Inter',
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: DropdownButtonFormField<T>(
              value: value,
              items: items,
              onChanged: onChanged,
              decoration: InputDecoration(
                prefixIcon: Icon(icon, size: 20, color: textSecondary),
                border: InputBorder.none,
              ),
              style: TextStyle(
                fontSize: 14,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
              dropdownColor: cardColor,
              borderRadius: BorderRadius.circular(12),
              icon: Icon(Icons.arrow_drop_down, color: textSecondary),
              isExpanded: true,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatusOption(LeadStatus status) {
    final Color statusColor = _getStatusColor(status);
    return DropdownMenuItem(
      value: status,
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: statusColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8),
          Text(
            status.name.toUpperCase(),
            style: TextStyle(
              fontSize: 14,
              color: textPrimary,
              fontFamily: 'Inter',
            ),
          ),
        ],
      ),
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

  Future<void> _selectFollowUpDateTime() async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedFollowUpDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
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

    if (pickedDate != null) {
      final TimeOfDay? pickedTime = await showTimePicker(
        context: context,
        initialTime: _selectedFollowUpTime ?? TimeOfDay.now(),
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

      if (pickedTime != null) {
        setState(() {
          _selectedFollowUpDate = pickedDate;
          _selectedFollowUpTime = pickedTime;
        });
      }
    }
  }

  void _saveChanges() {
    // Validate required fields
    if (_nameController.text.isEmpty ||
        _companyController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _valueController.text.isEmpty ||
        _selectedStatus == null ||
        _selectedStage == null ||
        _selectedSource == null) {
      _showErrorDialog('Please fill in all required fields');
      return;
    }

    // Validate email format
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(_emailController.text)) {
      _showErrorDialog('Please enter a valid email address');
      return;
    }

    // Validate value is a number
    final value = int.tryParse(_valueController.text);
    if (value == null) {
      _showErrorDialog('Please enter a valid number for lead value');
      return;
    }

    // Create updated lead
    final updatedLead = Lead(
      id: widget.lead.id,
      name: _nameController.text,
      company: _companyController.text,
      email: _emailController.text,
      phone: _phoneController.text,
      status: _selectedStatus!,
      assignedTo: widget.lead.assignedTo, // Keep same assigned person
      nextFollowUp:
          _selectedFollowUpDate != null && _selectedFollowUpTime != null
          ? DateTime(
              _selectedFollowUpDate!.year,
              _selectedFollowUpDate!.month,
              _selectedFollowUpDate!.day,
              _selectedFollowUpTime!.hour,
              _selectedFollowUpTime!.minute,
            )
          : null,
      stage: _selectedStage!,
      value: value,
      source: _selectedSource!,
      createdAt: widget.lead.createdAt,
    );

    // Show success dialog
    _showSuccessDialog(updatedLead);
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.error_outline, size: 32, color: Colors.red),
            ),
            const SizedBox(height: 16),
            Text(
              'Validation Error',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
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

  void _showSuccessDialog(Lead updatedLead) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                size: 40,
                color: Color(0xFF10B981),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Lead Updated!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${updatedLead.name} has been successfully updated.',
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
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context, updatedLead); // Return with updated lead
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryBlue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Text(
              'Done',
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
