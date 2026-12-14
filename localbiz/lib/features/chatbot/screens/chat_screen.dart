import 'package:flutter/material.dart';

import '../../support/support_screen.dart';

/// Keeps the older ChatScreen route pointed at the persistent Help Assistant.
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) => const SupportScreen();
}
