import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/services/support_service.dart';
import '../../../shared/widgets/app_text_field.dart';
import '../../../shared/widgets/checker_background.dart';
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
  Timer? _idleTimer;

  List<Map<String, dynamic>> _messages = [];
  String? _conversationId;
  bool _isSending = false;
  bool _isLoadingConversation = true;
  bool _showStarterPrompts = true;
  bool _showIdleActions = false;
  bool _isChangingConversation = false;

  static const Duration _idlePromptDelay = Duration(minutes: 10);
  static const Duration _chatRetention = Duration(days: 30);

  static const String _welcomeMessage =
      'Hey, I’m Joe, your Shopspot guide. I can help you find shops and products, learn how to use the app, or manage your shop. What would you like to do?';

  static const List<String> _starterPrompts = [
    'What can you help me with?',
    'Help me find a product',
    'How do I manage my shop?',
  ];

  @override
  void initState() {
    super.initState();
    _messages = [
      {
        'role': 'assistant',
        'content': _welcomeMessage,
        'created_at': DateTime.now().toIso8601String(),
      },
    ];
    _loadConversation();
  }

  @override
  void dispose() {
    _idleTimer?.cancel();
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadConversation() async {
    try {
      _conversationId = await _supportService.latestConversationId();
      if (_conversationId != null) {
        final allMessages = await _supportService.loadMessages(
          _conversationId!,
        );
        if (mounted) {
          setState(() {
            _messages.addAll(allMessages);
            _isLoadingConversation = false;
          });
          _scrollToBottom();
          _resetIdleTimer();
        }
      } else {
        if (mounted) {
          setState(() => _isLoadingConversation = false);
        }
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoadingConversation = false);
        _showSnackBar(
          'Failed to load conversation: ${e.toString().replaceFirst('Exception: ', '')}',
        );
      }
    }
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _isSending) return;

    _idleTimer?.cancel();
    setState(() {
      _messages.add({
        'role': 'user',
        'content': text,
        'created_at': DateTime.now().toIso8601String(),
      });
      _showStarterPrompts = false;
      _showIdleActions = false;
      _isSending = true;
      _messageController.clear();
    });
    _scrollToBottom();

    try {
      final conversationId =
          _conversationId ?? await _supportService.createConversation();
      _conversationId = conversationId;
      if (!mounted) return;
      final result = await _supportService.sendMessage(text, conversationId);
      _conversationId = result.conversationId;
      if (mounted) {
        setState(() {
          _messages.add({
            'role': 'assistant',
            'content': result.reply,
            'created_at': DateTime.now().toIso8601String(),
          });
          _isSending = false;
        });
        _scrollToBottom();
        _resetIdleTimer();
      }
    } on TimeoutException {
      if (mounted) {
        setState(() {
          _messages.add({
            'role': 'assistant',
            'content': 'The help assistant took too long. Try again.',
            'created_at': DateTime.now().toIso8601String(),
          });
          _isSending = false;
        });
        _scrollToBottom();
        _showSnackBar('The help assistant took too long. Try again.');
        _resetIdleTimer();
      }
    } on Exception catch (e) {
      if (mounted) {
        String errorMessage = e.toString().replaceFirst('Exception: ', '');
        setState(() {
          _messages.add({
            'role': 'assistant',
            'content': errorMessage,
            'created_at': DateTime.now().toIso8601String(),
          });
          _isSending = false;
        });
        _scrollToBottom();
        _showSnackBar(errorMessage);
        _resetIdleTimer();
      }
    }
  }

  void _resetIdleTimer() {
    _idleTimer?.cancel();
    if (_showIdleActions && mounted) {
      setState(() => _showIdleActions = false);
    }
    final hasMessages = _messages.any((message) => message['role'] == 'user');
    if (!mounted || _isSending || _conversationId == null || !hasMessages) {
      return;
    }
    _idleTimer = Timer(_idlePromptDelay, () {
      final hasMessages = _messages.any((message) => message['role'] == 'user');
      if (mounted && !_isSending && _conversationId != null && hasMessages) {
        setState(() => _showIdleActions = true);
      }
    });
  }

  Future<void> _startNewChat() async {
    if (_isSending || _isChangingConversation) return;
    _idleTimer?.cancel();
    setState(() {
      _isChangingConversation = true;
      _showIdleActions = false;
    });
    try {
      final newConversationId = await _supportService.startNewConversation(
        _conversationId,
      );
      if (!mounted) return;
      _messageController.clear();
      setState(() {
        _conversationId = newConversationId;
        _messages = [_welcomeEntry()];
        _showStarterPrompts = true;
        _isChangingConversation = false;
      });
      _scrollToBottom();
    } catch (e) {
      if (mounted) {
        setState(() => _isChangingConversation = false);
        _showSnackBar(
          'Could not start a new chat: ${e.toString().replaceFirst('Exception: ', '')}',
        );
        _resetIdleTimer();
      }
    }
  }

  Future<void> _confirmEndChat() async {
    final shouldEnd = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('End and delete this chat?'),
        content: const Text(
          'This conversation and its messages will be deleted now.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('End chat'),
          ),
        ],
      ),
    );
    if (shouldEnd != true || !mounted) return;

    _idleTimer?.cancel();
    setState(() {
      _isChangingConversation = true;
      _showIdleActions = false;
    });
    try {
      await _supportService.endChat(_conversationId);
      if (!mounted) return;
      _messageController.clear();
      setState(() {
        _conversationId = null;
        _messages = [_welcomeEntry()];
        _showStarterPrompts = true;
        _isChangingConversation = false;
      });
      _scrollToBottom();
    } catch (e) {
      if (mounted) {
        setState(() => _isChangingConversation = false);
        _showSnackBar(
          'Could not end chat: ${e.toString().replaceFirst('Exception: ', '')}',
        );
        _resetIdleTimer();
      }
    }
  }

  Map<String, dynamic> _welcomeEntry() => {
    'role': 'assistant',
    'content': _welcomeMessage,
    'created_at': DateTime.now().toIso8601String(),
  };

  void _sendStarterPrompt(String prompt) {
    _messageController.text = prompt;
    _sendMessage();
  }

  void _showSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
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
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Joe'),
        actions: [
          TextButton(onPressed: () {}, child: const Text('Contact the team')),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Stack(
                children: [
                  const CheckerBackground(),
                  ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                    itemCount:
                        _messages.length + (_showStarterPrompts ? 1 : 0) + 1,
                    itemBuilder: (context, index) {
                      if (_showStarterPrompts && index == _messages.length) {
                        return Padding(
                          padding: const EdgeInsets.fromLTRB(48, 8, 8, 12),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            children: _starterPrompts
                                .map(
                                  (prompt) => ActionChip(
                                    label: Text(prompt),
                                    onPressed: _isSending
                                        ? null
                                        : () => _sendStarterPrompt(prompt),
                                  ),
                                )
                                .toList(),
                          ),
                        );
                      }
                      if (index >=
                          _messages.length + (_showStarterPrompts ? 1 : 0)) {
                        return Padding(
                          padding: const EdgeInsets.only(top: 16, bottom: 8),
                          child: Center(
                            child: Text(
                              'Replies come from the app\'s data only.',
                              style: textTheme.bodySmall?.copyWith(
                                color: colorScheme.secondary,
                              ),
                            ),
                          ),
                        );
                      }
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
                            valueColor: AlwaysStoppedAnimation<Color>(
                              colorScheme.primary,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Container(
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: colorScheme.outline, width: 1),
                ),
              ),
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 8,
                bottom: MediaQuery.of(context).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (_showIdleActions) _buildIdleActions(colorScheme),
                  Text(
                    '${_messageController.text.length}/500',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.secondary,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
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
                          onChanged: (_) => _resetIdleTimer(),
                          keyboardType: TextInputType.text,
                          maxLength: 500,
                          maxLines: 3,
                          minLines: 1,
                          suffixIcon: _isSending
                              ? null
                              : IconButton(
                                  icon: const Icon(Icons.clear),
                                  onPressed: () => _messageController.clear(),
                                ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 56,
                        height: 56,
                        child: IconButton.filled(
                          tooltip: 'Send message',
                          onPressed: _isSending ? null : _sendMessage,
                          icon: _isSending
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.send_rounded),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIdleActions(ColorScheme colorScheme) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colorScheme.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Still there? Choose what to do with this chat.',
            style: Theme.of(context).textTheme.titleSmall,
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 4,
            children: [
              OutlinedButton.icon(
                onPressed: _isChangingConversation ? null : _resetIdleTimer,
                icon: const Icon(Icons.play_arrow_rounded),
                label: const Text('Continue'),
              ),
              OutlinedButton.icon(
                onPressed: _isChangingConversation ? null : _startNewChat,
                icon: const Icon(Icons.add_comment_outlined),
                label: const Text('New chat'),
              ),
              TextButton.icon(
                onPressed: _isChangingConversation ? null : _confirmEndChat,
                icon: const Icon(Icons.delete_outline_rounded),
                label: const Text('End chat'),
              ),
            ],
          ),
          Text(
            'Chats inactive for 30 days are deleted automatically.',
            style: Theme.of(context).textTheme.bodySmall
                ?.copyWith(color: colorScheme.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
