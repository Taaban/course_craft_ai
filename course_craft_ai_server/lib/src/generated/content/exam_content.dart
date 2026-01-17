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
import 'package:serverpod/serverpod.dart' as _i1;
import 'package:course_craft_ai_server/src/generated/protocol.dart' as _i2;

abstract class ExamContent
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = ExamContentTable();

  static const db = ExamContentRepository._();

  @override
  int? id;

  int examId;

  String question;

  String questionType;

  List<String>? options;

  int? correctIndex;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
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

  static ExamContentInclude include() {
    return ExamContentInclude._();
  }

  static ExamContentIncludeList includeList({
    _i1.WhereExpressionBuilder<ExamContentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ExamContentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ExamContentTable>? orderByList,
    ExamContentInclude? include,
  }) {
    return ExamContentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExamContent.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(ExamContent.t),
      include: include,
    );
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

class ExamContentUpdateTable extends _i1.UpdateTable<ExamContentTable> {
  ExamContentUpdateTable(super.table);

  _i1.ColumnValue<int, int> examId(int value) => _i1.ColumnValue(
    table.examId,
    value,
  );

  _i1.ColumnValue<String, String> question(String value) => _i1.ColumnValue(
    table.question,
    value,
  );

  _i1.ColumnValue<String, String> questionType(String value) => _i1.ColumnValue(
    table.questionType,
    value,
  );

  _i1.ColumnValue<List<String>, List<String>> options(List<String>? value) =>
      _i1.ColumnValue(
        table.options,
        value,
      );

  _i1.ColumnValue<int, int> correctIndex(int? value) => _i1.ColumnValue(
    table.correctIndex,
    value,
  );
}

class ExamContentTable extends _i1.Table<int?> {
  ExamContentTable({super.tableRelation}) : super(tableName: 'exam_content') {
    updateTable = ExamContentUpdateTable(this);
    examId = _i1.ColumnInt(
      'examId',
      this,
    );
    question = _i1.ColumnString(
      'question',
      this,
    );
    questionType = _i1.ColumnString(
      'questionType',
      this,
    );
    options = _i1.ColumnSerializable<List<String>>(
      'options',
      this,
    );
    correctIndex = _i1.ColumnInt(
      'correctIndex',
      this,
    );
  }

  late final ExamContentUpdateTable updateTable;

  late final _i1.ColumnInt examId;

  late final _i1.ColumnString question;

  late final _i1.ColumnString questionType;

  late final _i1.ColumnSerializable<List<String>> options;

  late final _i1.ColumnInt correctIndex;

  @override
  List<_i1.Column> get columns => [
    id,
    examId,
    question,
    questionType,
    options,
    correctIndex,
  ];
}

class ExamContentInclude extends _i1.IncludeObject {
  ExamContentInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => ExamContent.t;
}

class ExamContentIncludeList extends _i1.IncludeList {
  ExamContentIncludeList._({
    _i1.WhereExpressionBuilder<ExamContentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(ExamContent.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => ExamContent.t;
}

class ExamContentRepository {
  const ExamContentRepository._();

  /// Returns a list of [ExamContent]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<ExamContent>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ExamContentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ExamContentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ExamContentTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<ExamContent>(
      where: where?.call(ExamContent.t),
      orderBy: orderBy?.call(ExamContent.t),
      orderByList: orderByList?.call(ExamContent.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [ExamContent] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<ExamContent?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ExamContentTable>? where,
    int? offset,
    _i1.OrderByBuilder<ExamContentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ExamContentTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<ExamContent>(
      where: where?.call(ExamContent.t),
      orderBy: orderBy?.call(ExamContent.t),
      orderByList: orderByList?.call(ExamContent.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [ExamContent] by its [id] or null if no such row exists.
  Future<ExamContent?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<ExamContent>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [ExamContent]s in the list and returns the inserted rows.
  ///
  /// The returned [ExamContent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<ExamContent>> insert(
    _i1.Session session,
    List<ExamContent> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<ExamContent>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [ExamContent] and returns the inserted row.
  ///
  /// The returned [ExamContent] will have its `id` field set.
  Future<ExamContent> insertRow(
    _i1.Session session,
    ExamContent row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<ExamContent>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [ExamContent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<ExamContent>> update(
    _i1.Session session,
    List<ExamContent> rows, {
    _i1.ColumnSelections<ExamContentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<ExamContent>(
      rows,
      columns: columns?.call(ExamContent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExamContent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<ExamContent> updateRow(
    _i1.Session session,
    ExamContent row, {
    _i1.ColumnSelections<ExamContentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<ExamContent>(
      row,
      columns: columns?.call(ExamContent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [ExamContent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<ExamContent?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<ExamContentUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<ExamContent>(
      id,
      columnValues: columnValues(ExamContent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [ExamContent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<ExamContent>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<ExamContentUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ExamContentTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ExamContentTable>? orderBy,
    _i1.OrderByListBuilder<ExamContentTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<ExamContent>(
      columnValues: columnValues(ExamContent.t.updateTable),
      where: where(ExamContent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(ExamContent.t),
      orderByList: orderByList?.call(ExamContent.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [ExamContent]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<ExamContent>> delete(
    _i1.Session session,
    List<ExamContent> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<ExamContent>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [ExamContent].
  Future<ExamContent> deleteRow(
    _i1.Session session,
    ExamContent row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<ExamContent>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<ExamContent>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ExamContentTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<ExamContent>(
      where: where(ExamContent.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ExamContentTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<ExamContent>(
      where: where?.call(ExamContent.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
