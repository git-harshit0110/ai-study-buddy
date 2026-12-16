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
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class StudyCard
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String deckTitle;

  String question;

  String answer;

  String difficulty;

  DateTime createdAt;

  /// Returns a shallow copy of this [StudyCard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
