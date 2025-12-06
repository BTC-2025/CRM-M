
import 'package:flutter/material.dart';

class AIAssistantScreen extends StatefulWidget {
  const AIAssistantScreen({super.key});

  @override
  State<AIAssistantScreen> createState() => _AIAssistantScreenState();
}

class _AIAssistantScreenState extends State<AIAssistantScreen> {
  final Color primaryBlue = const Color(0xFF0B47B0);
  final Color primaryDarkBlue = const Color(0xFF011096);
  final Color accentColor = const Color(0xFF4FC3F7);
  final Color backgroundColor = const Color(0xFFF8FAFD);
  final Color cardColor = Colors.white;
  final Color textPrimary = const Color(0xFF1F2937);
  final Color textSecondary = const Color(0xFF6B7280);

  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<ChatMessage> _messages = [
    ChatMessage(
      text:
          "Hi John! I'm your CRM AI Assistant. I can help you with leads, deals, tasks, reports, and more. Just ask me anything!",
      isUser: false,
      time: DateTime.now().subtract(const Duration(minutes: 2)),
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;

    setState(() {
      _messages.add(
        ChatMessage(
          text: _controller.text.trim(),
          isUser: true,
          time: DateTime.now(),
        ),
      );
      _controller.clear();

      // Simulate AI response
      Future.delayed(const Duration(seconds: 1), () {
        setState(() {
          _messages.add(
            ChatMessage(
              text: _getAIResponse(_messages.last.text),
              isUser: false,
              time: DateTime.now(),
            ),
          );
        });
        _scrollToBottom();
      });
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  String _getAIResponse(String userInput) {
    final lower = userInput.toLowerCase();
    if (lower.contains('lead') || lower.contains('leads')) {
      return "You currently have 42 new leads, 28 in progress, and 16 converted this month. Would you like me to show you the top 5 hot leads or create a follow-up task?";
    } else if (lower.contains('deal') || lower.contains('pipeline')) {
      return "Your pipeline value is currently \$284,500. The biggest deal is with TechCorp Inc. (\$85,000) in Negotiation stage. Want to see the full funnel?";
    } else if (lower.contains('task') || lower.contains('today')) {
      return "You have 3 follow-ups today:\n• Call – 10:30 AM (Pending)\n• Meeting with TechCorp – 2:00 PM\n• Email – 4:45 PM (Completed)\nShall I reschedule any?";
    } else if (lower.contains('report') || lower.contains('sales')) {
      return "This month's sales: \$72,000 (June)\nYear-to-date revenue: \$336,000\nYou’re up 18% from last month! Want a detailed PDF report?";
    } else {
      return "I can help you with leads, deals, tasks, reports, calendar events, and more. Try asking:\n• \"Show me today's tasks\"\n• \"How many new leads?\"\n• \"What's my pipeline value?\"";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'AI Assistant',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.lightbulb_outline_rounded),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Tip: Ask me about leads, deals, tasks, or reports!',
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Chat Messages
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return ChatBubble(message: msg);
              },
            ),
          ),

          // Suggested Quick Actions
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: primaryBlue.withOpacity(0.05),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _quickChip("Today's tasks", Icons.task_alt_rounded),
                  const SizedBox(width: 8),
                  _quickChip("Pipeline value", Icons.account_tree_rounded),
                  const SizedBox(width: 8),
                  _quickChip("New leads", Icons.person_add),
                  const SizedBox(width: 8),
                  _quickChip("Sales report", Icons.bar_chart_rounded),
                ],
              ),
            ),
          ),

          // Input Field
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cardColor,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    decoration: InputDecoration(
                      hintText: 'Ask me anything...',
                      hintStyle: TextStyle(color: textSecondary),
                      filled: true,
                      fillColor: backgroundColor,
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 16,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(Icons.mic_rounded, color: primaryBlue),
                        onPressed: () {
                          // Voice input can be added later
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Voice input coming soon!'),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                FloatingActionButton(
                  mini: true,
                  backgroundColor: primaryBlue,
                  onPressed: _sendMessage,
                  child: const Icon(Icons.send_rounded, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _quickChip(String label, IconData icon) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _messages.add(
            ChatMessage(text: label, isUser: true, time: DateTime.now()),
          );
          Future.delayed(const Duration(milliseconds: 800), () {
            setState(() {
              _messages.add(
                ChatMessage(
                  text: _getAIResponse(label),
                  isUser: false,
                  time: DateTime.now(),
                ),
              );
            });
            _scrollToBottom();
          });
        });
        _scrollToBottom();
      },
      child: Chip(
        avatar: Icon(icon, size: 16, color: primaryBlue),
        label: Text(label, style: const TextStyle(fontSize: 13)),
        backgroundColor: primaryBlue.withOpacity(0.1),
        side: BorderSide(color: primaryBlue.withOpacity(0.3)),
      ),
    );
  }
}

class ChatMessage {
  final String text;
  final bool isUser;
  final DateTime time;

  ChatMessage({required this.text, required this.isUser, required this.time});
}

class ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatBubble({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isUser ? const Color(0xFF0B47B0) : Colors.grey.shade100,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: isUser
                ? const Radius.circular(16)
                : const Radius.circular(4),
            bottomRight: isUser
                ? const Radius.circular(4)
                : const Radius.circular(16),
          ),
        ),
        child: Text(
          message.text,
          style: TextStyle(
            color: isUser ? Colors.white : const Color(0xFF1F2937),
            fontSize: 15,
          ),
        ),
      ),
    );
  }
}
