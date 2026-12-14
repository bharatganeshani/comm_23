import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../core/services/support_service.dart';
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
  bool _isLoadingConversation = true;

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
            _messages.addAll(allMessages);
            _isLoadingConversation = false;
          });
        }
      } else {
        if (mounted) {
          setState(() => _isLoadingConversation = false);
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoadingConversation = false);
        _showSnackBar('Failed to load conversation: ${e.toString().replaceFirst('Exception: ', '')}');
      }
    }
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
      final result = await _supportService.sendMessage(text, _conversationId);
      _conversationId = result.conversationId;
      if (mounted) {
        setState(() {
          _messages.add({'role': 'assistant', 'content': result.reply, 'created_at': DateTime.now().toIso8601String()});
          _isSending = false;
        });
        _scrollToBottom();
      }
    } on TimeoutException {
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
        _showSnackBar('The help assistant took too long. Try again.');
      }
    } on Exception catch (e) {
      if (mounted) {
        String errorMessage = e.toString().replaceFirst('Exception: ', '');
        setState(() {
          _messages.add({
            'role': 'assistant',
            'content': errorMessage,
            'created_at': DateTime.now().toIso8601String()
          });
          _isSending = false;
        });
        _scrollToBottom();
        _showSnackBar(errorMessage);
      }
    }
  }

  void _showSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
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

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Help Assistant'),
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
      ),
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final msg = _messages[index];
                      return ChatBubble(
                        text: msg['content'] as String,
                        isUser: msg['role'] == 'user',
                      );
                    },
                  ),
                  if (_isLoadingConversation && _messages.length <= 1)
                    Positioned(
                      top: 16,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(colorScheme.primary),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 8,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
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
                      maxLines: 3,
                      minLines: 1,
                      suffixIcon: _isSending ? null : IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => _messageController.clear(),
                      ),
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
      ),
    );
  }
}