import 'package:course_craft_ai_client/course_craft_ai_client.dart';
import 'package:flutter/material.dart';

import '../../../main.dart';

class ExamContentScreen extends StatefulWidget {
  final int userId;
  final int examId;
  final String courseName;
  final String examDetail;

  const ExamContentScreen({
    super.key,
    required this.userId,
    required this.examId,
    required this.courseName,
    required this.examDetail,
  });

  @override
  State<ExamContentScreen> createState() => _ExamContentScreenState();
}

class _ExamContentScreenState extends State<ExamContentScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  List<ExamContent>? _questions;
  bool _loading = false;

  final Map<int, int> _objectiveAnswers = {};
  final Map<int, String> _subjectiveAnswers = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadExam();
  }

  Future<void> _loadExam() async {
    setState(() => _loading = true);

    try {
      final questions = await client.exam.getExam(
        userId: widget.userId,
        examId: widget.examId,
      );

      setState(() {
        _questions = questions.isEmpty ? null : questions;
        _loading = false;
      });
    } catch (e) {
      _loading = false;
      _showError('Failed to load exam');
    }
  }

  // ---------------------------
  // Generate Exam
  // ---------------------------
  Future<void> _generateExam() async {
    setState(() => _loading = true);

    try {
      await client.exam.generateExam(
        userId: widget.userId,
        examId: widget.examId,
        courseName: widget.courseName,
        examDetail: widget.examDetail,
        objectiveCount: 5,
        shortCount: 2,
        longCount: 1,
      );

      await _loadExam();
    } catch (e) {
      setState(() => _loading = false);
      _showError('Failed to generate exam: $e');
    }
  }

  void _showResultDialog(
    int objectiveMarks,
    int subjectiveMarks,
    int totalMarks,
  ) {
    final obtained = objectiveMarks + subjectiveMarks;
    final percentage = ((obtained / totalMarks) * 100).round();

    final passed = percentage >= 50;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => AlertDialog(
        title: const Text('Exam Result'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _resultRow('Objective Marks', objectiveMarks),
            _resultRow('Subjective Marks', subjectiveMarks),
            _resultRow('Total Marks', '$obtained / $totalMarks'),
            const Divider(),
            Text(
              'Percentage: $percentage%',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              passed ? '✅ PASSED' : '❌ FAILED',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: passed ? Colors.green : Colors.red,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () async {
              Navigator.pop(context);

              if (passed) {
                try {
                  await client.examList.examPass(
                    userId: widget.userId,
                    examId: widget.examId,
                  );
                } catch (_) {
                  // silent fail (exam already passed / network issue)
                }
              }
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Widget _resultRow(String label, Object value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(
            value.toString(),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Future<void> _submitExam() async {
    setState(() => _loading = true);

    int objectiveMarks = 0;
    int subjectiveMarks = 0;

    try {
      // ---------- Objective ----------
      final objectiveQs = _filter('objective');
      for (final q in objectiveQs) {
        final selected = _objectiveAnswers[q.id];
        if (selected != null && selected == q.correctIndex) {
          objectiveMarks += 1;
        }
      }

      // ---------- Short ----------
      final shortQs = _filter('short');
      for (final q in shortQs) {
        final answer = _subjectiveAnswers[q.id] ?? '';
        if (answer.trim().isEmpty) continue;

        final marks = await client.exam.evaluateSubjectiveAnswer(
          userId: widget.userId,
          question: q.question,
          studentAnswer: answer,
          maxMarks: 3,
        );

        subjectiveMarks += marks;
      }

      // ---------- Long ----------
      final longQs = _filter('long');
      for (final q in longQs) {
        final answer = _subjectiveAnswers[q.id] ?? '';
        if (answer.trim().isEmpty) continue;

        final marks = await client.exam.evaluateSubjectiveAnswer(
          userId: widget.userId,
          question: q.question,
          studentAnswer: answer,
          maxMarks: 10,
        );

        subjectiveMarks += marks;
      }

      setState(() => _loading = false);

      _showResultDialog(
        objectiveMarks,
        subjectiveMarks,
        21,
      );
    } catch (e) {
      setState(() => _loading = false);
      _showError('Failed to submit exam');
    }
  }

  List<ExamContent> _filter(String type) {
    return _questions?.where((q) => q.questionType == type).toList() ?? [];
  }

  void _showError(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Exam'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Objective'),
            Tab(text: 'Short'),
            Tab(text: 'Long'),
          ],
        ),
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [
                KeepAliveWrapper(child: _buildObjectiveTab()),
                KeepAliveWrapper(child: _buildSubjectiveTab('short')),
                KeepAliveWrapper(child: _buildSubjectiveTab('long')),
              ],
            ),
      bottomNavigationBar: _questions == null
          ? null
          : Padding(
              padding: const EdgeInsets.all(12),
              child: ElevatedButton(
                onPressed: _submitExam,
                child: const Text('Submit Exam'),
              ),
            ),
    );
  }

  // ===========================
  // Objective Tab
  // ===========================
  Widget _buildObjectiveTab() {
    final questions = _filter('objective');

    if (_questions == null) {
      return _buildGenerateButton();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: questions.length,
      itemBuilder: (_, i) {
        final q = questions[i];

        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Q${i + 1}. ${q.question}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                ...List.generate(q.options!.length, (opt) {
                  return RadioListTile<int>(
                    value: opt,
                    groupValue: _objectiveAnswers[q.id],
                    onChanged: (v) {
                      setState(() {
                        _objectiveAnswers[q.id!] = v!;
                      });
                    },
                    title: Text(q.options![opt]),
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  // ===========================
  // Subjective Tabs
  // ===========================
  Widget _buildSubjectiveTab(String type) {
    final questions = _filter(type);

    if (_questions == null) {
      return _buildGenerateButton();
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: questions.length,
      itemBuilder: (_, i) {
        final q = questions[i];

        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Q${i + 1}. ${q.question}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                TextField(
                  minLines: type == 'long' ? 4 : 2,
                  maxLines: null,
                  onChanged: (v) {
                    _subjectiveAnswers[q.id!] = v;
                  },
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Write your answer...',
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // ===========================
  // Generate Button
  // ===========================
  Widget _buildGenerateButton() {
    return Center(
      child: ElevatedButton.icon(
        icon: const Icon(Icons.auto_awesome),
        label: const Text('Generate Exam'),
        onPressed: _generateExam,
      ),
    );
  }
}

class KeepAliveWrapper extends StatefulWidget {
  final Widget child;
  const KeepAliveWrapper({super.key, required this.child});

  @override
  State<KeepAliveWrapper> createState() => _KeepAliveWrapperState();
}

class _KeepAliveWrapperState extends State<KeepAliveWrapper>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
