import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddDealScreen extends StatefulWidget {
  const AddDealScreen({super.key});

  @override
  State<AddDealScreen> createState() => _AddDealScreenState();
}

class _AddDealScreenState extends State<AddDealScreen> {
  // Color scheme
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  // Form controllers
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _dealNameController = TextEditingController();
  final TextEditingController _companyNameController = TextEditingController();
  final TextEditingController _contactPersonController = TextEditingController();
  final TextEditingController _dealValueController = TextEditingController();
  final TextEditingController _probabilityController = TextEditingController();
  final TextEditingController _closeDateController = TextEditingController();
  final TextEditingController _expectedRevenueController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // Dropdown values
  String? _selectedStage;
  String? _selectedStatus;
  String? _selectedPriority;
  String? _selectedAssignedTo;
  String? _selectedSource;
  String? _selectedLead;

  // Options
  final List<String> _stageOptions = [
    'Lead',
    'Qualified',
    'Proposal',
    'Negotiation',
    'Closed Won',
    'Closed Lost',
  ];

  final List<String> _statusOptions = [
    'Active',
    'Hot',
    'Warm',
    'Cold',
    'On Hold',
    'Lost',
    'Won',
  ];

  final List<String> _priorityOptions = [
    'Low',
    'Medium',
    'High',
    'Critical',
  ];

  final List<String> _assignedOptions = [
    'Sarah Johnson',
    'Mike Chen',
    'Lisa Wang',
    'Robert Kim',
    'John Doe',
    'Emma Wilson',
  ];

  final List<String> _sourceOptions = [
    'Website',
    'Referral',
    'Trade Show',
    'Email Campaign',
    'Social Media',
    'Direct Call',
    'Partner',
    'Other',
  ];

  final List<String> _leadOptions = [
    'TechCorp Inc.',
    'Global Solutions',
    'Innovate LLC',
    'Acme Corporation',
    'MediCare Health',
    'RetailPlus Group',
    'EduTech Solutions',
    'StartupX Technologies',
  ];

  // Date picker
  DateTime? _selectedCloseDate;

  @override
  void dispose() {
    _dealNameController.dispose();
    _companyNameController.dispose();
    _contactPersonController.dispose();
    _dealValueController.dispose();
    _probabilityController.dispose();
    _closeDateController.dispose();
    _expectedRevenueController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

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
          'Add New Deal',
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
            onPressed: _saveDeal,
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
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Deal Information Card
              _buildSectionCard(
                title: 'Deal Information',
                icon: Icons.handshake,
                children: [
                  const SizedBox(height: 8),
                  _buildTextFormField(
                    controller: _dealNameController,
                    label: 'Deal Name *',
                    hintText: 'Enter deal name',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter deal name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  _buildDropdownFormField(
                    value: _selectedStage,
                    label: 'Stage *',
                    hintText: 'Select deal stage',
                    items: _stageOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedStage = value;
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select stage';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: _buildTextFormField(
                          controller: _dealValueController,
                          label: 'Deal Value *',
                          hintText: 'Enter amount',
                          prefixIcon: Icons.attach_money,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter deal value';
                            }
                            if (double.tryParse(value) == null) {
                              return 'Please enter a valid number';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildTextFormField(
                          controller: _probabilityController,
                          label: 'Probability (%)',
                          hintText: '0-100',
                          prefixIcon: Icons.percent,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value != null && value.isNotEmpty) {
                              final prob = int.tryParse(value);
                              if (prob == null || prob < 0 || prob > 100) {
                                return 'Enter 0-100';
                              }
                            }
                            return null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  _buildTextFormField(
                    controller: _closeDateController,
                    label: 'Expected Close Date *',
                    hintText: 'Select date',
                    prefixIcon: Icons.calendar_today,
                    readOnly: true,
                    onTap: () => _selectCloseDate(),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select close date';
                      }
                      return null;
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Company & Contact Card
              _buildSectionCard(
                title: 'Company & Contact',
                icon: Icons.business,
                children: [
                  const SizedBox(height: 8),
                  _buildDropdownFormField(
                    value: _selectedLead,
                    label: 'Company/Lead *',
                    hintText: 'Select company',
                    items: _leadOptions,
                    onChanged: (value) {
                      setState(() {
                        _selectedLead = value;
                        // Auto-fill company name if available
                        if (value != null) {
                          _companyNameController.text = value;
                        }
                      });
                    },
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please select company';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  _buildTextFormField(
                    controller: _companyNameController,
                    label: 'Company Name',
                    hintText: 'Enter company name',
                    prefixIcon: Icons.business_outlined,
                  ),
                  const SizedBox(height: 16),

                  _buildTextFormField(
                    controller: _contactPersonController,
                    label: 'Contact Person',
                    hintText: 'Enter contact person name',
                    prefixIcon: Icons.person_outline,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Deal Details Card
              _buildSectionCard(
                title: 'Deal Details',
                icon: Icons.insights,
                children: [
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _buildDropdownFormField(
                          value: _selectedStatus,
                          label: 'Status *',
                          hintText: 'Select status',
                          items: _statusOptions,
                          onChanged: (value) {
                            setState(() {
                              _selectedStatus = value;
                            });
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select status';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildDropdownFormField(
                          value: _selectedPriority,
                          label: 'Priority',
                          hintText: 'Select priority',
                          items: _priorityOptions,
                          onChanged: (value) {
                            setState(() {
                              _selectedPriority = value;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: _buildDropdownFormField(
                          value: _selectedAssignedTo,
                          label: 'Assigned To *',
                          hintText: 'Select team member',
                          items: _assignedOptions,
                          onChanged: (value) {
                            setState(() {
                              _selectedAssignedTo = value;
                            });
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please assign to a team member';
                            }
                            return null;
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _buildDropdownFormField(
                          value: _selectedSource,
                          label: 'Source',
                          hintText: 'Select source',
                          items: _sourceOptions,
                          onChanged: (value) {
                            setState(() {
                              _selectedSource = value;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  _buildTextFormField(
                    controller: _expectedRevenueController,
                    label: 'Expected Revenue',
                    hintText: 'Enter expected revenue',
                    prefixIcon: Icons.trending_up,
                    keyboardType: TextInputType.number,
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Additional Information Card
              _buildSectionCard(
                title: 'Additional Information',
                icon: Icons.note_add,
                children: [
                  const SizedBox(height: 8),
                  _buildTextFormField(
                    controller: _descriptionController,
                    label: 'Description',
                    hintText: 'Add deal description, notes, or requirements...',
                    maxLines: 4,
                    prefixIcon: Icons.description_outlined,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Deal Value Summary
              _buildValueSummaryCard(),

              const SizedBox(height: 24),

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
                      onPressed: _saveDeal,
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
                        'Save Deal',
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

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String label,
    required String hintText,
    IconData? prefixIcon,
    IconData? suffixIcon,
    TextInputType? keyboardType,
    int? maxLines = 1,
    bool readOnly = false,
    String? Function(String?)? validator,
    VoidCallback? onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        const SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          readOnly: readOnly,
          validator: validator,
          onTap: onTap,
          style: TextStyle(
            fontSize: 16,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(
              color: textSecondary.withOpacity(0.6),
              fontFamily: 'Inter',
            ),
            prefixIcon: prefixIcon != null
                ? Icon(
                    prefixIcon,
                    size: 20,
                    color: textSecondary.withOpacity(0.6),
                  )
                : null,
            suffixIcon: suffixIcon != null
                ? Icon(
                    suffixIcon,
                    size: 20,
                    color: textSecondary.withOpacity(0.6),
                  )
                : null,
            filled: true,
            fillColor: backgroundColor,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: primaryBlue.withOpacity(0.5),
                width: 1.5,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red, width: 1.5),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: maxLines == 1 ? 14 : 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdownFormField({
    required String? value,
    required String label,
    required String hintText,
    required List<String> items,
    required Function(String?) onChanged,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(12),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButtonFormField<String>(
              value: value,
              onChanged: onChanged,
              validator: validator,
              isExpanded: true,
              decoration: InputDecoration(
                hintText: hintText,
                hintStyle: TextStyle(
                  color: textSecondary.withOpacity(0.6),
                  fontFamily: 'Inter',
                ),
                filled: true,
                fillColor: backgroundColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: primaryBlue.withOpacity(0.5),
                    width: 1.5,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.red, width: 1),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.red, width: 1.5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 14,
                ),
              ),
              items: items.map((String item) {
                return DropdownMenuItem<String>(
                  value: item,
                  child: Text(
                    item,
                    style: TextStyle(
                      fontSize: 16,
                      color: textPrimary,
                      fontFamily: 'Inter',
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              icon: Icon(
                Icons.arrow_drop_down,
                color: textSecondary.withOpacity(0.6),
              ),
              style: TextStyle(
                fontSize: 16,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildValueSummaryCard() {
    double dealValue = double.tryParse(_dealValueController.text) ?? 0;
    int probability = int.tryParse(_probabilityController.text) ?? 0;
    double expectedRevenue = dealValue * probability / 100;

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
                    color: const Color(0xFF10B981).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(
                    Icons.calculate_outlined,
                    size: 18,
                    color: const Color(0xFF10B981),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Deal Value Summary',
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
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Deal Value',
                        style: TextStyle(
                          fontSize: 14,
                          color: textSecondary,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        dealValue > 0
                            ? '\$${NumberFormat.compact().format(dealValue)}'
                            : '\$0',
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
                Container(
                  width: 1,
                  height: 40,
                  color: Colors.grey.shade200,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Probability',
                        style: TextStyle(
                          fontSize: 14,
                          color: textSecondary,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$probability%',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: _getProbabilityColor(probability),
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: 1,
                  height: 40,
                  color: Colors.grey.shade200,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        'Expected Revenue',
                        style: TextStyle(
                          fontSize: 14,
                          color: textSecondary,
                          fontFamily: 'Inter',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '\$${NumberFormat.compact().format(expectedRevenue)}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: const Color(0xFF10B981),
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
    );
  }

  Color _getProbabilityColor(int probability) {
    if (probability >= 80) return const Color(0xFF10B981);
    if (probability >= 60) return const Color(0xFFF59E0B);
    if (probability >= 40) return const Color(0xFF3B82F6);
    return const Color(0xFF6B7280);
  }

  Future<void> _selectCloseDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365 * 2)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryBlue,
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: textPrimary,
            ),
            dialogBackgroundColor: Colors.white,
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _selectedCloseDate = picked;
        _closeDateController.text =
            DateFormat('MMMM dd, yyyy').format(picked);
      });
    }
  }

  void _saveDeal() {
    if (_formKey.currentState!.validate()) {
      // Form is valid, save the deal
      final dealData = {
        'dealName': _dealNameController.text,
        'stage': _selectedStage,
        'dealValue': double.tryParse(_dealValueController.text),
        'probability': int.tryParse(_probabilityController.text),
        'closeDate': _selectedCloseDate,
        'company': _selectedLead,
        'companyName': _companyNameController.text,
        'contactPerson': _contactPersonController.text,
        'status': _selectedStatus,
        'priority': _selectedPriority,
        'assignedTo': _selectedAssignedTo,
        'source': _selectedSource,
        'expectedRevenue': _expectedRevenueController.text.isNotEmpty
            ? double.tryParse(_expectedRevenueController.text)
            : null,
        'description': _descriptionController.text,
      };

      // Show success message
      _showSuccessDialog(dealData);
    }
  }

  void _showSuccessDialog(Map<String, dynamic> dealData) {
    double dealValue = dealData['dealValue'] ?? 0;
    int probability = dealData['probability'] ?? 0;
    double expectedRevenue = dealValue * probability / 100;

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
              'Deal Added Successfully!',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${dealData['dealName']} has been added to your deals.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Value: \$${NumberFormat.compact().format(dealValue)}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Expected Revenue: \$${NumberFormat.compact().format(expectedRevenue)}',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: const Color(0xFF10B981),
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Return to deals screen
            },
            child: Text(
              'Back to Deals',
              style: TextStyle(
                fontSize: 16,
                color: primaryBlue,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              // Reset form and stay on screen
              _formKey.currentState?.reset();
              _dealNameController.clear();
              _companyNameController.clear();
              _contactPersonController.clear();
              _dealValueController.clear();
              _probabilityController.clear();
              _closeDateController.clear();
              _expectedRevenueController.clear();
              _descriptionController.clear();
              setState(() {
                _selectedStage = null;
                _selectedStatus = null;
                _selectedPriority = null;
                _selectedAssignedTo = null;
                _selectedSource = null;
                _selectedLead = null;
                _selectedCloseDate = null;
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
              'Add Another Deal',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
          ),
        ],
      ),
    );
  }
}