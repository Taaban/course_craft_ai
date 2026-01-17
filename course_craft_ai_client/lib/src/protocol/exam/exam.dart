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

abstract class Exam implements _i1.SerializableModel {
  Exam._({
    this.id,
    required this.courseId,
    required this.examName,
    required this.examDetail,
    required this.topic,
    required this.status,
  });

  factory Exam({
    int? id,
    required int courseId,
    required String examName,
    required String examDetail,
    required String topic,
    required String status,
  }) = _ExamImpl;

  factory Exam.fromJson(Map<String, dynamic> jsonSerialization) {
    return Exam(
      id: jsonSerialization['id'] as int?,
      courseId: jsonSerialization['courseId'] as int,
      examName: jsonSerialization['examName'] as String,
      examDetail: jsonSerialization['examDetail'] as String,
      topic: jsonSerialization['topic'] as String,
      status: jsonSerialization['status'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int courseId;

  String examName;

  String examDetail;

  String topic;

  String status;

  /// Returns a shallow copy of this [Exam]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Exam copyWith({
    int? id,
    int? courseId,
    String? examName,
    String? examDetail,
    String? topic,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Exam',
      if (id != null) 'id': id,
      'courseId': courseId,
      'examName': examName,
      'examDetail': examDetail,
      'topic': topic,
      'status': status,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExamImpl extends Exam {
  _ExamImpl({
    int? id,
    required int courseId,
    required String examName,
    required String examDetail,
    required String topic,
    required String status,
  }) : super._(
         id: id,
         courseId: courseId,
         examName: examName,
         examDetail: examDetail,
         topic: topic,
         status: status,
       );

  /// Returns a shallow copy of this [Exam]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Exam copyWith({
    Object? id = _Undefined,
    int? courseId,
    String? examName,
    String? examDetail,
    String? topic,
    String? status,
  }) {
    return Exam(
      id: id is int? ? id : this.id,
      courseId: courseId ?? this.courseId,
      examName: examName ?? this.examName,
      examDetail: examDetail ?? this.examDetail,
      topic: topic ?? this.topic,
      status: status ?? this.status,
    );
  }
}
