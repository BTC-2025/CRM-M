import 'package:crm_app/presentation/screens/dashboard/add_task_screen.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  // Color scheme
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  // Filter state
  String _selectedFilter = 'All';
  final List<String> _filters = ['All', 'Today', 'Upcoming', 'Overdue', 'Completed'];
  
  // Sort state
  String _selectedSort = 'Due Date';
  final List<String> _sortOptions = ['Due Date', 'Priority', 'Created Date', 'Title'];

  // Task priorities
  final List<PriorityItem> priorities = [
    PriorityItem(name: 'High', color: const Color(0xFFEF4444), icon: Icons.flag),
    PriorityItem(name: 'Medium', color: const Color(0xFFF59E0B), icon: Icons.flag_outlined),
    PriorityItem(name: 'Low', color: const Color(0xFF10B981), icon: Icons.flag_outlined),
    // PriorityItem(name: 'None', color: textSecondary, icon: Icons.flag_outlined),
  ];

  // Sample tasks data
  final List<Task> tasks = [
    Task(
      id: '1',
      title: 'Follow up with TechCorp Inc.',
      description: 'Discuss proposal details and answer questions',
      priority: 'High',
      assignedTo: 'Sarah Johnson',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      status: TaskStatus.pending,
      category: 'Sales',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Task(
      id: '2',
      title: 'Prepare monthly sales report',
      description: 'Compile data and create presentation',
      priority: 'Medium',
      assignedTo: 'Mike Chen',
      dueDate: DateTime.now().add(const Duration(days: 3)),
      status: TaskStatus.inProgress,
      category: 'Reporting',
      createdAt: DateTime.now().subtract(const Duration(days: 5)),
    ),
    Task(
      id: '3',
      title: 'Send project proposal',
      description: 'Finalize and send proposal to client',
      priority: 'High',
      assignedTo: 'Lisa Wang',
      dueDate: DateTime.now(),
      status: TaskStatus.overdue,
      category: 'Proposals',
      createdAt: DateTime.now().subtract(const Duration(days: 7)),
    ),
    Task(
      id: '4',
      title: 'Update customer database',
      description: 'Add new contacts and update existing records',
      priority: 'Low',
      assignedTo: 'Robert Kim',
      dueDate: DateTime.now().add(const Duration(days: 7)),
      status: TaskStatus.pending,
      category: 'Admin',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Task(
      id: '5',
      title: 'Client meeting preparation',
      description: 'Prepare agenda and materials for client meeting',
      priority: 'Medium',
      assignedTo: 'Sarah Johnson',
      dueDate: DateTime.now().add(const Duration(days: 2)),
      status: TaskStatus.completed,
      category: 'Meetings',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Task(
      id: '6',
      title: 'Review marketing campaign',
      description: 'Analyze performance and suggest improvements',
      priority: 'High',
      assignedTo: 'Mike Chen',
      dueDate: DateTime.now().subtract(const Duration(days: 1)),
      status: TaskStatus.overdue,
      category: 'Marketing',
      createdAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
    Task(
      id: '7',
      title: 'Team sync meeting',
      description: 'Weekly team sync to discuss progress',
      priority: 'Medium',
      assignedTo: 'All Team',
      dueDate: DateTime.now().add(const Duration(days: 4)),
      status: TaskStatus.inProgress,
      category: 'Meetings',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Task(
      id: '8',
      title: 'Update project timeline',
      description: 'Revise project timeline based on latest updates',
      priority: 'Low',
      assignedTo: 'Robert Kim',
      dueDate: DateTime.now().add(const Duration(days: 5)),
      status: TaskStatus.pending,
      category: 'Projects',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
  ];

  final TextEditingController _searchController = TextEditingController();
  bool _showFilterPanel = false;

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
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      color: textPrimary,
                    ),
                    const SizedBox(width: 16),
                    // Title only - no icons
                    Expanded(
                      child: Text(
                        'Tasks',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: textPrimary,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ),
                    // Add Task Button
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: backgroundColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        onPressed: _addNewTask,
                        icon: Icon(
                          Icons.add,
                          color: textPrimary,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Search and Filters
              _buildSearchAndFilters(),

              // Filter Panel (if visible)
              if (_showFilterPanel) _buildFilterPanel(),

              // Tasks List
              _buildTasksList(),
              const SizedBox(height: 100), // Extra space for FAB
            ],
          ),
        ),
      ),

      // Floating Action Button for Add Task - positioned higher
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(bottom: 70), // Move up to avoid bottom nav
        child: FloatingActionButton(
          onPressed: _addNewTask,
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
                hintText: 'Search tasks...',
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
                          _selectedSort.split(' ')[0],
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

              // Add Task Button
              Expanded(
                flex: 2,
                child: GestureDetector(
                  onTap: _addNewTask,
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
                          'Add Task',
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
                    _selectedFilter = 'All';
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
            'Task Status',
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
                          color: isSelected ? primaryBlue : Colors.transparent,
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

          const SizedBox(height: 16),

          // Priority Filter
          Text(
            'Priority',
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
            children: priorities.map((priority) {
              return GestureDetector(
                onTap: () {
                  // Handle priority filter
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: priority.color.withOpacity(0.3),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        priority.icon,
                        size: 14,
                        color: priority.color,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        priority.name,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: priority.color,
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

  Widget _buildTasksList() {
    // Get filtered tasks
    List<Task> filteredTasks = tasks.where((task) {
      final searchText = _searchController.text.toLowerCase();
      final matchesSearch =
          searchText.isEmpty ||
          task.title.toLowerCase().contains(searchText) ||
          task.description.toLowerCase().contains(searchText) ||
          task.category.toLowerCase().contains(searchText) ||
          task.assignedTo.toLowerCase().contains(searchText);

      // Filter by status
      final now = DateTime.now();
      bool matchesFilter = false;
      switch (_selectedFilter) {
        case 'All':
          matchesFilter = true;
          break;
        case 'Today':
          matchesFilter = task.dueDate.day == now.day && 
                         task.dueDate.month == now.month && 
                         task.dueDate.year == now.year;
          break;
        case 'Upcoming':
          matchesFilter = task.dueDate.isAfter(now) && task.status != TaskStatus.completed;
          break;
        case 'Overdue':
          matchesFilter = task.dueDate.isBefore(now) && task.status != TaskStatus.completed;
          break;
        case 'Completed':
          matchesFilter = task.status == TaskStatus.completed;
          break;
        default:
          matchesFilter = true;
      }

      return matchesSearch && matchesFilter;
    }).toList();

    // Apply sorting
    filteredTasks = _sortTasks(filteredTasks);

    return Column(
      children: [
        // Tasks Count
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${filteredTasks.length} Tasks',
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
                  _selectedFilter,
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

        if (filteredTasks.isEmpty)
          Container(
            padding: const EdgeInsets.all(40),
            child: Column(
              children: [
                Icon(
                  Icons.task_alt_outlined,
                  size: 60,
                  color: textSecondary.withOpacity(0.3),
                ),
                const SizedBox(height: 16),
                Text(
                  'No tasks found',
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
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _addNewTask,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Create New Task',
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
            children: filteredTasks.map((task) {
              return _buildTaskCard(task);
            }).toList(),
          ),
        const SizedBox(height: 20),
      ],
    );
  }

  List<Task> _sortTasks(List<Task> tasksToSort) {
    switch (_selectedSort) {
      case 'Due Date':
        return List.from(tasksToSort)
          ..sort((a, b) => a.dueDate.compareTo(b.dueDate));
      case 'Priority':
        final priorityOrder = {'High': 3, 'Medium': 2, 'Low': 1, 'None': 0};
        return List.from(tasksToSort)
          ..sort((a, b) => priorityOrder[b.priority]!.compareTo(priorityOrder[a.priority]!));
      case 'Created Date':
        return List.from(tasksToSort)
          ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
      case 'Title':
        return List.from(tasksToSort)
          ..sort((a, b) => a.title.compareTo(b.title));
      default:
        return tasksToSort;
    }
  }

  Widget _buildTaskCard(Task task) {
    final priority = priorities.firstWhere((p) => p.name == task.priority);
    final isOverdue = task.dueDate.isBefore(DateTime.now()) && task.status != TaskStatus.completed;
    final isToday = task.dueDate.day == DateTime.now().day && 
                   task.dueDate.month == DateTime.now().month && 
                   task.dueDate.year == DateTime.now().year;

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
          onTap: () => _openTaskDetails(task),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Task Header
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Checkbox for completion
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          if (task.status == TaskStatus.completed) {
                            task.status = TaskStatus.pending;
                          } else {
                            task.status = TaskStatus.completed;
                          }
                        });
                      },
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: task.status == TaskStatus.completed 
                            ? primaryBlue.withOpacity(0.2) 
                            : backgroundColor,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: task.status == TaskStatus.completed 
                              ? primaryBlue 
                              : textSecondary.withOpacity(0.3),
                            width: 2,
                          ),
                        ),
                        child: task.status == TaskStatus.completed
                            ? Icon(
                                Icons.check,
                                size: 14,
                                color: primaryBlue,
                              )
                            : null,
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Task Info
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
                                      task.title,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: task.status == TaskStatus.completed
                                            ? textSecondary.withOpacity(0.6)
                                            : textPrimary,
                                        fontFamily: 'Inter',
                                        decoration: task.status == TaskStatus.completed
                                            ? TextDecoration.lineThrough
                                            : TextDecoration.none,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      task.description,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: textSecondary.withOpacity(0.8),
                                        fontFamily: 'Inter',
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              // Priority Badge
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: priority.color.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      priority.icon,
                                      size: 10,
                                      color: priority.color,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      task.priority,
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                        color: priority.color,
                                        fontFamily: 'Inter',
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          // Task Details
                          Row(
                            children: [
                              // Category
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
                                  task.category,
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: primaryBlue,
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'Inter',
                                  ),
                                ),
                              ),

                              const Spacer(),

                              // Due Date
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: isOverdue
                                      ? Colors.red.withOpacity(0.1)
                                      : isToday
                                          ? Colors.orange.withOpacity(0.1)
                                          : backgroundColor,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isOverdue
                                        ? Colors.red.withOpacity(0.3)
                                        : isToday
                                            ? Colors.orange.withOpacity(0.3)
                                            : textSecondary.withOpacity(0.1),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.calendar_today,
                                      size: 12,
                                      color: isOverdue
                                          ? Colors.red
                                          : isToday
                                              ? Colors.orange
                                              : textSecondary,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      _formatDate(task.dueDate),
                                      style: TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w500,
                                        color: isOverdue
                                            ? Colors.red
                                            : isToday
                                                ? Colors.orange
                                                : textSecondary,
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

                    // More Options Button
                    PopupMenuButton<String>(
                      onSelected: (value) => _handleTaskAction(value, task),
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
                                'Edit Task',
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
                          value: 'complete',
                          child: Row(
                            children: [
                              const Icon(
                                Icons.check_circle,
                                size: 18,
                                color: Color(0xFF6B7280),
                              ),
                              const SizedBox(width: 8),
                              Text(
                                task.status == TaskStatus.completed ? 'Mark as Incomplete' : 'Mark as Complete',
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

                // Task Footer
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
                          task.assignedTo,
                          style: TextStyle(
                            fontSize: 12,
                            color: textSecondary,
                            fontFamily: 'Inter',
                          ),
                        ),
                      ],
                    ),

                    // Status Badge
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: _getStatusColor(task.status).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _getStatusText(task.status),
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: _getStatusColor(task.status),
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

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final tomorrow = today.add(const Duration(days: 1));
    final yesterday = today.subtract(const Duration(days: 1));

    if (date.year == today.year && date.month == today.month && date.day == today.day) {
      return 'Today';
    } else if (date.year == tomorrow.year && date.month == tomorrow.month && date.day == tomorrow.day) {
      return 'Tomorrow';
    } else if (date.year == yesterday.year && date.month == yesterday.month && date.day == yesterday.day) {
      return 'Yesterday';
    } else {
      return DateFormat('MMM d, yyyy').format(date);
    }
  }

  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return Colors.orange;
      case TaskStatus.inProgress:
        return primaryBlue;
      case TaskStatus.completed:
        return const Color(0xFF10B981);
      case TaskStatus.overdue:
        return Colors.red;
    }
  }

  String _getStatusText(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return 'Pending';
      case TaskStatus.inProgress:
        return 'In Progress';
      case TaskStatus.completed:
        return 'Completed';
      case TaskStatus.overdue:
        return 'Overdue';
    }
  }

  void _addNewTask() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AddTaskScreen()),
    );
  }

  void _openTaskDetails(Task task) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => _buildTaskDetailsSheet(task),
    );
  }

  Widget _buildTaskDetailsSheet(Task task) {
    final priority = priorities.firstWhere((p) => p.name == task.priority);
    final isOverdue = task.dueDate.isBefore(DateTime.now()) && task.status != TaskStatus.completed;

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Task Details',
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

          const SizedBox(height: 20),

          // Task Title
          Text(
            task.title,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: textPrimary,
              fontFamily: 'Inter',
            ),
          ),

          const SizedBox(height: 16),

          // Status and Priority
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(task.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _getStatusText(task.status),
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: _getStatusColor(task.status),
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
                  color: priority.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(
                      priority.icon,
                      size: 12,
                      color: priority.color,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      task.priority,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: priority.color,
                        fontFamily: 'Inter',
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Description
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Description',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                  fontFamily: 'Inter',
                ),
              ),
              const SizedBox(height: 8),
              Text(
                task.description,
                style: TextStyle(
                  fontSize: 14,
                  color: textSecondary,
                  fontFamily: 'Inter',
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // Details Grid
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 3,
            children: [
              _buildDetailItem(
                Icons.person_outline,
                'Assigned To',
                task.assignedTo,
              ),
              _buildDetailItem(
                Icons.category_outlined,
                'Category',
                task.category,
              ),
              _buildDetailItem(
                Icons.calendar_today,
                'Due Date',
                _formatDate(task.dueDate),
                isImportant: isOverdue,
              ),
              _buildDetailItem(
                Icons.timelapse_outlined,
                'Created',
                DateFormat('MMM d, yyyy').format(task.createdAt),
              ),
            ],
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
                    'Close',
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
                  onPressed: () {
                    Navigator.pop(context);
                    // Edit task functionality
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryBlue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Edit Task',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      fontFamily: 'Inter',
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

  Widget _buildDetailItem(IconData icon, String label, String value, {bool isImportant = false}) {
    return Container(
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
            child: Icon(
              icon,
              size: 20,
              color: isImportant ? Colors.red : primaryBlue,
            ),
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
                    color: isImportant ? Colors.red : textPrimary,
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

  void _handleTaskAction(String action, Task task) {
    switch (action) {
      case 'edit':
        // Implement edit functionality
        break;
      case 'complete':
        setState(() {
          if (task.status == TaskStatus.completed) {
            task.status = TaskStatus.pending;
          } else {
            task.status = TaskStatus.completed;
          }
        });
        break;
      case 'assign':
        // Implement reassign functionality
        break;
      case 'delete':
        _showDeleteConfirmation(task);
        break;
    }
  }

  void _showDeleteConfirmation(Task task) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Delete Task',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: textPrimary,
            fontFamily: 'Inter',
          ),
        ),
        content: Text(
          'Are you sure you want to delete "${task.title}"? This action cannot be undone.',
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
              'Cancel',
              style: TextStyle(
                fontSize: 14,
                color: textSecondary,
                fontFamily: 'Inter',
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                tasks.removeWhere((t) => t.id == task.id);
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text(
              'Delete',
              style: TextStyle(
                fontSize: 14,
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

  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Sort By',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: textPrimary,
                fontFamily: 'Inter',
              ),
            ),
            const SizedBox(height: 20),
            ..._sortOptions.map((option) {
              return ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(
                  Icons.sort,
                  color: _selectedSort == option ? primaryBlue : textSecondary,
                ),
                title: Text(
                  option,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: _selectedSort == option 
                        ? FontWeight.w600 
                        : FontWeight.w400,
                    color: _selectedSort == option ? primaryBlue : textPrimary,
                    fontFamily: 'Inter',
                  ),
                ),
                trailing: _selectedSort == option
                    ? Icon(
                        Icons.check,
                        color: primaryBlue,
                      )
                    : null,
                onTap: () {
                  setState(() {
                    _selectedSort = option;
                  });
                  Navigator.pop(context);
                },
              );
            }),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

// Task model class
enum TaskStatus {
  pending,
  inProgress,
  completed,
  overdue,
}

class Task {
  final String id;
  final String title;
  final String description;
  final String priority;
  final String assignedTo;
  final DateTime dueDate;
  TaskStatus status;
  final String category;
  final DateTime createdAt;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.assignedTo,
    required this.dueDate,
    required this.status,
    required this.category,
    required this.createdAt,
  });
}

// Priority model class
class PriorityItem {
  final String name;
  final Color color;
  final IconData icon;

  PriorityItem({
    required this.name,
    required this.color,
    required this.icon,
  });
}