import 'package:serverpod/server.dart';
import '../generated/protocol.dart';

class CourseEndpoint extends Endpoint {
  Future<Course> createCourse(
      Session session, {
        required int userId,
        required String name,
        required String instructions,
        required int duration,
        int? examCount,
      }) async {
    final course = Course(
      userId: userId,
      name: name,
      instructions: instructions,
      duration: duration,
      examCount: examCount,
      status: 'active',
      createdAt: DateTime.now(),
    );

    await Course.db.insertRow(session, course);
    return course;
  }

  Future<List<Course>> getUserCourses(
      Session session, {
      required int userId,
      }) async {
    return await Course.db.find(
      session,
      where: (c) => c.userId.equals(userId),
      orderBy: (c) => c.createdAt,
    );
  }

  Future<Course?> getCourseById(
      Session session, {
      required int userId,
      required int courseId,
      }) async {
    return await Course.db.findById(session, courseId);
  }

  Future<void> updateCourseStatus(
      Session session, {
        required int userId,
        required int courseId,
        required String status,
      }) async {
    final course = await Course.db.findById(session, courseId);
    if (course == null) return;

    course.status = status;
    await Course.db.updateRow(session, course);
  }

  Future<bool> deleteCourse(Session session, {required int userId, required int courseId}) async {
    final topics = await Topic.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
    );

    final topicIds = topics.map((t) => t.id!).toSet();

    if (topicIds.isNotEmpty) {
      await Content.db.deleteWhere(
        session,
        where: (c) => c.topicId.inSet(topicIds),
      );
    }
    await Topic.db.deleteWhere(
      session,
      where: (t) => t.courseId.equals(courseId),
    );

    final exams = await Exam.db.find(
      session,
      where: (e) => e.courseId.equals(courseId),
    );

    final examIds = exams.map((e) => e.id!).toSet();

    if (examIds.isNotEmpty) {
      await ExamContent.db.deleteWhere(
        session,
        where: (q) => q.examId.inSet(examIds),
      );
    }

    await Exam.db.deleteWhere(
      session,
      where: (e) => e.courseId.equals(courseId),
    );

    final result = await Course.db.deleteWhere(
      session,
      where: (c) => c.id.equals(courseId),
    );

    return result.isNotEmpty;
  }

}
