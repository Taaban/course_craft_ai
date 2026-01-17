import 'package:dartantic_ai/dartantic_ai.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class ContentEndpoint extends Endpoint {
  // -------------------------------
  // Helper: clean AI text
  // -------------------------------
  String _cleanText(String text) {
    return text
        .replaceAll('```', '')
        .replaceAll('```json', '')
        .trim();
  }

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

  // -------------------------------
  // GET content only (no AI)
  // -------------------------------
  Future<Content?> getContent(
    Session session, {
    required int userId,
    required int topicId,
  }) async {
    return await Content.db.findFirstRow(
      session,
      where: (c) => c.topicId.equals(topicId),
    );
  }

  // -------------------------------
  // GENERATE content using AI
  // -------------------------------
  Future<Content> generateContent(
    Session session, {
    required int userId,
    required int topicId,
  }) async {
    // Prevent duplicate generation
    final existing = await Content.db.findFirstRow(
      session,
      where: (c) => c.topicId.equals(topicId),
    );
    if (existing != null) {
      return existing;
    }

    final topic = await Topic.db.findById(session, topicId);
    if (topic == null) {
      throw Exception('Topic not found');
    }

    final apiKey = await _getApiKey(session, userId);

    final agent = Agent.forProvider(
      GoogleProvider(apiKey: apiKey),
      chatModelName: 'gemini-2.5-flash-lite',
    );

    final prompt = '''
You are an expert teacher.

Generate detailed learning content for:

Topic: "${topic.topic}"
Day: ${topic.day}

Instructions:
${topic.instructions}

Rules:
- Don't include greetings and endings.
- Plain text only
- No markdown
- No quizzes
- No exams
- Clear explanation
''';

    final response = await agent.send(prompt);
    final body = _cleanText(response.output as String);

    final content = Content(
      topicId: topicId,
      body: body,
      createdAt: DateTime.now(),
    );

    await Content.db.insertRow(session, content);
    return content;
  }
}
