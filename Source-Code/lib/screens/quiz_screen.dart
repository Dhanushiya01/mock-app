import 'package:material_ui/material_ui.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  static const _questions = [
    _QuizQuestion(
      question: 'Which law protects the confidentiality of student academic records?',
      options: [
        'Right to Education (RTE)',
        'FERPA (Student Privacy Law)',
        'Copyright Act',
        'Traffic Safety Act',
      ],
      correctIndex: 1,
      explanation:
          'FERPA restricts unauthorized disclosure of student academic records and personal information.',
    ),
    _QuizQuestion(
      question: 'What is a key student responsibility regarding coursework?',
      options: [
        'Submitting original work and citing sources',
        'Sharing exam answers with classmates',
        'Ignoring assignment rubrics',
        'Deleting shared course resources',
      ],
      correctIndex: 0,
      explanation:
          'Academic integrity requires submitting original work and properly crediting external sources.',
    ),
    _QuizQuestion(
      question: 'Under accessibility laws (ADA / Section 504), what can a student request?',
      options: [
        'Automatic passing grades without exams',
        'Reasonable accommodations like captions or extra time',
        'Exemption from all course attendance',
        'Access to other students’ private records',
      ],
      correctIndex: 1,
      explanation:
          'Schools and platforms must provide reasonable accommodations so students with disabilities have equal access.',
    ),
    _QuizQuestion(
      question: 'What does Title IX prohibit in educational programs?',
      options: [
        'Group study sessions',
        'Discrimination and harassment',
        'Peer feedback on projects',
        'Using digital textbooks',
      ],
      correctIndex: 1,
      explanation:
          'Title IX prohibits discrimination, harassment, and unequal treatment in educational programs.',
    ),
    _QuizQuestion(
      question: 'If you receive unclear grading feedback, what right do you have?',
      options: [
        'The right to fair and transparent assessment clarification',
        'The right to change your own grade in the system',
        'The right to skip future assessments',
        'The right to hide your identity from instructors',
      ],
      correctIndex: 0,
      explanation:
          'Students have the right to clear grading criteria, timely feedback, and an explanation of evaluations.',
    ),
  ];

  int _currentIndex = 0;
  int? _selectedIndex;
  int _score = 0;
  bool _finished = false;
  final List<int?> _answers = List<int?>.filled(_questions.length, null);

  void _selectOption(int index) {
    if (_selectedIndex != null) return;
    setState(() {
      _selectedIndex = index;
      _answers[_currentIndex] = index;
      if (index == _questions[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _next() {
    if (_currentIndex + 1 < _questions.length) {
      setState(() {
        _currentIndex++;
        _selectedIndex = null;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _retake() {
    setState(() {
      _currentIndex = 0;
      _selectedIndex = null;
      _score = 0;
      _finished = false;
      _answers.fillRange(0, _answers.length, null);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (_finished) {
      final percent = ((_score / _questions.length) * 100).round();
      return SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 38,
                    backgroundColor: colors.primaryContainer,
                    child: Icon(Icons.emoji_events_outlined, size: 38, color: colors.primary),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Quiz Complete!',
                    style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Score: $_score / ${_questions.length} ($percent%)',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: colors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: _retake,
                    icon: const Icon(Icons.refresh),
                    label: const Text('Retake Quiz'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Answer Review',
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 12),
            for (var i = 0; i < _questions.length; i++) ...[
              _ReviewCard(
                index: i,
                question: _questions[i],
                selectedIndex: _answers[i],
              ),
              const SizedBox(height: 10),
            ],
          ],
        ),
      );
    }

    final item = _questions[_currentIndex];
    final progress = (_currentIndex + 1) / _questions.length;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Text(
            'Student Rights Quiz',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${_currentIndex + 1} of ${_questions.length}',
                style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
              ),
              Text(
                'Score: $_score',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(value: progress, minHeight: 8),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                item.question,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  height: 1.35,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          for (var i = 0; i < item.options.length; i++) ...[
            _QuizOption(
              label: item.options[i],
              isSelected: _selectedIndex == i,
              isCorrect: i == item.correctIndex,
              revealed: _selectedIndex != null,
              onTap: () => _selectOption(i),
            ),
            const SizedBox(height: 10),
          ],
          if (_selectedIndex != null) ...[
            const SizedBox(height: 6),
            Card(
              color: _selectedIndex == item.correctIndex
                  ? colors.primaryContainer
                  : colors.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _selectedIndex == item.correctIndex ? 'Correct!' : 'Incorrect',
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: _selectedIndex == item.correctIndex
                            ? colors.onPrimaryContainer
                            : colors.onErrorContainer,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Correct Answer: ${item.options[item.correctIndex]}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: _selectedIndex == item.correctIndex
                            ? colors.onPrimaryContainer
                            : colors.onErrorContainer,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.explanation,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: _selectedIndex == item.correctIndex
                            ? colors.onPrimaryContainer
                            : colors.onErrorContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _next,
              icon: Icon(
                _currentIndex + 1 < _questions.length
                    ? Icons.arrow_forward
                    : Icons.check_circle_outline,
              ),
              label: Text(
                _currentIndex + 1 < _questions.length ? 'Next Question' : 'See Results',
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _QuizOption extends StatelessWidget {
  const _QuizOption({
    required this.label,
    required this.isSelected,
    required this.isCorrect,
    required this.revealed,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final bool isCorrect;
  final bool revealed;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    Color? borderColor;
    IconData? trailingIcon;
    if (revealed) {
      if (isCorrect) {
        borderColor = colors.primary;
        trailingIcon = Icons.check_circle;
      } else if (isSelected) {
        borderColor = colors.error;
        trailingIcon = Icons.cancel;
      }
    }

    return InkWell(
      onTap: revealed ? null : onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: borderColor ?? colors.outlineVariant,
            width: borderColor != null ? 1.8 : 1,
          ),
          color: isSelected
              ? colors.surfaceContainerHighest.withValues(alpha: 0.5)
              : null,
        ),
        child: Row(
          children: [
            Expanded(child: Text(label)),
            if (trailingIcon != null) ...[
              const SizedBox(width: 8),
              Icon(
                trailingIcon,
                color: isCorrect ? colors.primary : colors.error,
                size: 20,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({
    required this.index,
    required this.question,
    required this.selectedIndex,
  });

  final int index;
  final _QuizQuestion question;
  final int? selectedIndex;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isCorrect = selectedIndex == question.correctIndex;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  color: isCorrect ? colors.primary : colors.error,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Q${index + 1}: ${question.question}',
                    style: theme.textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            if (selectedIndex != null && !isCorrect)
              Text(
                'Your Answer: ${question.options[selectedIndex!]}',
                style: theme.textTheme.bodySmall?.copyWith(color: colors.error),
              ),
            Text(
              'Correct Answer: ${question.options[question.correctIndex]}',
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizQuestion {
  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
