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

abstract class StudyDeck
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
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
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String title;

  String topic;

  String description;

  String authorName;

  int likes;

  DateTime createdAt;

  /// Returns a shallow copy of this [StudyDeck]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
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

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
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
  @_isc.useResult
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
