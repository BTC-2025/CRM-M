import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  // Color scheme
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);
  final Color borderColor = const Color(0xFFE5E7EB);

  // Form controllers
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _dueDateController = TextEditingController();
  final TextEditingController _assignToController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();

  // Form state
  String _selectedPriority = 'Medium';
  String _selectedStatus = 'Pending';
  DateTime? _selectedDueDate;
  TimeOfDay? _selectedDueTime;

  // Priority options
  final List<Map<String, dynamic>> _priorityOptions = [
    {
      'value': 'High',
      'label': 'High Priority',
      'color': const Color(0xFFEF4444),
      'icon': Icons.flag
    },
    {
      'value': 'Medium',
      'label': 'Medium Priority',
      'color': const Color(0xFFF59E0B),
      'icon': Icons.flag_outlined
    },
    {
      'value': 'Low',
      'label': 'Low Priority',
      'color': const Color(0xFF10B981),
      'icon': Icons.flag_outlined
    },
    {
      'value': 'None',
      'label': 'No Priority',
      'color': const Color(0xFF6B7280),
      'icon': Icons.flag_outlined
    },
  ];

  // Status options
  final List<Map<String, dynamic>> _statusOptions = [
    {
      'value': 'Pending',
      'label': 'Pending',
      'color': Colors.orange,
    },
    {
      'value': 'In Progress',
      'label': 'In Progress',
      'color': Color(0xFF0B47B0),
    },
    {
      'value': 'Completed',
      'label': 'Completed',
      'color': const Color(0xFF10B981),
    },
  ];

  // Category options
  final List<String> _categoryOptions = [
    'Sales',
    'Marketing',
    'Development',
    'Design',
    'Support',
    'Administration',
    'Meetings',
    'Reporting',
    'Projects',
    'Other'
  ];

  // Team members for assignment
  final List<Map<String, dynamic>> _teamMembers = [
    {'id': '1', 'name': 'Sarah Johnson', 'role': 'Sales Manager'},
    {'id': '2', 'name': 'Mike Chen', 'role': 'Marketing Lead'},
    {'id': '3', 'name': 'Lisa Wang', 'role': 'Developer'},
    {'id': '4', 'name': 'Robert Kim', 'role': 'Designer'},
    {'id': '5', 'name': 'Alex Turner', 'role': 'Support Specialist'},
    {'id': '6', 'name': 'Emma Wilson', 'role': 'Project Manager'},
    {'id': '7', 'name': 'David Lee', 'role': 'Analyst'},
    {'id': '8', 'name': 'All Team', 'role': 'Team'},
  ];

  @override
  void initState() {
    super.initState();
    // Set initial date to tomorrow
    _selectedDueDate = DateTime.now().add(const Duration(days: 1));
    _selectedDueTime = TimeOfDay.now();
    _updateDueDateController();
  }

  void _updateDueDateController() {
    if (_selectedDueDate != null) {
      String dateStr = DateFormat('MMM dd, yyyy').format(_selectedDueDate!);
      String timeStr = _selectedDueTime != null
          ? '${_selectedDueTime!.hour.toString().padLeft(2, '0')}:${_selectedDueTime!.minute.toString().padLeft(2, '0')}'
          : '';
      _dueDateController.text = '$dateStr ${timeStr.isNotEmpty ? 'at $timeStr' : ''}';
    }
  }

  Future<void> _selectDueDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryBlue,
              onPrimary: Colors.white,
              surface: cardColor,
              onSurface: textPrimary,
            ),
            dialogBackgroundColor: cardColor,
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDueDate) {
      setState(() {
        _selectedDueDate = picked;
        _updateDueDateController();
      });
    }
  }

  Future<void> _selectDueTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedDueTime ?? TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: primaryBlue,
              onPrimary: Colors.white,
              surface: cardColor,
              onSurface: textPrimary,
            ),
            dialogBackgroundColor: cardColor,
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDueTime) {
      setState(() {
        _selectedDueTime = picked;
        _updateDueDateController();
      });
    }
  }

  void _showCategorySelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => _buildCategorySheet(),
    );
  }

  Widget _buildCategorySheet() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Select Category',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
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
          TextField(
            decoration: InputDecoration(
              hintText: 'Search categories...',
              hintStyle: TextStyle(color: textSecondary.withOpacity(0.6)),
              prefixIcon: Icon(Icons.search, color: textSecondary.withOpacity(0.6)),
              filled: true,
              fillColor: backgroundColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: borderColor),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _categoryOptions.length,
              itemBuilder: (context, index) {
                final category = _categoryOptions[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: primaryBlue.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      _getCategoryIcon(category),
                      size: 20,
                      color: primaryBlue,
                    ),
                  ),
                  title: Text(
                    category,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: textPrimary,
                      fontFamily: 'Inter',
                    ),
                  ),
                  trailing: _categoryController.text == category
                      ? Icon(Icons.check, color: primaryBlue)
                      : null,
                  onTap: () {
                    setState(() {
                      _categoryController.text = category;
                    });
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // Add new category functionality
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: backgroundColor,
                foregroundColor: textSecondary,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: borderColor),
                ),
              ),
              child: Text(
                'Add New Category',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Inter',
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'sales':
        return Icons.shopping_cart;
      case 'marketing':
        return Icons.campaign;
      case 'development':
        return Icons.code;
      case 'design':
        return Icons.design_services;
      case 'support':
        return Icons.support_agent;
      case 'administration':
        return Icons.admin_panel_settings;
      case 'meetings':
        return Icons.meeting_room;
      case 'reporting':
        return Icons.assessment;
      case 'projects':
        return Icons.work;
      default:
        return Icons.category;
    }
  }

  void _showTeamMemberSelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => _buildTeamMemberSheet(),
    );
  }

  Widget _buildTeamMemberSheet() {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Assign To',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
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
          TextField(
            decoration: InputDecoration(
              hintText: 'Search team members...',
              hintStyle: TextStyle(color: textSecondary.withOpacity(0.6)),
              prefixIcon: Icon(Icons.search, color: textSecondary.withOpacity(0.6)),
              filled: true,
              fillColor: backgroundColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: borderColor),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: borderColor),
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: _teamMembers.length,
              itemBuilder: (context, index) {
                final member = _teamMembers[index];
                return ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: primaryBlue.withOpacity(0.1),
                    child: Text(
                      member['name'].toString().substring(0, 1),
                      style: TextStyle(
                        color: primaryBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  title: Text(
                    member['name'],
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: textPrimary,
                      fontFamily: 'Inter',
                    ),
                  ),
                  subtitle: Text(
                    member['role'],
                    style: TextStyle(
                      fontSize: 14,
                      color: textSecondary,
                      fontFamily: 'Inter',
                    ),
                  ),
                  trailing: _assignToController.text == member['name']
                      ? Icon(Icons.check, color: primaryBlue)
                      : null,
                  onTap: () {
                    setState(() {
                      _assignToController.text = member['name'];
                    });
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  void _saveTask() {
    // Validate form
    if (_titleController.text.isEmpty) {
      _showErrorDialog('Title is required');
      return;
    }

    if (_descriptionController.text.isEmpty) {
      _showErrorDialog('Description is required');
      return;
    }

    if (_selectedDueDate == null) {
      _showErrorDialog('Due date is required');
      return;
    }

    if (_assignToController.text.isEmpty) {
      _showErrorDialog('Please assign the task to someone');
      return;
    }

    // Here you would typically save to database/API
    // For now, just navigate back
    Navigator.pop(context, {
      'title': _titleController.text,
      'description': _descriptionController.text,
      'priority': _selectedPriority,
      'status': _selectedStatus,
      'dueDate': _selectedDueDate,
      'dueTime': _selectedDueTime,
      'assignedTo': _assignToController.text,
      'category': _categoryController.text,
      'createdAt': DateTime.now(),
    });
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Validation Error',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        content: Text(
          message,
          style: TextStyle(
            fontSize: 14,
            color: textSecondary,
            fontFamily: 'Inter',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'OK',
              style: TextStyle(
                fontSize: 14,
                color: primaryBlue,
                fontWeight: FontWeight.w600,
                fontFamily: 'Inter',
              ),
            ),
          ),
        ],
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // App Bar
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
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close),
                      color: textPrimary,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'Create New Task',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _saveTask,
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
              ),

              // Form Content
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Task Title
                    _buildFormField(
                      'Task Title',
                      'Enter task title',
                      _titleController,
                      icon: Icons.title,
                    ),
                    const SizedBox(height: 20),

                    // Description
                    _buildFormField(
                      'Description',
                      'Enter task description',
                      _descriptionController,
                      maxLines: 4,
                      icon: Icons.description,
                    ),
                    const SizedBox(height: 20),

                    // Due Date & Time
                    Text(
                      'Due Date & Time',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: textPrimary,
                        fontFamily: 'Inter',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _selectDueDate(context),
                            child: AbsorbPointer(
                              child: TextField(
                                controller: _dueDateController,
                                decoration: InputDecoration(
                                  hintText: 'Select date',
                                  hintStyle: TextStyle(
                                    color: textSecondary.withOpacity(0.6),
                                  ),
                                  prefixIcon: Icon(
                                    Icons.calendar_today,
                                    color: textSecondary.withOpacity(0.6),
                                  ),
                                  filled: true,
                                  fillColor: backgroundColor,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(color: borderColor),
                                  ),
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide(color: borderColor),
                                  ),
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 14,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: () => _selectDueTime(context),
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: backgroundColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: borderColor),
                            ),
                            child: const Icon(
                              Icons.access_time,
                              color: Color(0xFF6B7280),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Assign To
                    _buildFormField(
                      'Assign To',
                      'Select team member',
                      _assignToController,
                      icon: Icons.person_outline,
                      onTap: () => _showTeamMemberSelection(context),
                    ),
                    const SizedBox(height: 20),

                    // Category
                    _buildFormField(
                      'Category',
                      'Select category',
                      _categoryController,
                      icon: Icons.category_outlined,
                      onTap: () => _showCategorySelection(context),
                    ),
                    const SizedBox(height: 20),

                    // Priority Selection
                    _buildSectionTitle('Priority'),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _priorityOptions.map((priority) {
                        final isSelected = _selectedPriority == priority['value'];
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedPriority = priority['value'];
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? priority['color'].withOpacity(0.1)
                                  : backgroundColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? priority['color']
                                    : borderColor,
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  priority['icon'],
                                  size: 16,
                                  color: priority['color'],
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  priority['label'],
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: isSelected
                                        ? FontWeight.w600
                                        : FontWeight.w500,
                                    color: priority['color'],
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    // Status Selection
                    _buildSectionTitle('Status'),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: _statusOptions.map((status) {
                        final isSelected = _selectedStatus == status['value'];
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedStatus = status['value'];
                            });
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? status['color'].withOpacity(0.1)
                                  : backgroundColor,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isSelected
                                    ? status['color']
                                    : borderColor,
                                width: isSelected ? 2 : 1,
                              ),
                            ),
                            child: Text(
                              status['label'],
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: status['color'],
                                fontFamily: 'Inter',
                              ),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 40),

                    // Save Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _saveTask,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryBlue,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 32,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'Create Task',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: textPrimary,
        fontFamily: 'Inter',
      ),
    );
  }

  Widget _buildFormField(
    String label,
    String hint,
    TextEditingController controller, {
    IconData? icon,
    int maxLines = 1,
    VoidCallback? onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: AbsorbPointer(
            absorbing: onTap != null,
            child: TextField(
              controller: controller,
              maxLines: maxLines,
              minLines: maxLines == 1 ? 1 : 3,
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: TextStyle(
                  color: textSecondary.withOpacity(0.6),
                ),
                prefixIcon: icon != null
                    ? Icon(icon, color: textSecondary.withOpacity(0.6))
                    : null,
                suffixIcon: onTap != null
                    ? const Icon(
                        Icons.arrow_drop_down,
                        color: Color(0xFF6B7280),
                      )
                    : null,
                filled: true,
                fillColor: backgroundColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: borderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: borderColor),
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: maxLines == 1 ? 14 : 16,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _dueDateController.dispose();
    _assignToController.dispose();
    _categoryController.dispose();
    super.dispose();
  }
}