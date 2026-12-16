import 'package:ai_study_buddy_client/ai_study_buddy_client.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../client.dart';

class StudyScreen extends StatefulWidget {
  const StudyScreen({super.key});

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  static const _topics = ['All', 'Deep Learning', 'LLMs', 'Backend'];

  int _tabIndex = 0;
  String _selectedTopic = 'All';
  bool _loading = true;
  String? _error;

  List<StudyDeck> _decks = [];
  List<StudyCard> _cards = [];
  final Set<int> _revealedCardIds = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final results = await Future.wait([
        client.deck.listDecks(
          topic: _selectedTopic == 'All' ? null : _selectedTopic,
        ),
        client.card.listCards(),
      ]);
      if (!mounted) return;
      setState(() {
        _decks = results[0] as List<StudyDeck>;
        _cards = results[1] as List<StudyCard>;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = '$e';
        _loading = false;
      });
    }
  }

  Future<void> _likeDeck(StudyDeck deck) async {
    final id = deck.id;
    if (id == null) return;
    try {
      await client.deck.likeDeck(id);
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to like deck: $e')),
      );
    }
  }

  Future<void> _showAddDeckDialog() async {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final authorCtrl = TextEditingController(text: 'Ansh Chauhan');
    String topic = 'LLMs';

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Create Study Deck'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleCtrl,
                  decoration: const InputDecoration(labelText: 'Deck Title'),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: topic,
                  decoration: const InputDecoration(labelText: 'Topic'),
                  items: _topics
                      .where((t) => t != 'All')
                      .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => topic = v);
                  },
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: descCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Description'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: authorCtrl,
                  decoration: const InputDecoration(labelText: 'Author'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (saved != true) return;
    try {
      await client.deck.addDeck(
        StudyDeck(
          title: titleCtrl.text,
          topic: topic,
          description: descCtrl.text,
          authorName: authorCtrl.text,
          likes: 1,
          createdAt: DateTime.now(),
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not create deck: $e')),
      );
    }
  }

  Future<void> _showAddCardDialog() async {
    final deckCtrl = TextEditingController(text: 'Prompt Engineering Patterns');
    final questionCtrl = TextEditingController();
    final answerCtrl = TextEditingController();
    String difficulty = 'Medium';

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Text('Add Flashcard'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: deckCtrl,
                  decoration: const InputDecoration(labelText: 'Deck Title'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: questionCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Question'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: answerCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(labelText: 'Answer'),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  initialValue: difficulty,
                  decoration: const InputDecoration(labelText: 'Difficulty'),
                  items: const ['Easy', 'Medium', 'Hard']
                      .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setDialogState(() => difficulty = v);
                  },
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (saved != true) return;
    try {
      await client.card.addCard(
        StudyCard(
          deckTitle: deckCtrl.text,
          question: questionCtrl.text,
          answer: answerCtrl.text,
          difficulty: difficulty,
          createdAt: DateTime.now(),
        ),
      );
      await _loadData();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not add flashcard: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Study Buddy'),
        actions: [
          IconButton(
            tooltip: 'Refresh',
            onPressed: _loadData,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Connection error: $_error'),
                        const SizedBox(height: 12),
                        FilledButton(
                          onPressed: _loadData,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                )
              : _tabIndex == 0
                  ? _buildDecksView()
                  : _buildCardsView(),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _tabIndex == 0 ? _showAddDeckDialog : _showAddCardDialog,
        icon: const Icon(Icons.add),
        label: Text(_tabIndex == 0 ? 'New Deck' : 'New Card'),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.library_books_outlined),
            selectedIcon: Icon(Icons.library_books),
            label: 'Study Decks',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'Flashcards',
          ),
        ],
      ),
    );
  }

  Widget _buildDecksView() {
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: _topics.map((topic) {
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text(topic),
                  selected: topic == _selectedTopic,
                  onSelected: (_) {
                    setState(() => _selectedTopic = topic);
                    _loadData();
                  },
                ),
              );
            }).toList(),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 80),
            itemCount: _decks.length,
            itemBuilder: (ctx, i) {
              final deck = _decks[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Chip(label: Text(deck.topic)),
                          const Spacer(),
                          FilledButton.tonalIcon(
                            onPressed: () => _likeDeck(deck),
                            icon: const Icon(Icons.favorite_outline, size: 18),
                            label: Text('${deck.likes}'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        deck.title,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 4),
                      Text(deck.description),
                      const SizedBox(height: 8),
                      Text(
                        'by ${deck.authorName}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCardsView() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
      itemCount: _cards.length,
      itemBuilder: (ctx, i) {
        final card = _cards[i];
        final cardId = card.id ?? i;
        final revealed = _revealedCardIds.contains(cardId);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            borderRadius: BorderRadius.circular(12),
            onTap: () {
              setState(() {
                if (revealed) {
                  _revealedCardIds.remove(cardId);
                } else {
                  _revealedCardIds.add(cardId);
                }
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(label: Text(card.difficulty)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          card.deckTitle,
                          style: Theme.of(context).textTheme.bodySmall,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    card.question,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    revealed ? card.answer : 'Tap to reveal answer',
                    style: TextStyle(
                      color: revealed
                          ? Theme.of(context).colorScheme.primary
                          : Theme.of(context).colorScheme.outline,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
