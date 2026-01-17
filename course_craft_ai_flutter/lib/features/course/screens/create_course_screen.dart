import 'dart:math';

import 'package:flutter/material.dart';

import '../../../main.dart';

class CreateCourseScreen extends StatefulWidget {
  final int userId;
  const CreateCourseScreen({super.key, required this.userId});

  @override
  State<CreateCourseScreen> createState() => _CreateCourseScreenState();
}

class _CreateCourseScreenState extends State<CreateCourseScreen> {
  final _courseNameController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _durationController = TextEditingController();
  int _selectedExamCount = 0;

  @override
  void initState() {
    super.initState();
    _durationController.addListener(_updateExamCountOptions);
  }

  @override
  void dispose() {
    _courseNameController.dispose();
    _instructionsController.dispose();
    _durationController.removeListener(_updateExamCountOptions);
    _durationController.dispose();
    super.dispose();
  }

  int _calculateMaxExams(int duration) {
    if (duration <= 0) return 0;
    // Logic based on user request: e.g., 5 days -> 2 exams, 10 days -> 4 exams, max 5 exams.
    // This is approximated by (duration / 2.5), capped at 5.
    return min(5, (duration / 2.5).floor());
  }

  void _updateExamCountOptions() {
    final duration = int.tryParse(_durationController.text) ?? 0;
    final maxExams = _calculateMaxExams(duration);
    setState(() {
      if (_selectedExamCount > maxExams) {
        _selectedExamCount = maxExams;
      }
    });
  }

  void _showError(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _createCourse() async {
    final name = _courseNameController.text.trim();
    final instructions = _instructionsController.text.trim();
    final duration = int.tryParse(_durationController.text);

    if (name.length < 5 || name.length > 50) {
      _showError('Course name must be between 5 and 50 characters.');
      return;
    }

    if (instructions.length < 10 || instructions.length > 500) {
      _showError('Instructions must be between 10 and 500 characters.');
      return;
    }

    if (duration == null || duration <= 0 || duration > 15) {
      _showError('Duration must be a number between 1 and 15 days.');
      return;
    }

    final maxExams = _calculateMaxExams(duration);
    if (_selectedExamCount > maxExams) {
      _showError(
          'For a $duration-day course, the maximum number of exams is $maxExams.');
      return;
    }

    try {
      await client.course.createCourse(
        userId: widget.userId,
        name: name,
        instructions: instructions,
        duration: duration,
        examCount: _selectedExamCount,
      );

      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        _showError('Error creating course: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final duration = int.tryParse(_durationController.text) ?? 0;
    final maxExams = _calculateMaxExams(duration);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Create Course'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _courseNameController,
              decoration: const InputDecoration(
                labelText: 'Course Name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _instructionsController,
              decoration: const InputDecoration(
                labelText: 'Instructions',
                border: OutlineInputBorder(),
              ),
              minLines: 3,
              maxLines: 5,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _durationController,
              decoration: const InputDecoration(
                labelText: 'Duration (in days)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<int>(
              value: _selectedExamCount,
              decoration: const InputDecoration(
                labelText: 'Number of Exams',
                border: OutlineInputBorder(),
              ),
              items:
                  List.generate(maxExams + 1, (index) => index).map((int value) {
                return DropdownMenuItem<int>(
                  value: value,
                  child: Text(value.toString()),
                );
              }).toList(),
              onChanged: (int? newValue) {
                setState(() {
                  _selectedExamCount = newValue!;
                });
              },
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _createCourse,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Create Course'),
            ),
          ],
        ),
      ),
    );
  }
}
