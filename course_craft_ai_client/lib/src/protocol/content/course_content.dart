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

abstract class Content implements _i1.SerializableModel {
  Content._({
    this.id,
    required this.topicId,
    required this.body,
    required this.createdAt,
  });

  factory Content({
    int? id,
    required int topicId,
    required String body,
    required DateTime createdAt,
  }) = _ContentImpl;

  factory Content.fromJson(Map<String, dynamic> jsonSerialization) {
    return Content(
      id: jsonSerialization['id'] as int?,
      topicId: jsonSerialization['topicId'] as int,
      body: jsonSerialization['body'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int topicId;

  String body;

  DateTime createdAt;

  /// Returns a shallow copy of this [Content]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Content copyWith({
    int? id,
    int? topicId,
    String? body,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Content',
      if (id != null) 'id': id,
      'topicId': topicId,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ContentImpl extends Content {
  _ContentImpl({
    int? id,
    required int topicId,
    required String body,
    required DateTime createdAt,
  }) : super._(
         id: id,
         topicId: topicId,
         body: body,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Content]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Content copyWith({
    Object? id = _Undefined,
    int? topicId,
    String? body,
    DateTime? createdAt,
  }) {
    return Content(
      id: id is int? ? id : this.id,
      topicId: topicId ?? this.topicId,
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
