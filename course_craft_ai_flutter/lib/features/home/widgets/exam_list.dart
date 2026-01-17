import 'package:flutter/material.dart';
import 'package:course_craft_ai_client/course_craft_ai_client.dart';
import '../../exam/screens/exam_list_screen.dart';

class ExamsList extends StatelessWidget {
  final int userId;
  final List<Course> courses;
  final bool loading;
  final Future<void> Function() onReload;

  const ExamsList({
    super.key,
    required this.userId,
    required this.courses,
    required this.loading,
    required this.onReload,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final coursesWithExams =
    courses.where((c) => (c.examCount ?? 0) > 0).toList();

    if (coursesWithExams.isEmpty) {
      return const Center(child: Text('No exams found for any course'));
    }

    return ListView.builder(
      itemCount: coursesWithExams.length,
      itemBuilder: (context, index) {
        final course = coursesWithExams[index];

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
          child: ListTile(
            title: Text('Course Name: ${course.name}'),
            trailing: Text('Exams: ${course.examCount}'),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ExamList(
                    userId: userId,
                    courseId: course.id!,
                  ),
                ),
              );
              await onReload();
            },
          ),
        );
      },
    );
  }
}
