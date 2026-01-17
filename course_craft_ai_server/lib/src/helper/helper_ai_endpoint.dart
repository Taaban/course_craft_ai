import 'package:dartantic_ai/dartantic_ai.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class HelperAiEndpoint extends Endpoint {
  Future<String> _getApiKey(Session session, int userId) async {
    final profile = await Profile.db.findFirstRow(
      session,
      where: (p) => p.userId.equals(userId),
    );
    if (profile == null || profile.geminiApiKey.isEmpty) {
      throw Exception('Gemini API key not found in user profile');
    }
    return profile.geminiApiKey;
  }

  Future<String> askHelper(
    Session session, {
    required int userId,
    required String topicName,
    required String topicDetails,
    required String question,
    List<String>? conversationHistory,
  }) async {
    final apiKey = await _getApiKey(session, userId);

    final agent = Agent.forProvider(
      GoogleProvider(apiKey: apiKey),
      chatModelName: 'gemini-2.5-flash-lite',
    );

    final buffer = StringBuffer();

    // ---------- System Context ----------
    buffer.writeln('''
You are a helpful AI tutor.

Rules:
- Be clear, concise, and educational
- Use simple explanations
- Use examples if helpful
- If question is highly outside topic such as asking biology questions in a coding lecture then ask:
'This question is highly out of topic.'
''');

    // ---------- Topic Context ----------
    buffer.writeln('\nTopic Name:');
    buffer.writeln(topicName);

    buffer.writeln('\nTopic Details:');
    buffer.writeln(topicDetails);

    // ---------- Follow-up Memory ----------
    if (conversationHistory != null && conversationHistory.isNotEmpty) {
      buffer.writeln('\nPrevious Conversation:');
      for (final msg in conversationHistory) {
        buffer.writeln('- $msg');
      }
    }

    // ---------- User Question ----------
    buffer.writeln('\nUser Question:');
    buffer.writeln(question);

    final response = await agent.send(buffer.toString());

    return response.output.toString().trim();
  }
}
