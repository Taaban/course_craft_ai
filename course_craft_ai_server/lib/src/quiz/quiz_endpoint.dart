import 'dart:convert';

import 'package:dartantic_ai/dartantic_ai.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class QuizEndpoint extends Endpoint {
  // -------------------------------
  // Helper: extract JSON safely
  // -------------------------------
  String _extractJsonArray(String text) {
    final start = text.indexOf('[');
    final end = text.lastIndexOf(']');
    if (start == -1 || end == -1 || end <= start) {
      throw Exception('Invalid quiz JSON');
    }
    return text.substring(start, end + 1);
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
  // Generate quiz (ALWAYS fresh)
  // -------------------------------
  Future<List<QuizQuestion>> generateQuiz(
    Session session, {
    required int userId,
    required int topicId,
  }) async {
    final topic = await Topic.db.findById(session, topicId);
    if (topic == null) throw Exception('Topic not found');

    final content = await Content.db.findFirstRow(
      session,
      where: (c) => c.topicId.equals(topicId),
    );
    if (content == null) {
      throw Exception('Generate content first');
    }

    final apiKey = await _getApiKey(session, userId);

    final agent = Agent.forProvider(
      GoogleProvider(apiKey: apiKey),
      chatModelName: 'gemini-2.5-flash-lite',
    );

    final prompt = '''
Generate a quiz based on the following learning content.

CONTENT:
${content.body}

Rules:
- 5 multiple-choice questions
- 4 options each
- Exactly ONE correct answer
- Return ONLY JSON
- No explanations
- No markdown

JSON format:
[
  {
    "question": "Question text",
    "options": ["A", "B", "C", "D"],
    "correctIndex": 0
  }
]
''';

    final response = await agent.send(prompt);
    final raw = response.output as String;
    final clean = _extractJsonArray(raw);
    final decoded = jsonDecode(clean) as List;

    return decoded.map((e) => QuizQuestion.fromJson(e)).toList();
  }

  // -------------------------------
  // Submit quiz answers
  // -------------------------------
  Future<bool> submitQuiz(
    Session session, {
    required int userId,
    required int topicId,
    required List<int> selectedIndexes,
    required List<QuizQuestion> questions,
  }) async {
    if (questions.length != selectedIndexes.length) {
      return false;
    }

    for (int i = 0; i < questions.length; i++) {
      if (questions[i].correctIndex != selectedIndexes[i]) {
        return false;
      }
    }

    // All correct → mark topic done
    final topic = await Topic.db.findById(session, topicId);
    if (topic != null) {
      topic.status = 'completed';
      await Topic.db.updateRow(session, topic);
    }

    return true;
  }
}
