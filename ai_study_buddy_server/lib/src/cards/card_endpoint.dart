import 'package:serverpod/serverpod.dart';
import '../generated/protocol.dart';

/// Endpoint for managing interactive study flashcards.
class CardEndpoint extends Endpoint {
  /// Returns flashcards, optionally filtered by [deckTitle].
  Future<List<StudyCard>> listCards(
    Session session, {
    String? deckTitle,
  }) async {
    final count = await StudyCard.db.count(session);
    if (count == 0) {
      await _seedStarterCards(session);
    }

    return StudyCard.db.find(
      session,
      where: (deckTitle != null && deckTitle.isNotEmpty)
          ? (t) => t.deckTitle.equals(deckTitle)
          : null,
      orderBy: (t) => t.createdAt.desc(),
    );
  }

  /// Adds a new flashcard.
  Future<StudyCard> addCard(Session session, StudyCard card) async {
    final question = card.question.trim();
    final answer = card.answer.trim();
    if (question.isEmpty || answer.isEmpty) {
      throw ArgumentError('Question and answer are required.');
    }

    final toInsert = card.copyWith(
      deckTitle: card.deckTitle.trim().isEmpty ? 'General' : card.deckTitle.trim(),
      question: question,
      answer: answer,
      difficulty: card.difficulty.trim().isEmpty ? 'Medium' : card.difficulty.trim(),
      createdAt: DateTime.now(),
    );

    return StudyCard.db.insertRow(session, toInsert);
  }

  Future<void> _seedStarterCards(Session session) async {
    final now = DateTime.now();
    await StudyCard.db.insert(session, [
      StudyCard(
        deckTitle: 'Transformers & Attention Essentials',
        question: 'What does Q, K, V stand for in Self-Attention?',
        answer: 'Query, Key, and Value matrices used to compute attention weights.',
        difficulty: 'Medium',
        createdAt: now,
      ),
      StudyCard(
        deckTitle: 'Prompt Engineering Patterns',
        question: 'When should you use Few-Shot prompting?',
        answer: 'When you want the model to follow a specific output format or style using 2-5 examples.',
        difficulty: 'Easy',
        createdAt: now,
      ),
      StudyCard(
        deckTitle: 'SQL & Backend Fundamentals',
        question: 'Why does Serverpod use .spy.yaml files?',
        answer: 'To generate type-safe Dart models, database tables, migrations, and client code from one schema.',
        difficulty: 'Easy',
        createdAt: now,
      ),
    ]);
  }
}
