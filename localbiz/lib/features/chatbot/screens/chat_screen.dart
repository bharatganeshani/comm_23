import 'package:flutter/material.dart';
import '../../../core/services/supabase_client.dart' show supabase;
import '../../../core/theme/palette.dart';
import '../../../shared/widgets/checker_background.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  final List<ChatMessage> _messages = [
    ChatMessage(
      text: 'Ask about shops and products near you. I only answer from the shop data in the app.',
      isUser: false,
    ),
  ];

  bool _isLoading = false;

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _isLoading) return;

    setState(() {
      _messages.add(ChatMessage(text: text, isUser: true));
      _isLoading = true;
      _messageController.clear();
    });

    _scrollToBottom();

    try {
      final response = await supabase.functions.invoke(
        'support-agent',
        body: {'question': text},
      );

      final answer = response.data?['answer'] as String? ?? 'No response received.';

      if (mounted) {
        setState(() {
          _messages.add(ChatMessage(text: answer, isUser: false));
          _isLoading = false;
        });
        _scrollToBottom();
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _messages.add(ChatMessage(
            text: 'The assistant is unavailable right now. Try again later.',
            isUser: false,
          ));
          _isLoading = false;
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

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDark ? DarkPalette.primary : LightPalette.primary;
    final secondaryColor = isDark ? DarkPalette.secondary : LightPalette.secondary;
    final surfaceColor = isDark ? DarkPalette.surface : LightPalette.surface;
    final textColor = isDark ? DarkPalette.text : LightPalette.primary;
    final secondaryTextColor = isDark ? DarkPalette.secondary : LightPalette.secondary;
    final borderColor = isDark ? DarkPalette.border : LightPalette.border;
    final backgroundColor = isDark ? DarkPalette.background : LightPalette.background;
    final bubbleLabelColor = isDark ? DarkPalette.text : Colors.white;

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        foregroundColor: textColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          'Help Assistant',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 18,
            letterSpacing: -0.2,
          ),
        ),
        centerTitle: false,
        actions: [
          TextButton(
            onPressed: () {},
            style: TextButton.styleFrom(
              foregroundColor: primaryColor,
              side: BorderSide(color: borderColor),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            ),
            child: const Text(
              'Contact the team',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
              ),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                const CheckerBackground(),
                ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  itemCount: _messages.length + 1,
                  itemBuilder: (context, index) {
                    if (index == _messages.length) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Center(
                          child: Text(
                            'Replies come from the app\'s data only.',
                            style: TextStyle(
                              color: secondaryTextColor,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      );
                    }
                    final message = _messages[index];
                    return _ChatBubble(
                      message: message,
                      isDark: isDark,
                      primaryColor: primaryColor,
                      secondaryColor: secondaryColor,
                      surfaceColor: surfaceColor,
                      textColor: textColor,
                      borderColor: borderColor,
                      bubbleLabelColor: bubbleLabelColor,
                    );
                  },
                ),
              ],
            ),
          ),
          if (_isLoading)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: primaryColor,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Thinking...',
                    style: TextStyle(color: secondaryTextColor, fontSize: 14),
                  ),
                ],
              ),
            ),
          _InputBar(
            controller: _messageController,
            isLoading: _isLoading,
            onSend: _sendMessage,
            isDark: isDark,
            primaryColor: primaryColor,
            secondaryColor: secondaryColor,
            surfaceColor: surfaceColor,
            textColor: textColor,
            borderColor: borderColor,
            bubbleLabelColor: bubbleLabelColor,
          ),
        ],
      ),
    );
  }
}

class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({required this.text, required this.isUser});
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({
    required this.message,
    required this.isDark,
    required this.primaryColor,
    required this.secondaryColor,
    required this.surfaceColor,
    required this.textColor,
    required this.borderColor,
    required this.bubbleLabelColor,
  });

  final ChatMessage message;
  final bool isDark;
  final Color primaryColor;
  final Color secondaryColor;
  final Color surfaceColor;
  final Color textColor;
  final Color borderColor;
  final Color bubbleLabelColor;

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;
    final bubbleColor = isUser ? Theme.of(context).colorScheme.primary : Theme.of(context).cardTheme.color;
    final textColor = isUser ? Theme.of(context).colorScheme.onPrimary : Theme.of(context).textTheme.bodyLarge?.color;
    final borderColor = isUser ? Theme.of(context).colorScheme.primary : Theme.of(context).dividerTheme.color;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment:
            message.isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!message.isUser) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: surfaceColor,
              child: Icon(Icons.smart_toy, size: 16, color: primaryColor),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                decoration: BoxDecoration(
                  color: message.isUser
                      ? primaryColor
                      : surfaceColor,
                  borderRadius: BorderRadius.circular(12),
                  border: message.isUser
                      ? null
                      : Border.all(color: secondaryColor, width: 1),
                ),
                child: Text(
                  message.text,
                  style: TextStyle(
                    color: message.isUser ? bubbleLabelColor : textColor,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ),
            ),
          ),
          if (message.isUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: surfaceColor,
              child: Icon(Icons.person, size: 16, color: primaryColor),
            ),
          ],
        ],
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({
    required this.controller,
    required this.isLoading,
    required this.onSend,
    required this.isDark,
    required this.primaryColor,
    required this.secondaryColor,
    required this.surfaceColor,
    required this.textColor,
    required this.borderColor,
    required this.bubbleLabelColor,
  });

  final TextEditingController controller;
  final bool isLoading;
  final VoidCallback onSend;
  final bool isDark;
  final Color primaryColor;
  final Color secondaryColor;
  final Color surfaceColor;
  final Color textColor;
  final Color borderColor;
  final Color bubbleLabelColor;

  @override
  Widget build(BuildContext context) {
    final charCount = controller.text.length;
    const maxChars = 500;

    return Container(
      decoration: BoxDecoration(
        color: surfaceColor,
        border: Border(
          top: BorderSide(color: borderColor, width: 1),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                '$charCount / $maxChars',
                style: TextStyle(
                  color: secondaryColor,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  maxLines: null,
                  maxLength: maxChars,
                  textInputAction: TextInputAction.send,
                  onSubmitted: isLoading ? null : (_) => onSend(),
                  style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Ask about shops, products, offers...',
                    hintStyle: TextStyle(
                      color: secondaryColor,
                      fontSize: 14,
                    ),
                    filled: true,
                    fillColor: surfaceColor,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    counterText: '',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: borderColor, width: 1),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: borderColor, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: primaryColor, width: 1.5),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                height: 44,
                child: ElevatedButton(
                  onPressed: isLoading ? null : onSend,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: bubbleLabelColor,
                    elevation: 0,
                    minimumSize: const Size(44, 44),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    disabledBackgroundColor:
                        primaryColor.withValues(alpha: 0.5),
                    disabledForegroundColor:
                        bubbleLabelColor.withValues(alpha: 0.5),
                  ),
                  child: const Icon(Icons.send_rounded, size: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}