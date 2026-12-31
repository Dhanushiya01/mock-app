import 'package:material_ui/material_ui.dart';

import '../services/tts_service.dart';

class LegalGlossaryScreen extends StatefulWidget {
  const LegalGlossaryScreen({super.key});

  @override
  State<LegalGlossaryScreen> createState() => _LegalGlossaryScreenState();
}

class _LegalGlossaryScreenState extends State<LegalGlossaryScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  String? _speakingTerm;

  static const _terms = [
    _GlossaryTerm(
      term: 'Academic Integrity',
      category: 'Student Rights',
      definition:
          'Honest and responsible behavior in learning, including submitting original work and properly citing sources.',
    ),
    _GlossaryTerm(
      term: 'Accommodation',
      category: 'Education Rights',
      definition:
          'A reasonable adjustment or support provided to ensure students with disabilities have equal access to learning.',
    ),
    _GlossaryTerm(
      term: 'Cyberbullying',
      category: 'Cybercrime & Safety',
      definition:
          'Using digital platforms, messages, or social media to harass, threaten, or humiliate another person.',
    ),
    _GlossaryTerm(
      term: 'Discrimination',
      category: 'General Legal',
      definition:
          'Unfair or unequal treatment of a person based on gender, background, disability, income, or other protected traits.',
    ),
    _GlossaryTerm(
      term: 'FERPA',
      category: 'Education Rights',
      definition:
          'A student privacy law that protects the confidentiality of academic records and restricts unauthorized sharing.',
    ),
    _GlossaryTerm(
      term: 'Grievance Redressal',
      category: 'Student Rights',
      definition:
          'A formal, transparent process for students or parents to report concerns and seek a fair resolution.',
    ),
    _GlossaryTerm(
      term: 'Harassment',
      category: "Women's Rights",
      definition:
          'Unwanted conduct that creates an intimidating, hostile, or unsafe environment in person or online.',
    ),
    _GlossaryTerm(
      term: 'Phishing',
      category: 'Cybercrime & Safety',
      definition:
          'A scam using fake emails, messages, or links to trick people into revealing passwords, OTPs, or personal data.',
    ),
    _GlossaryTerm(
      term: 'Right to Education (RTE)',
      category: 'Education Rights',
      definition:
          'A legal guarantee of free, compulsory, and non-discriminatory access to foundational education.',
    ),
    _GlossaryTerm(
      term: 'Title IX',
      category: "Women's Rights",
      definition:
          'A protection prohibiting sex-based discrimination and harassment in educational programs and activities.',
    ),
    _GlossaryTerm(
      term: 'Two-Factor Authentication (2FA)',
      category: 'Cybercrime & Safety',
      definition:
          'An extra security step requiring both a password and a second verification method (such as a code) to log in.',
    ),
  ];

  @override
  void dispose() {
    TtsService.instance.stop();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _toggleSpeak(_GlossaryTerm entry) async {
    if (_speakingTerm == entry.term) {
      await TtsService.instance.stop();
      if (mounted) setState(() => _speakingTerm = null);
      return;
    }
    setState(() => _speakingTerm = entry.term);
    await TtsService.instance.speak('${entry.term}. ${entry.definition}');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final q = _query.trim().toLowerCase();

    final filtered = _terms.where((entry) {
      if (q.isEmpty) return true;
      return entry.term.toLowerCase().contains(q) ||
          entry.category.toLowerCase().contains(q) ||
          entry.definition.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Legal Glossary'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Text(
              'Key legal and rights terms explained simply',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search glossary terms...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.close),
                      )
                    : null,
                filled: true,
                fillColor: colors.surfaceContainerHighest.withValues(alpha: 0.45),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (filtered.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 28),
                child: Center(
                  child: Text(
                    'No matching glossary terms found.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ),
              )
            else
              for (final entry in filtered) ...[
                Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Text(
                                entry.term,
                                style: theme.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Chip(
                              label: Text(
                                entry.category,
                                style: theme.textTheme.labelSmall,
                              ),
                              visualDensity: VisualDensity.compact,
                              padding: EdgeInsets.zero,
                            ),
                            IconButton(
                              onPressed: () => _toggleSpeak(entry),
                              tooltip: _speakingTerm == entry.term
                                  ? 'Stop reading'
                                  : 'Listen',
                              visualDensity: VisualDensity.compact,
                              icon: Icon(
                                _speakingTerm == entry.term
                                    ? Icons.stop_circle_outlined
                                    : Icons.volume_up_outlined,
                                color: colors.primary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          entry.definition,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
          ],
        ),
      ),
    );
  }
}

class _GlossaryTerm {
  const _GlossaryTerm({
    required this.term,
    required this.category,
    required this.definition,
  });

  final String term;
  final String category;
  final String definition;
}
