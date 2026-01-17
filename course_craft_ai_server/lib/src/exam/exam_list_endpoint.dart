import 'dart:convert';

import 'package:dartantic_ai/dartantic_ai.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class ExamListEndpoint extends Endpoint {
  // Helper to safely extract a JSON array from a string.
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

  // Creates exams for a given course using an AI agent.
  Future<List<Exam>> createExams(
    Session session, {
    required int userId,
    required int courseId,
    required String courseName,
    required int examCount,
    required List<String> topics,
  }) async {
    if (examCount <= 0) {
      throw Exception('Exam count must be a positive number.');
    }
    if (topics.isEmpty) {
      throw Exception('Topics list cannot be empty.');
    }

    final geminiApiKey = await _getApiKey(session, userId);

    final agent = Agent.forProvider(
      GoogleProvider(apiKey: geminiApiKey),
      chatModelName: 'gemini-2.5-flash-lite',
    );

    final prompt = '''
You are an expert curriculum designer.

Course Name: "$courseName"

List of Topics:
${topics.map((t) => '- $t').join('\n')}


Task: Divide the topics into $examCount exams. For each exam, generate an exam name, a short detail to generate questions in future, and the list of topics it covers.

Rules:
- Return ONLY a valid JSON array.
- No explanations or markdown.
- The array must contain exactly $examCount items.

JSON Format:
[
  {
    "examName": "Midterm Exam - Core Concepts",
    "examDetail": "This exam covers topic1 , topic2 .... and their subtopics which are ....",
    "topics": ["Topic 1", "Topic 2"]
  }
]
''';

    try {
      final response = await agent.send(prompt);
      final rawOutput = response.output as String;
      final cleanJson = _extractJsonArray(rawOutput);
      final decoded = jsonDecode(cleanJson) as List<dynamic>;

      if (decoded.length != examCount) {
        throw Exception('AI did not return the expected number of exams. Expected: $examCount, Got: ${decoded.length}');
      }

      return await session.db.transaction((transaction) async {
        final exams = <Exam>[];
        for (final item in decoded) {
          final data = item as Map<String, dynamic>;
          final examTopics = (data['topics'] as List).cast<String>();

          final exam = Exam(
            courseId: courseId,
            examName: data['examName'] as String,
            examDetail: data['examDetail'] as String,
            topic: examTopics.join(', '),
            status: 'pending',
            // Storing topics as a comma-separated string
          );
          final insertedExam = await Exam.db.insertRow(session, exam, transaction: transaction);
          exams.add(insertedExam);
        }
        return exams;
      });
    } catch (e, stack) {
      session.log('Error creating exams: $e', level: LogLevel.error, stackTrace: stack);
      rethrow;
    }
  }

  // Retrieves a single exam by its ID.
  Future<Exam?> getExamById(Session session, {required int userId, required int examId}) async {
    return await Exam.db.findById(session, examId);
  }

  // Retrieves all exams for a specific course.
  Future<List<Exam>> getExamsByCourse(Session session, {required int userId, required int courseId}) async {
    return await Exam.db.find(
      session,
      where: (e) => e.courseId.equals(courseId),
    );
  }

  Future<bool> examPass(
      Session session, {
      required int userId,
      required int examId,
      }) async {
    final exam = await Exam.db.findById(session, examId);

    if (exam == null) {
      throw Exception('Exam not found');
    }

    // Prevent double marking
    if (exam.status == 'passed') {
      return true;
    }

    exam.status = 'passed';

    await Exam.db.updateRow(session, exam);

    return true;
  }
}
