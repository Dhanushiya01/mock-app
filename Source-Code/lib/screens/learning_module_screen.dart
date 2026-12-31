import 'package:material_ui/material_ui.dart';

class LearningModuleScreen extends StatefulWidget {
  const LearningModuleScreen({super.key});

  @override
  State<LearningModuleScreen> createState() => _LearningModuleScreenState();
}

class _LearningModuleScreenState extends State<LearningModuleScreen> {
  static const _lessons = [
    _Lesson(
      title: 'Equal Access to Learning',
      summary:
          'Every student is entitled to fair access to course materials, digital tools, and academic support regardless of background.',
      takeaway:
          'If you need accommodations or encounter barriers to materials, you have the right to request support early.',
      question: 'What should you do if a required learning resource is inaccessible to you?',
      options: [
        'Skip the assignment without telling anyone',
        'Request reasonable accommodations or alternative formats',
        'Wait until the end of the term to mention it',
      ],
      correctIndex: 1,
      explanation:
          'Students have the right to request timely accommodations so they can participate on equal footing.',
    ),
    _Lesson(
      title: 'Safe & Respectful Environment',
      summary:
          'You have the right to learn in a welcoming environment free from harassment, discrimination, or intimidation.',
      takeaway:
          'Respectful conduct is a shared responsibility—listen openly and report unsafe behavior through proper channels.',
      question: 'Which action best upholds a respectful learning environment?',
      options: [
        'Debating ideas respectfully without personal attacks',
        'Ignoring guidelines when working in online forums',
        'Sharing a classmate’s private message without consent',
      ],
      correctIndex: 0,
      explanation:
          'Constructive discussion focuses on ideas while treating every member of the community with dignity.',
    ),
    _Lesson(
      title: 'Fair & Transparent Assessment',
      summary:
          'Grading criteria, rubrics, and feedback should be clear and applied consistently to all students.',
      takeaway:
          'Review rubrics before submitting work, and ask for clarification if feedback is unclear.',
      question: 'What is part of your right to fair assessment?',
      options: [
        'Choosing your own final grade',
        'Receiving clear grading criteria and timely feedback',
        'Submitting work after the term ends without notice',
      ],
      correctIndex: 1,
      explanation:
          'Transparent rubrics and timely feedback help you understand how your work is evaluated and how to improve.',
    ),
    _Lesson(
      title: 'Academic Integrity & Privacy',
      summary:
          'Your personal data is protected, and you are responsible for submitting original work and citing sources.',
      takeaway:
          'Protect your own and others’ privacy, and always credit ideas, code, or text that are not your own.',
      question: 'Which practice demonstrates academic integrity?',
      options: [
        'Submitting a peer’s work as your own',
        'Citing all external sources and collaborators',
        'Sharing exam answers in a group chat',
      ],
      correctIndex: 1,
      explanation:
          'Properly crediting sources and submitting original work builds trust and reflects your true learning.',
    ),
  ];

  int _currentIndex = 0;
  int? _selectedOption;
  int _score = 0;
  bool _completed = false;

  void _selectOption(int index) {
    if (_selectedOption != null) return;
    setState(() {
      _selectedOption = index;
      if (index == _lessons[_currentIndex].correctIndex) {
        _score++;
      }
    });
  }

  void _nextLesson() {
    if (_currentIndex + 1 < _lessons.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
      });
    } else {
      setState(() => _completed = true);
    }
  }

  void _restart() {
    setState(() {
      _currentIndex = 0;
      _selectedOption = null;
      _score = 0;
      _completed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Rights Module'),
      ),
      body: SafeArea(
        child: _completed
            ? _CompletionView(
                score: _score,
                total: _lessons.length,
                onRestart: _restart,
                onDone: () => Navigator.of(context).pop(),
              )
            : _buildLessonView(theme, colors),
      ),
    );
  }

  Widget _buildLessonView(ThemeData theme, ColorScheme colors) {
    final lesson = _lessons[_currentIndex];
    final progress = (_currentIndex + 1) / _lessons.length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Lesson ${_currentIndex + 1} of ${_lessons.length}',
              style: theme.textTheme.labelLarge?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              'Score: $_score',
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
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  lesson.title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  lesson.summary,
                  style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.lightbulb_outline, color: colors.primary, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          lesson.takeaway,
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Quick Check',
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          lesson.question,
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 12),
        for (var i = 0; i < lesson.options.length; i++) ...[
          _OptionTile(
            label: lesson.options[i],
            isSelected: _selectedOption == i,
            isCorrect: i == lesson.correctIndex,
            revealed: _selectedOption != null,
            onTap: () => _selectOption(i),
          ),
          const SizedBox(height: 10),
        ],
        if (_selectedOption != null) ...[
          const SizedBox(height: 6),
          Card(
            color: _selectedOption == lesson.correctIndex
                ? colors.primaryContainer
                : colors.errorContainer,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Text(
                lesson.explanation,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: _selectedOption == lesson.correctIndex
                      ? colors.onPrimaryContainer
                      : colors.onErrorContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _nextLesson,
            icon: Icon(
              _currentIndex + 1 < _lessons.length
                  ? Icons.arrow_forward
                  : Icons.check_circle_outline,
            ),
            label: Text(
              _currentIndex + 1 < _lessons.length
                  ? 'Next lesson'
                  : 'Finish module',
            ),
          ),
        ],
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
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

class _CompletionView extends StatelessWidget {
  const _CompletionView({
    required this.score,
    required this.total,
    required this.onRestart,
    required this.onDone,
  });

  final int score;
  final int total;
  final VoidCallback onRestart;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 36,
              backgroundColor: colors.primaryContainer,
              child: Icon(Icons.school, size: 36, color: colors.primary),
            ),
            const SizedBox(height: 18),
            Text(
              'Module Complete!',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You scored $score out of $total on the Student Rights check.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onDone,
              icon: const Icon(Icons.check),
              label: const Text('Back to Rights'),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: onRestart,
              child: const Text('Restart module'),
            ),
          ],
        ),
      ),
    );
  }
}

class _Lesson {
  const _Lesson({
    required this.title,
    required this.summary,
    required this.takeaway,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String title;
  final String summary;
  final String takeaway;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
