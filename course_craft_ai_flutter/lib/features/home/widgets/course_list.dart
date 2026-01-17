import 'package:flutter/material.dart';
import 'package:course_craft_ai_client/course_craft_ai_client.dart';
import '../../topic/screens/topic_list_screen.dart';

class CoursesList extends StatelessWidget {
  final int userId;
  final List<Course> courses;
  final bool loading;
  final Future<void> Function() onReload;
  final void Function(int courseId) onDeleteCourse;

  const CoursesList({
    super.key,
    required this.userId,
    required this.courses,
    required this.loading,
    required this.onReload,
    required this.onDeleteCourse,
  });

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (courses.isEmpty) {
      return const Center(child: Text('No courses yet'));
    }

    return ListView.builder(
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
          child: ListTile(
            title: Text(course.name),
            subtitle: Text(
              course.status,
              style: TextStyle(
                color: course.status.toLowerCase() == 'completed'
                    ? Colors.green
                    : null,
              ),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () => onDeleteCourse(course.id!),
            ),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => TopicList(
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
