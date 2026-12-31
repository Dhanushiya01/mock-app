import 'dart:math';

import 'package:material_ui/material_ui.dart';

class FlashcardsScreen extends StatefulWidget {
  const FlashcardsScreen({super.key});

  @override
  State<FlashcardsScreen> createState() => _FlashcardsScreenState();
}

class _FlashcardsScreenState extends State<FlashcardsScreen> {
  static const _defaultCards = [
    _Flashcard(
      term: 'Academic Integrity',
      category: 'Student Rights',
      definition:
          'Honest and responsible behavior in learning, including submitting original work and properly citing sources.',
    ),
    _Flashcard(
      term: 'Right to Education (RTE)',
      category: 'Education Rights',
      definition:
          'A legal guarantee of free, compulsory, and non-discriminatory access to foundational education.',
    ),
    _Flashcard(
      term: 'Title IX',
      category: "Women's Rights",
      definition:
          'Prohibits sex-based discrimination and harassment in educational programs and activities.',
    ),
    _Flashcard(
      term: 'Phishing',
      category: 'Cybercrime & Safety',
      definition:
          'A scam using fake messages or links to trick people into revealing passwords, OTPs, or personal data.',
    ),
    _Flashcard(
      term: 'FERPA',
      category: 'Education Rights',
      definition:
          'A student privacy law that protects the confidentiality of academic records and restricts unauthorized sharing.',
    ),
    _Flashcard(
      term: 'Grievance Redressal',
      category: 'Student Rights',
      definition:
          'A formal, transparent process for students or parents to report concerns and seek a fair resolution.',
    ),
    _Flashcard(
      term: 'Cyberbullying',
      category: 'Cybercrime & Safety',
      definition:
          'Using digital platforms, messages, or social media to harass, threaten, or humiliate another person.',
    ),
    _Flashcard(
      term: 'Two-Factor Authentication (2FA)',
      category: 'Cybercrime & Safety',
      definition:
          'An extra security step requiring both a password and a second verification method (such as a code) to log in.',
    ),
  ];

  late List<_Flashcard> _cards = List.of(_defaultCards);
  int _index = 0;
  bool _showDefinition = false;

  void _flip() {
    setState(() => _showDefinition = !_showDefinition);
  }

  void _next() {
    if (_index + 1 < _cards.length) {
      setState(() {
        _index++;
        _showDefinition = false;
      });
    }
  }

  void _previous() {
    if (_index > 0) {
      setState(() {
        _index--;
        _showDefinition = false;
      });
    }
  }

  void _shuffle() {
    setState(() {
      _cards = List.of(_cards)..shuffle(Random());
      _index = 0;
      _showDefinition = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final card = _cards[_index];
    final progress = (_index + 1) / _cards.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Legal Flashcards'),
        actions: [
          IconButton(
            onPressed: _shuffle,
            tooltip: 'Shuffle flashcards',
            icon: const Icon(Icons.shuffle),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Card ${_index + 1} of ${_cards.length}',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    _showDefinition ? 'Definition' : 'Term',
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: GestureDetector(
                  onTap: _flip,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 280),
                    child: Card(
                      key: ValueKey('$_index-$_showDefinition'),
                      color: _showDefinition
                          ? colors.secondaryContainer
                          : colors.primaryContainer,
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(28),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Chip(
                                label: Text(card.category),
                                visualDensity: VisualDensity.compact,
                              ),
                              const SizedBox(height: 20),
                              Text(
                                _showDefinition ? card.definition : card.term,
                                textAlign: TextAlign.center,
                                style: (_showDefinition
                                        ? theme.textTheme.titleMedium
                                        : theme.textTheme.headlineSmall)
                                    ?.copyWith(
                                  fontWeight: _showDefinition
                                      ? FontWeight.w600
                                      : FontWeight.w800,
                                  color: _showDefinition
                                      ? colors.onSecondaryContainer
                                      : colors.onPrimaryContainer,
                                  height: 1.35,
                                ),
                              ),
                              const SizedBox(height: 22),
                              Text(
                                _showDefinition
                                    ? 'Tap to see term'
                                    : 'Tap to reveal definition',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: (_showDefinition
                                          ? colors.onSecondaryContainer
                                          : colors.onPrimaryContainer)
                                      .withValues(alpha: 0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _index > 0 ? _previous : null,
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Previous'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.tonalIcon(
                    onPressed: _flip,
                    icon: const Icon(Icons.flip),
                    label: const Text('Flip'),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: _index + 1 < _cards.length ? _next : null,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Next'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Flashcard {
  const _Flashcard({
    required this.term,
    required this.category,
    required this.definition,
  });

  final String term;
  final String category;
  final String definition;
}
