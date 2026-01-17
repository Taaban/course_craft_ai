import 'package:course_craft_ai_client/course_craft_ai_client.dart';
import 'package:course_craft_ai_flutter/features/exam/screens/exam_content_screen.dart';
import 'package:flutter/material.dart';

import '../../../main.dart';

class ExamList extends StatefulWidget {
  final int userId;
  final int courseId;
  const ExamList({super.key, required this.userId, required this.courseId});

  @override
  State<ExamList> createState() => _ExamListState();
}

class _ExamListState extends State<ExamList> {
  Course? _course;
  List<Exam>? _exams;
  bool _isLoading = true;
  bool _isGenerating = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    try {
      final course = await client.course.getCourseById(
        userId: widget.userId,
        courseId: widget.courseId,
      );
      if (course == null) {
        _showError('Course not found.');
        if (mounted) Navigator.of(context).pop();
        return;
      }

      final exams = await client.examList.getExamsByCourse(
        userId: widget.userId,
        courseId: widget.courseId,
      );

      setState(() {
        _course = course;
        _exams = exams;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      _showError('Error loading exam data: $e');
    }
  }

  Future<void> _generateExams() async {
    if (_course == null) return;

    if (_course!.examCount == null || _course!.examCount! <= 0) {
      _showError('Exam count must be a positive number to generate exams.');
      return;
    }

    setState(() => _isGenerating = true);
    try {
      // First, get the topics for the course
      final topics = await client.topics.getCourseTopics(
        userId: widget.userId,
        courseId: _course!.id!,
      );
      if (topics.isEmpty) {
        _showError('Cannot generate exams without topics.');
        return;
      }

      final topicStrings =
          topics.map((t) => '${t.topic}: ${t.instructions}').toList();

      final newExams = await client.examList.createExams(
        userId: widget.userId,
        courseId: _course!.id!,
        courseName: _course!.name,
        examCount: _course!.examCount!,
        topics: topicStrings,
      );
      setState(() {
        _exams = newExams;
      });
    } catch (e) {
      _showError('Error generating exams: $e');
    } finally {
      setState(() => _isGenerating = false);
    }
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_course?.name ?? 'Exams'),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_course == null) {
      return const Center(child: Text('Could not load course.'));
    }

    if (_exams == null || _exams!.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('No exams have been generated for this course yet.'),
            const SizedBox(height: 20),
            _isGenerating
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
                    onPressed: _generateExams,
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('Generate Exams with AI'),
                  ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: _exams!.length,
      itemBuilder: (context, index) {
        final exam = _exams![index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              child: Text((index + 1).toString()),
            ),
            title: Text(exam.examName),
            subtitle: Text(exam.topic.toString()),
            trailing: Text(
              exam.status,
              style: TextStyle(
                color:
                    exam.status.toLowerCase() == 'passed' ? Colors.green : null,
                fontSize: 15,
              ),
            ),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExamContentScreen(
                    userId: widget.userId,
                    examId: exam.id!,
                    courseName: _course!.name,
                    examDetail: exam.examDetail,
                  ),
                ),
              );
              _loadData();
            },
          ),
        );
      },
    );
  }
}
