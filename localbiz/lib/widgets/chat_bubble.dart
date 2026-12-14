import 'package:material_ui/material_ui.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({
    super.key,
    required this.text,
    required this.isUser,
  });

  final String text;
  final bool isUser;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final userBubbleColor = colorScheme.primary;
    final userTextColor = colorScheme.onPrimary;
    final assistantBubbleColor = colorScheme.surface;
    final assistantTextColor = colorScheme.onSurface;
    final assistantBorderColor = colorScheme.outline;
    final avatarBgColor = colorScheme.primaryContainer;
    final avatarIconColor = colorScheme.onPrimaryContainer;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            CircleAvatar(
              radius: 16,
              backgroundColor: avatarBgColor,
              child: Icon(
                Icons.smart_toy,
                size: 16,
                color: avatarIconColor,
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: isUser ? userBubbleColor : assistantBubbleColor,
                border: Border.all(
                  color: isUser ? userBubbleColor : assistantBorderColor,
                  width: 1,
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
          if (isUser) ...[
            const SizedBox(width: 8),
            CircleAvatar(
              radius: 16,
              backgroundColor: avatarBgColor,
              child: Icon(
                Icons.person,
                size: 16,
                color: avatarIconColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}