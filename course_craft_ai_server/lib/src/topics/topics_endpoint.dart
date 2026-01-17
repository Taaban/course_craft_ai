import 'dart:convert';

import 'package:dartantic_ai/dartantic_ai.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class TopicsEndpoint extends Endpoint {
  // -------------------------------
  // Helper: Extract JSON array safely
  // -------------------------------
  String _extractJsonArray(String text) {
    final start = text.indexOf('[');
    final end = text.lastIndexOf(']');
    if (start == -1 || end == -1 || end <= start) {
      throw Exception('No valid JSON array found in AI response');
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
  // Create topics using Gemini
  // -------------------------------
  Future<List<Topic>> createTopics(
    Session session, {
    required int userId,
    required int courseId,
    required String courseName,
    required int courseDuration,
    required String instructions,
  }) async {
    final geminiApiKey = await _getApiKey(session, userId);

    final agent = Agent.forProvider(
      GoogleProvider(apiKey: geminiApiKey),
      chatModelName: 'gemini-2.5-flash-lite',
    );

    final prompt = '''
You are an educational curriculum designer.

Generate a course outline for a "$courseName" course lasting $courseDuration days.

Course instructions:
$instructions

Rules:
- Return ONLY valid JSON
- No explanations
- No markdown
- Exactly $courseDuration items i.e days of course no more, no less

JSON format:
[
  {
    "topicName": "Topic title",
    "instructions": "Detailed AI instructions with difficulty or level for future content and exam generation with SLOS "
  }
]
''';

    try {
      final response = await agent.send(prompt);

      final rawOutput = response.output as String;
      final cleanJson = _extractJsonArray(rawOutput);
      final decoded = jsonDecode(cleanJson) as List<dynamic>;

      if (decoded.length != courseDuration) {
        throw Exception(
          'Expected $courseDuration topics, got ${decoded.length}',
        );
      }

      // -------------------------------
      // Atomic DB transaction
      // -------------------------------
      return await session.db.transaction((transaction) async {
        final topics = <Topic>[];

        for (int i = 0; i < decoded.length; i++) {
          final data = decoded[i] as Map<String, dynamic>;

          final topic = Topic(
            courseId: courseId,
            day: i + 1,
            topic: data['topicName'] as String,
            instructions: data['instructions'] as String,
            status: 'active',
            createdAt: DateTime.now(),
          );

          final insertedTopic = await Topic.db.insertRow(session, topic, transaction: transaction);
          topics.add(insertedTopic);
        }

        return topics;
      });
    } catch (e, stack) {
      session.log(
        'Error generating topics: $e',
        level: LogLevel.error,
        stackTrace: stack,
      );
      rethrow;
    }
  }

  Future<Topic?> getTopicById(
    Session session, {
    required int userId,
    required int topicId,
  }) async {
    return await Topic.db.findById(session, topicId);
  }

  // -------------------------------
  // Get topics for a course
  // -------------------------------
  Future<List<Topic>> getCourseTopics(
    Session session, {
    required int userId,
    required int courseId,
  }) async {
    return await Topic.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
      orderBy: (t) => t.day,
    );
  }

  // -------------------------------
  // Update topic status
  // -------------------------------
  Future<void> updateTopicStatus(
    Session session, {
    required int userId,
    required int topicId,
    required String status,
  }) async {
    final topic = await Topic.db.findById(session, topicId);
    if (topic == null) return;

    topic.status = status;
    await Topic.db.updateRow(session, topic);
  }
}
