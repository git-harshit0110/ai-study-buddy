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

abstract class StudyCard
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  StudyCard._({
    this.id,
    required this.deckTitle,
    required this.question,
    required this.answer,
    required this.difficulty,
    required this.createdAt,
  });

  factory StudyCard({
    int? id,
    required String deckTitle,
    required String question,
    required String answer,
    required String difficulty,
    required DateTime createdAt,
  }) = _StudyCardImpl;

  factory StudyCard.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudyCard(
      id: jsonSerialization['id'] as int?,
      deckTitle: jsonSerialization['deckTitle'] as String,
      question: jsonSerialization['question'] as String,
      answer: jsonSerialization['answer'] as String,
      difficulty: jsonSerialization['difficulty'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = StudyCardTable();

  static const db = StudyCardRepository._();

  @override
  int? id;

  String deckTitle;

  String question;

  String answer;

  String difficulty;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudyCard]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  StudyCard copyWith({
    int? id,
    String? deckTitle,
    String? question,
    String? answer,
    String? difficulty,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudyCard',
      if (id != null) 'id': id,
      'deckTitle': deckTitle,
      'question': question,
      'answer': answer,
      'difficulty': difficulty,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudyCard',
      if (id != null) 'id': id,
      'deckTitle': deckTitle,
      'question': question,
      'answer': answer,
      'difficulty': difficulty,
      'createdAt': createdAt.toJson(),
    };
  }

  static StudyCardInclude include() {
    return StudyCardInclude._();
  }

  static StudyCardIncludeList includeList({
    _is.WhereExpressionBuilder<StudyCardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyCardTable>? orderBy,
    _is.OrderByListBuilder<StudyCardTable>? orderByList,
    StudyCardInclude? include,
  }) {
    return StudyCardIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudyCard.t),
      orderByList: orderByList?.call(StudyCard.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudyCardImpl extends StudyCard {
  _StudyCardImpl({
    int? id,
    required String deckTitle,
    required String question,
    required String answer,
    required String difficulty,
    required DateTime createdAt,
  }) : super._(
         id: id,
         deckTitle: deckTitle,
         question: question,
         answer: answer,
         difficulty: difficulty,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [StudyCard]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  StudyCard copyWith({
    Object? id = _Undefined,
    String? deckTitle,
    String? question,
    String? answer,
    String? difficulty,
    DateTime? createdAt,
  }) {
    return StudyCard(
      id: id is int? ? id : this.id,
      deckTitle: deckTitle ?? this.deckTitle,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      difficulty: difficulty ?? this.difficulty,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class StudyCardUpdateTable extends _is.UpdateTable<StudyCardTable> {
  StudyCardUpdateTable(super.table);

  _is.ColumnValue<String, String> deckTitle(String value) => _is.ColumnValue(
    table.deckTitle,
    value,
  );

  _is.ColumnValue<String, String> question(String value) => _is.ColumnValue(
    table.question,
    value,
  );

  _is.ColumnValue<String, String> answer(String value) => _is.ColumnValue(
    table.answer,
    value,
  );

  _is.ColumnValue<String, String> difficulty(String value) => _is.ColumnValue(
    table.difficulty,
    value,
  );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class StudyCardTable extends _is.Table<int?> {
  StudyCardTable({super.tableRelation}) : super(tableName: 'study_card') {
    updateTable = StudyCardUpdateTable(this);
    deckTitle = _is.ColumnString(
      'deckTitle',
      this,
    );
    question = _is.ColumnString(
      'question',
      this,
    );
    answer = _is.ColumnString(
      'answer',
      this,
    );
    difficulty = _is.ColumnString(
      'difficulty',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final StudyCardUpdateTable updateTable;

  late final _is.ColumnString deckTitle;

  late final _is.ColumnString question;

  late final _is.ColumnString answer;

  late final _is.ColumnString difficulty;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    deckTitle,
    question,
    answer,
    difficulty,
    createdAt,
  ];
}

class StudyCardInclude extends _is.IncludeObject {
  StudyCardInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => StudyCard.t;
}

class StudyCardIncludeList extends _is.IncludeList {
  StudyCardIncludeList._({
    _is.WhereExpressionBuilder<StudyCardTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudyCard.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => StudyCard.t;
}

class StudyCardRepository {
  const StudyCardRepository._();

  /// Returns a list of [StudyCard]s matching the given query parameters.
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
  Future<List<StudyCard>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyCardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyCardTable>? orderBy,
    _is.OrderByListBuilder<StudyCardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudyCard>(
      where: where?.call(StudyCard.t),
      orderBy: orderBy?.call(StudyCard.t),
      orderByList: orderByList?.call(StudyCard.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [StudyCard]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `StudyCard.t`.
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
  _ida.Stream<List<StudyCard>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyCardTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyCardTable>? orderBy,
    _is.OrderByListBuilder<StudyCardTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<StudyCard>(
      where: where?.call(StudyCard.t),
      orderBy: orderBy?.call(StudyCard.t),
      orderByList: orderByList?.call(StudyCard.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [StudyCard] matching the given query parameters.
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
  Future<StudyCard?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyCardTable>? where,
    int? offset,
    _is.OrderByBuilder<StudyCardTable>? orderBy,
    _is.OrderByListBuilder<StudyCardTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudyCard>(
      where: where?.call(StudyCard.t),
      orderBy: orderBy?.call(StudyCard.t),
      orderByList: orderByList?.call(StudyCard.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudyCard] by its [id] or null if no such row exists.
  Future<StudyCard?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudyCard>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudyCard]s in the list and returns the inserted rows.
  ///
  /// The returned [StudyCard]s will have their `id` fields set.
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
  Future<List<StudyCard>> insert(
    _is.DatabaseSession session,
    List<StudyCard> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<StudyCard>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [StudyCard] and returns the inserted row.
  ///
  /// The returned [StudyCard] will have its `id` field set.
  Future<StudyCard> insertRow(
    _is.DatabaseSession session,
    StudyCard row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudyCard>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [StudyCard]s in the list and returns the resulting rows.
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
  /// The returned [StudyCard]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyCard>> upsert(
    _is.DatabaseSession session,
    List<StudyCard> rows, {
    required _is.ColumnSelections<StudyCardTable> conflictColumns,
    _is.ColumnSelections<StudyCardTable>? updateColumns,
    _is.WhereExpressionBuilder<StudyCardTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<StudyCard>(
      rows,
      conflictColumns: conflictColumns(StudyCard.t),
      updateColumns: updateColumns?.call(StudyCard.t),
      updateWhere: updateWhere?.call(StudyCard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [StudyCard] and returns the resulting row.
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
  /// The returned [StudyCard] will have its `id` field set.
  Future<StudyCard?> upsertRow(
    _is.DatabaseSession session,
    StudyCard row, {
    required _is.ColumnSelections<StudyCardTable> conflictColumns,
    _is.ColumnSelections<StudyCardTable>? updateColumns,
    _is.WhereExpressionBuilder<StudyCardTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<StudyCard>(
      row,
      conflictColumns: conflictColumns(StudyCard.t),
      updateColumns: updateColumns?.call(StudyCard.t),
      updateWhere: updateWhere?.call(StudyCard.t),
      transaction: transaction,
    );
  }

  /// Updates all [StudyCard]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyCard>> update(
    _is.DatabaseSession session,
    List<StudyCard> rows, {
    _is.ColumnSelections<StudyCardTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<StudyCard>(
      rows,
      columns: columns?.call(StudyCard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [StudyCard]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudyCard> updateRow(
    _is.DatabaseSession session,
    StudyCard row, {
    _is.ColumnSelections<StudyCardTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudyCard>(
      row,
      columns: columns?.call(StudyCard.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudyCard] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudyCard?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<StudyCardUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<StudyCard>(
      id,
      columnValues: columnValues(StudyCard.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudyCard]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<StudyCard>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<StudyCardUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<StudyCardTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<StudyCardTable>? orderBy,
    _is.OrderByListBuilder<StudyCardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<StudyCard>(
      columnValues: columnValues(StudyCard.t.updateTable),
      where: where(StudyCard.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudyCard.t),
      orderByList: orderByList?.call(StudyCard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [StudyCard]s in the list and returns the deleted rows.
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
  Future<List<StudyCard>> delete(
    _is.DatabaseSession session,
    List<StudyCard> rows, {
    _is.OrderByBuilder<StudyCardTable>? orderBy,
    _is.OrderByListBuilder<StudyCardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<StudyCard>(
      rows,
      orderBy: orderBy?.call(StudyCard.t),
      orderByList: orderByList?.call(StudyCard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [StudyCard].
  Future<StudyCard> deleteRow(
    _is.DatabaseSession session,
    StudyCard row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudyCard>(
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
  Future<List<StudyCard>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudyCardTable> where,
    _is.OrderByBuilder<StudyCardTable>? orderBy,
    _is.OrderByListBuilder<StudyCardTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<StudyCard>(
      where: where(StudyCard.t),
      orderBy: orderBy?.call(StudyCard.t),
      orderByList: orderByList?.call(StudyCard.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<StudyCardTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<StudyCard>(
      where: where?.call(StudyCard.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudyCard] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<StudyCardTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudyCard>(
      where: where(StudyCard.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
