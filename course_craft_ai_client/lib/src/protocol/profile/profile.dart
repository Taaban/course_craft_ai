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

abstract class Profile implements _i1.SerializableModel {
  Profile._({
    this.id,
    required this.userId,
    required this.fullName,
    this.bio,
    required this.geminiApiKey,
    required this.createdAt,
  });

  factory Profile({
    int? id,
    required int userId,
    required String fullName,
    String? bio,
    required String geminiApiKey,
    required DateTime createdAt,
  }) = _ProfileImpl;

  factory Profile.fromJson(Map<String, dynamic> jsonSerialization) {
    return Profile(
      id: jsonSerialization['id'] as int?,
      userId: jsonSerialization['userId'] as int,
      fullName: jsonSerialization['fullName'] as String,
      bio: jsonSerialization['bio'] as String?,
      geminiApiKey: jsonSerialization['geminiApiKey'] as String,
      createdAt: _i1.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int userId;

  String fullName;

  String? bio;

  String geminiApiKey;

  DateTime createdAt;

  /// Returns a shallow copy of this [Profile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Profile copyWith({
    int? id,
    int? userId,
    String? fullName,
    String? bio,
    String? geminiApiKey,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Profile',
      if (id != null) 'id': id,
      'userId': userId,
      'fullName': fullName,
      if (bio != null) 'bio': bio,
      'geminiApiKey': geminiApiKey,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ProfileImpl extends Profile {
  _ProfileImpl({
    int? id,
    required int userId,
    required String fullName,
    String? bio,
    required String geminiApiKey,
    required DateTime createdAt,
  }) : super._(
         id: id,
         userId: userId,
         fullName: fullName,
         bio: bio,
         geminiApiKey: geminiApiKey,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Profile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Profile copyWith({
    Object? id = _Undefined,
    int? userId,
    String? fullName,
    Object? bio = _Undefined,
    String? geminiApiKey,
    DateTime? createdAt,
  }) {
    return Profile(
      id: id is int? ? id : this.id,
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      bio: bio is String? ? bio : this.bio,
      geminiApiKey: geminiApiKey ?? this.geminiApiKey,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
