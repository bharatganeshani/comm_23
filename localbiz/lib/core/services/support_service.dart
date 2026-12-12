import '../services/supabase_client.dart' show supabase;

class SupportService {
  SupportService._();
  static final SupportService instance = SupportService._();

  Future<({String conversationId, String reply})> sendMessage(
    String message,
    String? conversationId,
  ) async {
    try {
      final response = await supabase.functions.invoke(
        'support-agent',
        body: {'message': message, 'conversationId': conversationId}..removeWhere((_, v) => v == null),
      );

      if (response.status == 429) {
        throw Exception("You've reached today's limit.");
      }

      final data = response.data as Map<String, dynamic>?;
      if (data == null || data['conversationId'] == null || data['reply'] == null) {
        throw Exception('Invalid response from assistant');
      }

      return (conversationId: data['conversationId'] as String, reply: data['reply'] as String);
    } on Exception catch (e) {
      if (e.toString().contains('limit')) {
        throw Exception("You've reached today's limit.");
      }
      if (e.toString().contains('network') || e.toString().contains('connection')) {
        throw Exception('Check your internet connection and try again.');
      }
      throw Exception('The help assistant is unavailable right now.');
    } catch (_) {
      throw Exception('The help assistant is unavailable right now.');
    }
  }

  Future<List<Map<String, dynamic>>> loadMessages(String conversationId) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return [];

    final response = await supabase
        .from('support_messages')
        .select('id, role, content, created_at')
        .eq('conversation_id', conversationId)
        .eq('user_id', userId)
        .order('created_at', ascending: true);

    return (response as List).cast<Map<String, dynamic>>();
  }

  Future<String?> latestConversationId() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return null;

    final response = await supabase
        .from('support_conversations')
        .select('id')
        .eq('user_id', userId)
        .order('created_at', ascending: false)
        .limit(1)
        .maybeSingle();

    return response?['id'] as String?;
  }

  Future<void> createTicket(String summary, String? conversationId) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('Not signed in');

    await supabase.from('support_tickets').insert({
      'user_id': userId,
      'conversation_id': conversationId,
      'summary': summary,
    });
  }

  String buildTicketSummary(List<Map<String, dynamic>> messages, {int maxMessages = 5}) {
    final lastMessages = messages.take(maxMessages).toList();
    final buffer = StringBuffer();
    for (final msg in lastMessages) {
      final role = msg['role'] == 'user' ? 'User' : 'Assistant';
      final content = msg['content'] as String;
      buffer.write('$role: $content\n');
    }
    final summary = buffer.toString().trim();
    return summary.length > 1000 ? summary.substring(0, 1000) : summary;
  }
}