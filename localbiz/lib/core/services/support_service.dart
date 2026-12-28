import 'dart:async';
import 'dart:convert';

import 'package:supabase_flutter/supabase_flutter.dart' show FunctionException;

import '../locale/locale_controller.dart';
import '../services/supabase_client.dart' show supabase;

class SupportReply {
  const SupportReply({required this.conversationId, required this.reply});

  final String conversationId;
  final String reply;
}

enum SupportErrorCode { limit, unavailable, timeout, signIn }

class SupportServiceError implements Exception {
  const SupportServiceError(this.code);
  final SupportErrorCode code;
}

class SupportService {
  SupportService._();
  static final SupportService instance = SupportService._();

  static String normalizeLanguage(String? code) =>
      LocaleController.normalizeCode(code);

  Future<SupportReply> sendMessage(
    String message,
    String? conversationId,
    String language,
  ) async {
    try {
      final response = await supabase.functions
          .invoke(
            'support-agent',
            body: {
              'message': message,
              'conversationId': conversationId,
              'language': normalizeLanguage(language),
            }
              ..removeWhere((_, v) => v == null),
          )
          .timeout(const Duration(seconds: 20));

      if (response.status == 401) {
        throw const SupportServiceError(SupportErrorCode.signIn);
      }
      if (response.status == 429) {
        throw const SupportServiceError(SupportErrorCode.limit);
      }
      if (response.status == 404) {
        throw const SupportServiceError(SupportErrorCode.unavailable);
      }

      final data = response.data as Map<String, dynamic>?;
      if (data == null ||
          data['conversationId'] == null ||
          data['reply'] == null) {
        throw const SupportServiceError(SupportErrorCode.unavailable);
      }

      return SupportReply(
        conversationId: data['conversationId'] as String,
        reply: data['reply'] as String,
      );
    } on TimeoutException {
      throw const SupportServiceError(SupportErrorCode.timeout);
    } on FunctionException catch (e) {
      final details = e.details;
      if (details is String) {
        try {
          final decoded = jsonDecode(details);
          if (decoded is Map && decoded['error'] is String) {
            final error = (decoded['error'] as String).toLowerCase();
            if (error.contains('limit')) {
              throw const SupportServiceError(SupportErrorCode.limit);
            }
            if (error.contains('unauthorized') || error.contains('sign in')) {
              throw const SupportServiceError(SupportErrorCode.signIn);
            }
            throw const SupportServiceError(SupportErrorCode.unavailable);
          }
        } on FormatException {
          // Keep the status based fallback below for non-JSON function errors.
        }
      }
      if (e.status == 401) {
        throw const SupportServiceError(SupportErrorCode.signIn);
      }
      if (e.status == 429) {
        throw const SupportServiceError(SupportErrorCode.limit);
      }
      throw const SupportServiceError(SupportErrorCode.unavailable);
    } on Exception catch (e) {
      final errorStr = e.toString().toLowerCase();
      if (errorStr.contains('not signed in') ||
          errorStr.contains('unauthorized') ||
          errorStr.contains('401')) {
        throw const SupportServiceError(SupportErrorCode.signIn);
      }
      if (errorStr.contains('limit') || errorStr.contains('429')) {
        throw const SupportServiceError(SupportErrorCode.limit);
      }
      if (errorStr.contains('not set up') || errorStr.contains('404')) {
        throw const SupportServiceError(SupportErrorCode.unavailable);
      }
      if (errorStr.contains('socket') ||
          errorStr.contains('network') ||
          errorStr.contains('connection')) {
        throw const SupportServiceError(SupportErrorCode.unavailable);
      }
      if (errorStr.contains('timeout')) {
        throw const SupportServiceError(SupportErrorCode.timeout);
      }
      throw const SupportServiceError(SupportErrorCode.unavailable);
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
        .order('created_at', ascending: false)
        .limit(20);

    return (response as List).cast<Map<String, dynamic>>().reversed.toList(
      growable: false,
    );
  }

  Future<String?> latestConversationId() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return null;

    final response = await supabase
        .from('support_conversations')
        .select('id')
        .eq('user_id', userId)
        .isFilter('ended_at', null)
        .order('created_at', ascending: false)
        .limit(1)
        .maybeSingle();

    return response?['id'] as String?;
  }

  Future<String> createConversation() async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('Not signed in');

    final response = await supabase
        .from('support_conversations')
        .insert({'user_id': userId})
        .select('id')
        .single();
    return response['id'] as String;
  }

  Future<String> startNewConversation(String? previousConversationId) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('Not signed in');

    if (previousConversationId != null) {
      await supabase
          .from('support_conversations')
          .update({'ended_at': DateTime.now().toUtc().toIso8601String()})
          .eq('id', previousConversationId)
          .eq('user_id', userId)
          .isFilter('ended_at', null);
    }

    return createConversation();
  }

  Future<void> endChat(String? conversationId) async {
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) throw Exception('Not signed in');

    final endedAt = DateTime.now().toUtc().toIso8601String();
    await supabase
        .from('support_conversations')
        .update({'ended_at': endedAt})
        .eq('user_id', userId)
        .isFilter('ended_at', null);

    if (conversationId != null) {
      await supabase
          .from('support_conversations')
          .delete()
          .eq('id', conversationId)
          .eq('user_id', userId);
    }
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

  String buildTicketSummary(
    List<Map<String, dynamic>> messages, {
    int maxMessages = 5,
  }) {
    final lastMessages = messages.length > maxMessages
        ? messages.sublist(messages.length - maxMessages)
        : messages;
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
