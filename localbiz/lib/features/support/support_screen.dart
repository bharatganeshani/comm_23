import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/services/support_service.dart';
import '../../../core/theme/app_theme.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../widgets/chat_bubble.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final SupportService _supportService = SupportService.instance;
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  List<Map<String, dynamic>> _messages = [];
  String? _conversationId;
  bool _isSending = false;
  bool _ticketCreated = false;

  static const String _welcomeMessage =
      'Hi. Ask me how to use LocalBiz, or about shops and products near you. I answer from the app\'s data only.';

  @override
  void initState() {
    super.initState();
    _messages = [
      {'role': 'assistant', 'content': _welcomeMessage, 'created_at': DateTime.now().toIso8601String()}
    ];
    _loadConversation();
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadConversation() async {
    try {
      _conversationId = await _supportService.latestConversationId();
      if (_conversationId != null) {
        final allMessages = await _supportService.loadMessages(_conversationId!);
        if (mounted) {
          setState(() {
            _messages = allMessages.take(20).toList();
          });
        }
      }
    } catch (_) {}
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _isSending) return;

    setState(() {
      _messages.add({'role': 'user', 'content': text, 'created_at': DateTime.now().toIso8601String()});
      _isSending = true;
      _messageController.clear();
    });
    _scrollToBottom();

    try {
      final result = await _supportService
          .sendMessage(text, _conversationId)
          .timeout(const Duration(seconds: 20));
      _conversationId = result.conversationId;
      if (mounted) {
        setState(() {
          _messages.add({'role': 'assistant', 'content': result.reply, 'created_at': DateTime.now().toIso8601String()});
          _isSending = false;
        });
        _scrollToBottom();
      }
    } on TimeoutException catch (_) {
      if (mounted) {
        setState(() {
          _messages.add({
            'role': 'assistant',
            'content': 'The help assistant took too long. Try again.',
            'created_at': DateTime.now().toIso8601String()
          });
          _isSending = false;
        });
        _scrollToBottom();
      }
    } catch (e) {
      if (mounted) {
        String errorMessage;
        final errorStr = e.toString().toLowerCase();
        if (errorStr.contains('not signed in') || errorStr.contains('unauthorized')) {
          errorMessage = 'You need to sign in to use the help assistant.';
        } else if (errorStr.contains('limit')) {
          errorMessage = "You've reached the rate limit. Try again later.";
        } else if (errorStr.contains('network') || errorStr.contains('connection')) {
          errorMessage = 'Network error. Check your connection and try again.';
        } else {
          errorMessage = 'The help assistant is unavailable right now.';
        }
        setState(() {
          _messages.add({
            'role': 'assistant',
            'content': errorMessage,
            'created_at': DateTime.now().toIso8601String()
          });
          _isSending = false;
        });
        _scrollToBottom();
      }
    }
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

  Future<void> _createTicket() async {
    if (_ticketCreated) return;
    if (_messages.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Start a conversation first')),
      );
      return;
    }

    setState(() => _ticketCreated = true);

    try {
      final summary = _supportService.buildTicketSummary(_messages);
      await _supportService.createTicket(summary, _conversationId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Your message was sent to the team. We\'ll reply soon.')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to create ticket: $e')),
        );
        setState(() => _ticketCreated = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Help Assistant'),
        actions: [
          IconButton(
            icon: const Icon(Icons.contact_support_outlined),
            onPressed: _ticketCreated ? null : _createTicket,
            tooltip: 'Contact the team',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return ChatBubble(
                  text: msg['content'] as String,
                  isUser: msg['role'] == 'user',
                );
              },
            ),
          ),
          if (_isSending)
            const Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                  SizedBox(width: 12),
                  Text('Thinking...', style: TextStyle(color: AppColors.textSecondary)),
                ],
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: AppTextField(
                    controller: _messageController,
                    label: '',
                    hint: 'Ask about shops, products, offers...',
                    prefixIcon: Icons.chat_bubble_outline_rounded,
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                    keyboardType: TextInputType.text,
                    maxLength: 500,
                  ),
                ),
                const SizedBox(width: 12),
                AppButton(
                  label: 'Send',
                  icon: Icons.send_rounded,
                  onPressed: _isSending ? null : _sendMessage,
                  isLoading: _isSending,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}