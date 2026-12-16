import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Endpoint for managing AI study decks.
class DeckEndpoint extends Endpoint {
  /// Returns all study decks ordered by likes descending.
  Future<List<StudyDeck>> listDecks(
    Session session, {
    String? topic,
  }) async {
    final count = await StudyDeck.db.count(session);
    if (count == 0) {
      await _seedStarterDecks(session);
    }

    return StudyDeck.db.find(
      session,
      where: (topic != null && topic.isNotEmpty && topic != 'All')
          ? (t) => t.topic.equals(topic)
          : null,
      orderBy: (t) => t.likes.desc(),
    );
  }

  /// Creates a new study deck.
  Future<StudyDeck> addDeck(Session session, StudyDeck deck) async {
    final title = deck.title.trim();
    if (title.isEmpty) {
      throw ArgumentError('Deck title is required.');
    }

    final toInsert = deck.copyWith(
      title: title,
      topic: deck.topic.trim().isEmpty ? 'General' : deck.topic.trim(),
      description: deck.description.trim(),
      authorName: deck.authorName.trim().isEmpty
          ? 'Ansh Chauhan'
          : deck.authorName.trim(),
      likes: 1,
      createdAt: DateTime.now(),
    );

    return StudyDeck.db.insertRow(session, toInsert);
  }

  /// Increments the like counter for a deck by [id].
  Future<StudyDeck?> likeDeck(Session session, int id) async {
    final item = await StudyDeck.db.findById(session, id);
    if (item == null) return null;

    final updated = item.copyWith(likes: item.likes + 1);
    return StudyDeck.db.updateRow(session, updated);
  }

  Future<void> _seedStarterDecks(Session session) async {
    final now = DateTime.now();
    await StudyDeck.db.insert(session, [
      StudyDeck(
        title: 'Transformers & Attention Essentials',
        topic: 'Deep Learning',
        description: 'Core concepts of self-attention, positional encoding, and LLMs.',
        authorName: 'Ansh Chauhan',
        likes: 14,
        createdAt: now,
      ),
      StudyDeck(
        title: 'Prompt Engineering Patterns',
        topic: 'LLMs',
        description: 'Zero-shot, few-shot, chain-of-thought, and structured outputs.',
        authorName: 'Ansh Chauhan',
        likes: 11,
        createdAt: now,
      ),
      StudyDeck(
        title: 'SQL & Backend Fundamentals',
        topic: 'Backend',
        description: 'Indexes, migrations, joins, and REST/RPC design with Serverpod.',
        authorName: 'Community',
        likes: 9,
        createdAt: now,
      ),
    ]);
  }
}
