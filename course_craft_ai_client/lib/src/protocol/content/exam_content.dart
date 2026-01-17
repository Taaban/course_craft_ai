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
import 'package:course_craft_ai_client/src/protocol/protocol.dart' as _i2;

abstract class ExamContent implements _i1.SerializableModel {
  ExamContent._({
    this.id,
    required this.examId,
    required this.question,
    required this.questionType,
    this.options,
    this.correctIndex,
  });

  factory ExamContent({
    int? id,
    required int examId,
    required String question,
    required String questionType,
    List<String>? options,
    int? correctIndex,
  }) = _ExamContentImpl;

  factory ExamContent.fromJson(Map<String, dynamic> jsonSerialization) {
    return ExamContent(
      id: jsonSerialization['id'] as int?,
      examId: jsonSerialization['examId'] as int,
      question: jsonSerialization['question'] as String,
      questionType: jsonSerialization['questionType'] as String,
      options: jsonSerialization['options'] == null
          ? null
          : _i2.Protocol().deserialize<List<String>>(
              jsonSerialization['options'],
            ),
      correctIndex: jsonSerialization['correctIndex'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int examId;

  String question;

  String questionType;

  List<String>? options;

  int? correctIndex;

  /// Returns a shallow copy of this [ExamContent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ExamContent copyWith({
    int? id,
    int? examId,
    String? question,
    String? questionType,
    List<String>? options,
    int? correctIndex,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ExamContent',
      if (id != null) 'id': id,
      'examId': examId,
      'question': question,
      'questionType': questionType,
      if (options != null) 'options': options?.toJson(),
      if (correctIndex != null) 'correctIndex': correctIndex,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ExamContentImpl extends ExamContent {
  _ExamContentImpl({
    int? id,
    required int examId,
    required String question,
    required String questionType,
    List<String>? options,
    int? correctIndex,
  }) : super._(
         id: id,
         examId: examId,
         question: question,
         questionType: questionType,
         options: options,
         correctIndex: correctIndex,
       );

  /// Returns a shallow copy of this [ExamContent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ExamContent copyWith({
    Object? id = _Undefined,
    int? examId,
    String? question,
    String? questionType,
    Object? options = _Undefined,
    Object? correctIndex = _Undefined,
  }) {
    return ExamContent(
      id: id is int? ? id : this.id,
      examId: examId ?? this.examId,
      question: question ?? this.question,
      questionType: questionType ?? this.questionType,
      options: options is List<String>?
          ? options
          : this.options?.map((e0) => e0).toList(),
      correctIndex: correctIndex is int? ? correctIndex : this.correctIndex,
    );
  }
}
