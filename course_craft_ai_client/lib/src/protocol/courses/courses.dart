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

abstract class Course implements _i1.SerializableModel {
  Course._({
    this.id,
    required this.userId,
    required this.name,
    required this.instructions,
    required this.duration,
    this.examCount,
    required this.createdAt,
    required this.status,
  });

  factory Course({
    int? id,
    required int userId,
    required String name,
    required String instructions,
    required int duration,
    int? examCount,
    required DateTime createdAt,
    required String status,
  }) = _CourseImpl;

  factory Course.fromJson(Map<String, dynamic> jsonSerialization) {
    return Course(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      name: jsonSerialization['name'] as String,
      instructions: jsonSerialization['instructions'] as String,
      duration: jsonSerialization['duration'] as int,
      examCount: jsonSerialization['examCount'] as int?,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      status: jsonSerialization['status'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String name;

  String instructions;

  int duration;

  int? examCount;

  DateTime createdAt;

  String status;

  /// Returns a shallow copy of this [Course]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Course copyWith({
    int? id,
    int? userId,
    String? name,
    String? instructions,
    int? duration,
    int? examCount,
    DateTime? createdAt,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Course',
      if (id != null) 'id': id,
      'userId': userId,
      'name': name,
      'instructions': instructions,
      'duration': duration,
      if (examCount != null) 'examCount': examCount,
      'createdAt': createdAt.toJson(),
      'status': status,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseImpl extends Course {
  _CourseImpl({
    int? id,
    required int userId,
    required String name,
    required String instructions,
    required int duration,
    int? examCount,
    required DateTime createdAt,
    required String status,
  }) : super._(
         id: id,
         userId: userId,
         name: name,
         instructions: instructions,
         duration: duration,
         examCount: examCount,
         createdAt: createdAt,
         status: status,
       );

  /// Returns a shallow copy of this [Course]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Course copyWith({
    Object? id = _Undefined,
    int? userId,
    String? name,
    String? instructions,
    int? duration,
    Object? examCount = _Undefined,
    DateTime? createdAt,
    String? status,
  }) {
    return Course(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      instructions: instructions ?? this.instructions,
      duration: duration ?? this.duration,
      examCount: examCount is int? ? examCount : this.examCount,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
    );
  }
}
