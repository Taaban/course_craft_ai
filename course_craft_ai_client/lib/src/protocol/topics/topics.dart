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

abstract class Topic implements _i1.SerializableModel {
  Topic._({
    this.id,
    required this.courseId,
    required this.topic,
    required this.day,
    required this.instructions,
    required this.createdAt,
    required this.status,
  });

  factory Topic({
    int? id,
    required int courseId,
    required String topic,
    required int day,
    required String instructions,
    required DateTime createdAt,
    required String status,
  }) = _TopicImpl;

  factory Topic.fromJson(Map<String, dynamic> jsonSerialization) {
    return Topic(
      id: jsonSerialization['id'] as int?,
      courseId: jsonSerialization['courseId'] as int,
      topic: jsonSerialization['topic'] as String,
      day: jsonSerialization['day'] as int,
      instructions: jsonSerialization['instructions'] as String,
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

  int courseId;

  String topic;

  int day;

  String instructions;

  DateTime createdAt;

  String status;

  /// Returns a shallow copy of this [Topic]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Topic copyWith({
    int? id,
    int? courseId,
    String? topic,
    int? day,
    String? instructions,
    DateTime? createdAt,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Topic',
      if (id != null) 'id': id,
      'courseId': courseId,
      'topic': topic,
      'day': day,
      'instructions': instructions,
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

class _TopicImpl extends Topic {
  _TopicImpl({
    int? id,
    required int courseId,
    required String topic,
    required int day,
    required String instructions,
    required DateTime createdAt,
    required String status,
  }) : super._(
         id: id,
         courseId: courseId,
         topic: topic,
         day: day,
         instructions: instructions,
         createdAt: createdAt,
         status: status,
       );

  /// Returns a shallow copy of this [Topic]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Topic copyWith({
    Object? id = _Undefined,
    int? courseId,
    String? topic,
    int? day,
    String? instructions,
    DateTime? createdAt,
    String? status,
  }) {
    return Topic(
      id: id is int? ? id : this.id,
      courseId: courseId ?? this.courseId,
      topic: topic ?? this.topic,
      day: day ?? this.day,
      instructions: instructions ?? this.instructions,
      createdAt: createdAt ?? this.createdAt,
      status: status ?? this.status,
    );
  }
}
