import 'package:material_ui/material_ui.dart';

class SafetyModuleScreen extends StatefulWidget {
  const SafetyModuleScreen({super.key});

  @override
  State<SafetyModuleScreen> createState() => _SafetyModuleScreenState();
}

class _SafetyModuleScreenState extends State<SafetyModuleScreen> {
  static const _lessons = [
    _SafetyLesson(
      title: 'Digital Safety & Online Privacy',
      summary:
          'Protecting your accounts, passwords, and personal details keeps you safe from phishing, scams, and unauthorized sharing.',
      tip:
          'Never share passwords or one-time codes. Use strong, unique passwords and enable two-factor authentication.',
      question: 'What should you do if you receive a suspicious message asking for your school password?',
      options: [
        'Reply with your password to verify your account',
        'Ignore the link and report it to IT or a trusted adult',
        'Forward the message to classmates to ask if it is real',
      ],
      correctIndex: 1,
      explanation:
          'Legitimate school systems never ask for passwords via message or email. Reporting phishing helps protect everyone.',
    ),
    _SafetyLesson(
      title: 'Personal & Campus Safety',
      summary:
          'Staying aware of your surroundings, keeping emergency contacts handy, and using well-lit routes reduce risk on and around campus.',
      tip:
          'Let a friend or family member know your plans when staying late, and keep campus security numbers saved.',
      question: 'Which habit best improves personal safety when leaving campus late?',
      options: [
        'Walking alone in unlit shortcuts while wearing headphones',
        'Using well-lit paths and sharing your route with someone you trust',
        'Leaving your phone completely off to save battery',
      ],
      correctIndex: 1,
      explanation:
          'Well-lit routes, staying alert, and checking in with a trusted contact significantly improve personal safety.',
    ),
    _SafetyLesson(
      title: 'Bullying & Harassment Awareness',
      summary:
          'Everyone deserves to learn without fear of bullying, cyberbullying, or harassment. Recognizing unsafe behavior is the first step to stopping it.',
      tip:
          'Save screenshots of online harassment, avoid escalating the conflict, and report incidents through official support channels.',
      question: 'What is the safest first step if you witness or experience cyberbullying?',
      options: [
        'Post an angry reply publicly to defend yourself',
        'Document the evidence and report it to a counselor or administrator',
        'Delete everything immediately and keep it secret',
      ],
      correctIndex: 1,
      explanation:
          'Keeping records helps schools take effective action while keeping you safe from further escalation.',
    ),
    _SafetyLesson(
      title: 'Emergency Preparedness',
      summary:
          'Knowing exit routes, assembly points, and how to reach emergency services helps you stay calm and act quickly during an urgent situation.',
      tip:
          'Locate the nearest exit and first-aid station in every new building, and follow staff instructions during drills.',
      question: 'Why are safety drills important for students?',
      options: [
        'They help everyone practice calm, quick responses in emergencies',
        'They replace the need to know where exits are located',
        'They are only meant for teachers and staff',
      ],
      correctIndex: 0,
      explanation:
          'Regular drills build muscle memory so students and staff can evacuate or shelter safely under pressure.',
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
        title: const Text('Safety Awareness Module'),
      ),
      body: SafeArea(
        child: _completed
            ? _SafetyCompletionView(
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
                    color: colors.secondaryContainer.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.shield_outlined, color: colors.secondary, size: 20),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          lesson.tip,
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
          'Safety Check',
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
          _SafetyOptionTile(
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

class _SafetyOptionTile extends StatelessWidget {
  const _SafetyOptionTile({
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

class _SafetyCompletionView extends StatelessWidget {
  const _SafetyCompletionView({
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
              backgroundColor: colors.secondaryContainer,
              child: Icon(Icons.shield, size: 36, color: colors.secondary),
            ),
            const SizedBox(height: 18),
            Text(
              'Safety Module Complete!',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'You scored $score out of $total on the Safety Awareness check.',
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

class _SafetyLesson {
  const _SafetyLesson({
    required this.title,
    required this.summary,
    required this.tip,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });

  final String title;
  final String summary;
  final String tip;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
}
