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

abstract class Content
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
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

  static final t = ContentTable();

  static const db = ContentRepository._();

  @override
  int? id;

  int topicId;

  String body;

  DateTime createdAt;

  @override
  _i1.Table<int?> get table => t;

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
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Content',
      if (id != null) 'id': id,
      'topicId': topicId,
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  static ContentInclude include() {
    return ContentInclude._();
  }

  static ContentIncludeList includeList({
    _i1.WhereExpressionBuilder<ContentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ContentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ContentTable>? orderByList,
    ContentInclude? include,
  }) {
    return ContentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Content.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Content.t),
      include: include,
    );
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

class ContentUpdateTable extends _i1.UpdateTable<ContentTable> {
  ContentUpdateTable(super.table);

  _i1.ColumnValue<int, int> topicId(int value) => _i1.ColumnValue(
    table.topicId,
    value,
  );

  _i1.ColumnValue<String, String> body(String value) => _i1.ColumnValue(
    table.body,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class ContentTable extends _i1.Table<int?> {
  ContentTable({super.tableRelation}) : super(tableName: 'contents') {
    updateTable = ContentUpdateTable(this);
    topicId = _i1.ColumnInt(
      'topicId',
      this,
    );
    body = _i1.ColumnString(
      'body',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final ContentUpdateTable updateTable;

  late final _i1.ColumnInt topicId;

  late final _i1.ColumnString body;

  late final _i1.ColumnDateTime createdAt;

  @override
  List<_i1.Column> get columns => [
    id,
    topicId,
    body,
    createdAt,
  ];
}

class ContentInclude extends _i1.IncludeObject {
  ContentInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Content.t;
}

class ContentIncludeList extends _i1.IncludeList {
  ContentIncludeList._({
    _i1.WhereExpressionBuilder<ContentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Content.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Content.t;
}

class ContentRepository {
  const ContentRepository._();

  /// Returns a list of [Content]s matching the given query parameters.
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
  Future<List<Content>> find(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ContentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ContentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ContentTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.find<Content>(
      where: where?.call(Content.t),
      orderBy: orderBy?.call(Content.t),
      orderByList: orderByList?.call(Content.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Returns the first matching [Content] matching the given query parameters.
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
  Future<Content?> findFirstRow(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ContentTable>? where,
    int? offset,
    _i1.OrderByBuilder<ContentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<ContentTable>? orderByList,
    _i1.Transaction? transaction,
  }) async {
    return session.db.findFirstRow<Content>(
      where: where?.call(Content.t),
      orderBy: orderBy?.call(Content.t),
      orderByList: orderByList?.call(Content.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
    );
  }

  /// Finds a single [Content] by its [id] or null if no such row exists.
  Future<Content?> findById(
    _i1.Session session,
    int id, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.findById<Content>(
      id,
      transaction: transaction,
    );
  }

  /// Inserts all [Content]s in the list and returns the inserted rows.
  ///
  /// The returned [Content]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  Future<List<Content>> insert(
    _i1.Session session,
    List<Content> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insert<Content>(
      rows,
      transaction: transaction,
    );
  }

  /// Inserts a single [Content] and returns the inserted row.
  ///
  /// The returned [Content] will have its `id` field set.
  Future<Content> insertRow(
    _i1.Session session,
    Content row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Content>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Content]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Content>> update(
    _i1.Session session,
    List<Content> rows, {
    _i1.ColumnSelections<ContentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Content>(
      rows,
      columns: columns?.call(Content.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Content]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Content> updateRow(
    _i1.Session session,
    Content row, {
    _i1.ColumnSelections<ContentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Content>(
      row,
      columns: columns?.call(Content.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Content] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Content?> updateById(
    _i1.Session session,
    int id, {
    required _i1.ColumnValueListBuilder<ContentUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Content>(
      id,
      columnValues: columnValues(Content.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Content]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Content>> updateWhere(
    _i1.Session session, {
    required _i1.ColumnValueListBuilder<ContentUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<ContentTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<ContentTable>? orderBy,
    _i1.OrderByListBuilder<ContentTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Content>(
      columnValues: columnValues(Content.t.updateTable),
      where: where(Content.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Content.t),
      orderByList: orderByList?.call(Content.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Content]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Content>> delete(
    _i1.Session session,
    List<Content> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Content>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Content].
  Future<Content> deleteRow(
    _i1.Session session,
    Content row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Content>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Content>> deleteWhere(
    _i1.Session session, {
    required _i1.WhereExpressionBuilder<ContentTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Content>(
      where: where(Content.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.Session session, {
    _i1.WhereExpressionBuilder<ContentTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Content>(
      where: where?.call(Content.t),
      limit: limit,
      transaction: transaction,
    );
  }
}
