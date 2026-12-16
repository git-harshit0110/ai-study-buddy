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
import 'dart:async' as _ida;
import 'package:serverpod/serverpod.dart' as _is;

abstract class StudyDeck
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StudyDeck._({
    this.id,
    required this.title,
    required this.topic,
    required this.description,
    required this.authorName,
    required this.likes,
    required this.createdAt,
  });

  factory StudyDeck({
    int? id,
    required String title,
    required String topic,
    required String description,
    required String authorName,
    required int likes,
    required DateTime createdAt,
  }) = _StudyDeckImpl;

  factory StudyDeck.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudyDeck(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      topic: jsonSerialization['topic'] as String,
      description: jsonSerialization['description'] as String,
      authorName: jsonSerialization['authorName'] as String,
      likes: jsonSerialization['likes'] as int,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = StudyDeckTable();

  static const db = StudyDeckRepository._();

  @override
  int? id;

  String title;

  String topic;

  String description;

  String authorName;

  int likes;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudyDeck]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StudyDeck copyWith({
    int? id,
    String? title,
    String? topic,
    String? description,
    String? authorName,
    int? likes,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudyDeck',
      if (id != null) 'id': id,
      'title': title,
      'topic': topic,
      'description': description,
      'authorName': authorName,
      'likes': likes,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudyDeck',
      if (id != null) 'id': id,
      'title': title,
      'topic': topic,
      'description': description,
      'authorName': authorName,
      'likes': likes,
      'createdAt': createdAt.toJson(),
    };
  }

  static StudyDeckInclude include() {
    return StudyDeckInclude._();
  }

  static StudyDeckIncludeList includeList({
    _is.WhereExpressionBuilder<StudyDeckTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyDeckTable>? orderBy,
    _is.OrderByListBuilder<StudyDeckTable>? orderByList,
    StudyDeckInclude? include,
  }) {
    return StudyDeckIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudyDeck.t),
      orderByList: orderByList?.call(StudyDeck.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudyDeckImpl extends StudyDeck {
  _StudyDeckImpl({
    int? id,
    required String title,
    required String topic,
    required String description,
    required String authorName,
    required int likes,
    required DateTime createdAt,
  }) : super._(
         id: id,
         title: title,
         topic: topic,
         description: description,
         authorName: authorName,
         likes: likes,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StudyDeck]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StudyDeck copyWith({
    Object? id = _Undefined,
    String? title,
    String? topic,
    String? description,
    String? authorName,
    int? likes,
    DateTime? createdAt,
  }) {
    return StudyDeck(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      topic: topic ?? this.topic,
      description: description ?? this.description,
      authorName: authorName ?? this.authorName,
      likes: likes ?? this.likes,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StudyDeckUpdateTable extends _is.UpdateTable<StudyDeckTable> {
  StudyDeckUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> topic(String value) => _is.ColumnValue(
    table.topic,
    value,
  );

  _is.ColumnValue<String, String> description(String value) => _is.ColumnValue(
    table.description,
    value,
  );

  _is.ColumnValue<String, String> authorName(String value) => _is.ColumnValue(
    table.authorName,
    value,
  );

  _is.ColumnValue<int, int> likes(int value) => _is.ColumnValue(
    table.likes,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class StudyDeckTable extends _is.Table<int?> {
  StudyDeckTable({super.tableRelation}) : super(tableName: 'study_deck') {
    updateTable = StudyDeckUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    topic = _is.ColumnString(
      'topic',
      this,
    );
    description = _is.ColumnString(
      'description',
      this,
    );
    authorName = _is.ColumnString(
      'authorName',
      this,
    );
    likes = _is.ColumnInt(
      'likes',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final StudyDeckUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString topic;

  late final _is.ColumnString description;

  late final _is.ColumnString authorName;

  late final _is.ColumnInt likes;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    topic,
    description,
    authorName,
    likes,
    createdAt,
  ];
}

class StudyDeckInclude extends _is.IncludeObject {
  StudyDeckInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StudyDeck.t;
}

class StudyDeckIncludeList extends _is.IncludeList {
  StudyDeckIncludeList._({
    _is.WhereExpressionBuilder<StudyDeckTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudyDeck.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StudyDeck.t;
}

class StudyDeckRepository {
  const StudyDeckRepository._();

  /// Returns a list of [StudyDeck]s matching the given query parameters.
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
  Future<List<StudyDeck>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyDeckTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyDeckTable>? orderBy,
    _is.OrderByListBuilder<StudyDeckTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudyDeck>(
      where: where?.call(StudyDeck.t),
      orderBy: orderBy?.call(StudyDeck.t),
      orderByList: orderByList?.call(StudyDeck.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StudyDeck]s matching the given query parameters every time the
  /// source tables are modified.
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
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `StudyDeck.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<StudyDeck>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyDeckTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyDeckTable>? orderBy,
    _is.OrderByListBuilder<StudyDeckTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StudyDeck>(
      where: where?.call(StudyDeck.t),
      orderBy: orderBy?.call(StudyDeck.t),
      orderByList: orderByList?.call(StudyDeck.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StudyDeck] matching the given query parameters.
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
  Future<StudyDeck?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyDeckTable>? where,
    int? offset,
    _is.OrderByBuilder<StudyDeckTable>? orderBy,
    _is.OrderByListBuilder<StudyDeckTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudyDeck>(
      where: where?.call(StudyDeck.t),
      orderBy: orderBy?.call(StudyDeck.t),
      orderByList: orderByList?.call(StudyDeck.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudyDeck] by its [id] or null if no such row exists.
  Future<StudyDeck?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudyDeck>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudyDeck]s in the list and returns the inserted rows.
  ///
  /// The returned [StudyDeck]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyDeck>> insert(
    _is.DatabaseSession session,
    List<StudyDeck> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StudyDeck>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StudyDeck] and returns the inserted row.
  ///
  /// The returned [StudyDeck] will have its `id` field set.
  Future<StudyDeck> insertRow(
    _is.DatabaseSession session,
    StudyDeck row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudyDeck>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StudyDeck]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [StudyDeck]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyDeck>> upsert(
    _is.DatabaseSession session,
    List<StudyDeck> rows, {
    required _is.ColumnSelections<StudyDeckTable> conflictColumns,
    _is.ColumnSelections<StudyDeckTable>? updateColumns,
    _is.WhereExpressionBuilder<StudyDeckTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StudyDeck>(
      rows,
      conflictColumns: conflictColumns(StudyDeck.t),
      updateColumns: updateColumns?.call(StudyDeck.t),
      updateWhere: updateWhere?.call(StudyDeck.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StudyDeck] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [StudyDeck] will have its `id` field set.
  Future<StudyDeck?> upsertRow(
    _is.DatabaseSession session,
    StudyDeck row, {
    required _is.ColumnSelections<StudyDeckTable> conflictColumns,
    _is.ColumnSelections<StudyDeckTable>? updateColumns,
    _is.WhereExpressionBuilder<StudyDeckTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StudyDeck>(
      row,
      conflictColumns: conflictColumns(StudyDeck.t),
      updateColumns: updateColumns?.call(StudyDeck.t),
      updateWhere: updateWhere?.call(StudyDeck.t),
      transaction: transaction,
    );
  }

  /// Updates all [StudyDeck]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyDeck>> update(
    _is.DatabaseSession session,
    List<StudyDeck> rows, {
    _is.ColumnSelections<StudyDeckTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StudyDeck>(
      rows,
      columns: columns?.call(StudyDeck.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StudyDeck]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudyDeck> updateRow(
    _is.DatabaseSession session,
    StudyDeck row, {
    _is.ColumnSelections<StudyDeckTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudyDeck>(
      row,
      columns: columns?.call(StudyDeck.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudyDeck] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudyDeck?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StudyDeckUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StudyDeck>(
      id,
      columnValues: columnValues(StudyDeck.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudyDeck]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyDeck>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StudyDeckUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StudyDeckTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyDeckTable>? orderBy,
    _is.OrderByListBuilder<StudyDeckTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StudyDeck>(
      columnValues: columnValues(StudyDeck.t.updateTable),
      where: where(StudyDeck.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudyDeck.t),
      orderByList: orderByList?.call(StudyDeck.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StudyDeck]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyDeck>> delete(
    _is.DatabaseSession session,
    List<StudyDeck> rows, {
    _is.OrderByBuilder<StudyDeckTable>? orderBy,
    _is.OrderByListBuilder<StudyDeckTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StudyDeck>(
      rows,
      orderBy: orderBy?.call(StudyDeck.t),
      orderByList: orderByList?.call(StudyDeck.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StudyDeck].
  Future<StudyDeck> deleteRow(
    _is.DatabaseSession session,
    StudyDeck row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudyDeck>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyDeck>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudyDeckTable> where,
    _is.OrderByBuilder<StudyDeckTable>? orderBy,
    _is.OrderByListBuilder<StudyDeckTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StudyDeck>(
      where: where(StudyDeck.t),
      orderBy: orderBy?.call(StudyDeck.t),
      orderByList: orderByList?.call(StudyDeck.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyDeckTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StudyDeck>(
      where: where?.call(StudyDeck.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudyDeck] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudyDeckTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudyDeck>(
      where: where(StudyDeck.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
