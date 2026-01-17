/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'content/course_content.dart' as _i2;
import 'content/exam_content.dart' as _i3;
import 'courses/courses.dart' as _i4;
import 'exam/exam.dart' as _i5;
import 'profile/profile.dart' as _i6;
import 'quiz/quiz.dart' as _i7;
import 'register/login.dart' as _i8;
import 'topics/topics.dart' as _i9;
import 'package:course_craft_ai_client/src/protocol/content/exam_content.dart'
    as _i10;
import 'package:course_craft_ai_client/src/protocol/courses/courses.dart'
    as _i11;
import 'package:course_craft_ai_client/src/protocol/exam/exam.dart' as _i12;
import 'package:course_craft_ai_client/src/protocol/quiz/quiz.dart' as _i13;
import 'package:course_craft_ai_client/src/protocol/topics/topics.dart' as _i14;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i15;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i16;
export 'content/course_content.dart';
export 'content/exam_content.dart';
export 'courses/courses.dart';
export 'exam/exam.dart';
export 'profile/profile.dart';
export 'quiz/quiz.dart';
export 'register/login.dart';
export 'topics/topics.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.Content) {
      return _i2.Content.fromJson(data) as T;
    }
    if (t == _i3.ExamContent) {
      return _i3.ExamContent.fromJson(data) as T;
    }
    if (t == _i4.Course) {
      return _i4.Course.fromJson(data) as T;
    }
    if (t == _i5.Exam) {
      return _i5.Exam.fromJson(data) as T;
    }
    if (t == _i6.Profile) {
      return _i6.Profile.fromJson(data) as T;
    }
    if (t == _i7.QuizQuestion) {
      return _i7.QuizQuestion.fromJson(data) as T;
    }
    if (t == _i8.User) {
      return _i8.User.fromJson(data) as T;
    }
    if (t == _i9.Topic) {
      return _i9.Topic.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Content?>()) {
      return (data != null ? _i2.Content.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.ExamContent?>()) {
      return (data != null ? _i3.ExamContent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.Course?>()) {
      return (data != null ? _i4.Course.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.Exam?>()) {
      return (data != null ? _i5.Exam.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Profile?>()) {
      return (data != null ? _i6.Profile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.QuizQuestion?>()) {
      return (data != null ? _i7.QuizQuestion.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.User?>()) {
      return (data != null ? _i8.User.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Topic?>()) {
      return (data != null ? _i9.Topic.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i10.ExamContent>) {
      return (data as List)
              .map((e) => deserialize<_i10.ExamContent>(e))
              .toList()
          as T;
    }
    if (t == List<_i11.Course>) {
      return (data as List).map((e) => deserialize<_i11.Course>(e)).toList()
          as T;
    }
    if (t == List<_i12.Exam>) {
      return (data as List).map((e) => deserialize<_i12.Exam>(e)).toList() as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == _i1.getType<List<String>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<String>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i13.QuizQuestion>) {
      return (data as List)
              .map((e) => deserialize<_i13.QuizQuestion>(e))
              .toList()
          as T;
    }
    if (t == List<int>) {
      return (data as List).map((e) => deserialize<int>(e)).toList() as T;
    }
    if (t == List<_i14.Topic>) {
      return (data as List).map((e) => deserialize<_i14.Topic>(e)).toList()
          as T;
    }
    try {
      return _i15.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i16.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.Content => 'Content',
      _i3.ExamContent => 'ExamContent',
      _i4.Course => 'Course',
      _i5.Exam => 'Exam',
      _i6.Profile => 'Profile',
      _i7.QuizQuestion => 'QuizQuestion',
      _i8.User => 'User',
      _i9.Topic => 'Topic',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst(
        'course_craft_ai.',
        '',
      );
    }

    switch (data) {
      case _i2.Content():
        return 'Content';
      case _i3.ExamContent():
        return 'ExamContent';
      case _i4.Course():
        return 'Course';
      case _i5.Exam():
        return 'Exam';
      case _i6.Profile():
        return 'Profile';
      case _i7.QuizQuestion():
        return 'QuizQuestion';
      case _i8.User():
        return 'User';
      case _i9.Topic():
        return 'Topic';
    }
    className = _i15.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i16.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Content') {
      return deserialize<_i2.Content>(data['data']);
    }
    if (dataClassName == 'ExamContent') {
      return deserialize<_i3.ExamContent>(data['data']);
    }
    if (dataClassName == 'Course') {
      return deserialize<_i4.Course>(data['data']);
    }
    if (dataClassName == 'Exam') {
      return deserialize<_i5.Exam>(data['data']);
    }
    if (dataClassName == 'Profile') {
      return deserialize<_i6.Profile>(data['data']);
    }
    if (dataClassName == 'QuizQuestion') {
      return deserialize<_i7.QuizQuestion>(data['data']);
    }
    if (dataClassName == 'User') {
      return deserialize<_i8.User>(data['data']);
    }
    if (dataClassName == 'Topic') {
      return deserialize<_i9.Topic>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i15.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i16.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }
}
