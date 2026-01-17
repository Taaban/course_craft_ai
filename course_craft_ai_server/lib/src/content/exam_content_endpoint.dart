import 'dart:convert';

import 'package:dartantic_ai/dartantic_ai.dart';
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';

class ExamEndpoint extends Endpoint {
  // -------------------------------
  // Helper: Extract JSON array safely
  // -------------------------------
  String _extractJsonArray(String text) {
    final start = text.indexOf('[');
    final end = text.lastIndexOf(']');
    if (start == -1 || end == -1 || end <= start) {
      throw Exception('No valid JSON array found');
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
  // Generate Exam Questions
  // -------------------------------
  Future<List<ExamContent>> generateExam(
    Session session, {
    required int userId,
    required int examId,
    required String courseName,
    required String examDetail,
    int objectiveCount = 5,
    int shortCount = 2,
    int longCount = 1,
  }) async {
    final apiKey = await _getApiKey(session, userId);

    final agent = Agent.forProvider(
      GoogleProvider(apiKey: apiKey),
      chatModelName: 'gemini-2.5-flash-lite',
    );

    final prompt = '''
You are an expert exam paper designer.

Create an exam for the course: "$courseName".

The exam should focus on the following details and topics:
$examDetail

Based on the details above, generate a variety of questions.

Rules:
- Return ONLY a valid JSON array.
- Do not include any explanations or markdown formatting.
- The JSON array should be structured as follows:

JSON format:
[
  {
    "question": "Specific question text based on the topics.",
    "questionType": "objective | short | long",
    "options": ["Option A", "Option B", "Option C", "Option D"], // Required for 'objective' type
    "correctIndex": 0 // Required for 'objective' type, index of the correct option
  }
]

Number of questions to generate:
- Objective questions: $objectiveCount
- Short answer questions: $shortCount
- Long answer questions: $longCount

Ensure the generated questions strictly adhere to the provided topics and details.
''';

    final response = await agent.send(prompt);
    final cleanJson = _extractJsonArray(response.output as String);
    final decoded = jsonDecode(cleanJson) as List<dynamic>;

    return await session.db.transaction((_) async {
      final questions = <ExamContent>[];

      for (final q in decoded) {
        final map = q as Map<String, dynamic>;

        final questionType = map['questionType'] as String;

        final examQuestion = ExamContent(
          examId: examId,
          question: map['question'] as String,
          questionType: questionType,
          options: questionType == 'objective'
              ? List<String>.from(map['options'])
              : null,
          correctIndex:
              questionType == 'objective' ? map['correctIndex'] as int : null,
        );

        await ExamContent.db.insertRow(session, examQuestion);
        questions.add(examQuestion);
      }

      return questions;
    });
  }

  // -------------------------------
  // Get Exam Questions
  // -------------------------------
  Future<List<ExamContent>> getExam(
    Session session, {
    required int userId,
    required int examId,
  }) async {
    return ExamContent.db.find(
      session,
      where: (e) => e.examId.equals(examId),
    );
  }

  // -------------------------------
  // Evaluate Subjective Answer (AI)
  // -------------------------------
  Future<int> evaluateSubjectiveAnswer(
    Session session, {
    required int userId,
    required String question,
    required String studentAnswer,
    required int maxMarks, // 3 for short, 10 for long
  }) async {
    final apiKey = await _getApiKey(session, userId);

    final agent = Agent.forProvider(
      GoogleProvider(apiKey: apiKey),
      chatModelName: 'gemini-2.5-flash-lite',
    );

    final prompt = '''
You are an exam evaluator.

Question:
$question

Student Answer:
$studentAnswer

Rules:
- Maximum marks: $maxMarks
- Evaluate accuracy, relevance, and completeness
- Return ONLY an integer number between 0 and $maxMarks
- No explanation
- No symbols
''';

    final response = await agent.send(prompt);

    final output = response.output.toString().trim();

    final marks = int.tryParse(output);

    if (marks == null || marks < 0 || marks > maxMarks) {
      throw Exception('Invalid evaluation response: $output');
    }

    return marks;
  }
}
