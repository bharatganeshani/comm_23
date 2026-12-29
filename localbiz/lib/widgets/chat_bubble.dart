import 'package:flutter/material.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.text,
    required this.isUser,
    this.onSpeak,
    this.speakTooltip,
    this.isSpeaking = false,
  });

  final String text;
  final bool isUser;
  final VoidCallback? onSpeak;
  final String? speakTooltip;
  final bool isSpeaking;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final screenWidth = MediaQuery.of(context).size.width;
    final maxBubbleWidth = screenWidth * (onSpeak == null ? 0.82 : 0.64);

    final userBubbleColor = colorScheme.primary;
    final userTextColor = colorScheme.onPrimary;
    final assistantBubbleColor = colorScheme.surface;
    final assistantTextColor = colorScheme.onSurface;
    final assistantBorderColor = colorScheme.secondary;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: colorScheme.primaryContainer,
              child: Icon(
                Icons.smart_toy,
                size: 16,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxBubbleWidth),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                decoration: BoxDecoration(
                  color: isUser ? userBubbleColor : assistantBubbleColor,
                  border: Border.all(
                    color: isUser ? userBubbleColor : assistantBorderColor,
                    width: isUser ? 0 : 1,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  text,
                  style: TextStyle(
                    color: isUser ? userTextColor : assistantTextColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ),
          if (!isUser && onSpeak != null)
            IconButton(
              tooltip: speakTooltip,
              onPressed: onSpeak,
              constraints: const BoxConstraints.tightFor(width: 40, height: 40),
              padding: EdgeInsets.zero,
              icon: Icon(
                isSpeaking ? Icons.volume_off_rounded : Icons.volume_up_rounded,
                size: 20,
                color: colorScheme.primary,
              ),
            ),
          if (isUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: colorScheme.primaryContainer,
              child: Icon(
                Icons.person,
                size: 16,
                color: colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
