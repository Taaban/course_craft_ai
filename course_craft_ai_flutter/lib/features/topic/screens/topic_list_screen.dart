import 'package:course_craft_ai_client/course_craft_ai_client.dart';
import 'package:course_craft_ai_flutter/features/topic/screens/topic_content_screen.dart';
import 'package:flutter/material.dart';

import '../../../main.dart';

class TopicList extends StatefulWidget {
  final int userId;
  final int courseId;
  const TopicList({super.key, required this.userId, required this.courseId});

  @override
  State<TopicList> createState() => _TopicListState();
}

class _TopicListState extends State<TopicList> {
  Course? _course;
  List<Topic>? _topics;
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

      final topics = await client.topics.getCourseTopics(
        userId: widget.userId,
        courseId: widget.courseId,
      );

      setState(() {
        _course = course;
        _topics = topics;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      _showError('Error loading course data: $e');
    }
  }

  Future<void> _generateTopics() async {
    if (_course == null) return;

    setState(() => _isGenerating = true);
    try {
      final newTopics = await client.topics.createTopics(
        userId: widget.userId,
        courseId: _course!.id!,
        courseName: _course!.name,
        courseDuration: _course!.duration,
        instructions: _course!.instructions,
      );
      setState(() {
        _topics = newTopics;
      });
    } catch (e) {
      _showError('Error generating topics: $e');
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
        title: Text(_course?.name ?? 'Course Details'),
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

    if (_topics == null || _topics!.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('No topics have been generated for this course yet.'),
            const SizedBox(height: 20),
            _isGenerating
                ? const CircularProgressIndicator()
                : ElevatedButton.icon(
                    onPressed: _generateTopics,
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('Generate Topics with AI'),
                  ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: _topics!.length,
      itemBuilder: (context, index) {
        final topic = _topics![index];
        return Card(
          child: ListTile(
            leading: CircleAvatar(
              child: Text(topic.day.toString()),
            ),
            title: Text(topic.topic),
            subtitle: Text(
              topic.status,
              style: TextStyle(
                color: topic.status.toLowerCase() == 'completed'
                    ? Colors.green
                    : null,
              ),
            ),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TopicContentScreen(
                    userId: widget.userId,
                    topicId: topic.id!,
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
