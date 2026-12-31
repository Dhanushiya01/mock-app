import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'learning_module_screen.dart';

class RightsScreen extends StatefulWidget {
  const RightsScreen({super.key});

  @override
  State<RightsScreen> createState() => _RightsScreenState();
}

class _RightsScreenState extends State<RightsScreen> {
  static const _bookmarksKey = 'bookmarked_legal_topics';
  final TextEditingController _searchController = TextEditingController();
  String _query = '';
  bool _showBookmarkedOnly = false;
  Set<String> _bookmarkedTitles = {};

  @override
  void initState() {
    super.initState();
    _loadBookmarks();
  }

  Future<void> _loadBookmarks() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList(_bookmarksKey) ?? const <String>[];
    if (mounted) {
      setState(() => _bookmarkedTitles = saved.toSet());
    }
  }

  Future<void> _toggleBookmark(String title) async {
    final updated = Set<String>.from(_bookmarkedTitles);
    if (!updated.add(title)) {
      updated.remove(title);
    }
    setState(() => _bookmarkedTitles = updated);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, updated.toList());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  static const _rights = [
    (
      title: 'Equal Access to Learning',
      description: 'Every student has the right to fair access to educational materials, tools, and learning opportunities.',
    ),
    (
      title: 'Safe & Respectful Environment',
      description: 'Learn in an inclusive space free from discrimination, harassment, or intimidation.',
    ),
    (
      title: 'Fair & Transparent Assessment',
      description: 'Receive clear grading criteria, timely feedback, and an opportunity to review evaluations.',
    ),
    (
      title: 'Privacy & Data Protection',
      description: 'Personal records and learning data are kept confidential and used only for educational purposes.',
    ),
  ];

  static const _responsibilities = [
    (
      title: 'Academic Integrity',
      description: 'Submit original work, cite sources properly, and avoid plagiarism or unauthorized assistance.',
    ),
    (
      title: 'Respectful Conduct',
      description: 'Treat peers, instructors, and staff with courtesy and respect differing viewpoints.',
    ),
    (
      title: 'Active Participation',
      description: 'Engage consistently in coursework, meet deadlines, and seek help when needed.',
    ),
    (
      title: 'Care for Shared Resources',
      description: 'Use learning platforms, equipment, and community spaces responsibly.',
    ),
  ];

  static const _importantLaws = [
    (
      title: 'Right to Education (RTE)',
      description: 'Guarantees free, compulsory, and non-discriminatory access to foundational education.',
      example: 'Example: A public school cannot deny admission to a student based on family income or background.',
    ),
    (
      title: 'Student Privacy & Data Protection (FERPA)',
      description: 'Protects the confidentiality of student academic records and restricts unauthorized disclosure.',
      example: 'Example: An instructor cannot publicly post your grades using your name or student ID without consent.',
    ),
    (
      title: 'Accessibility & Accommodations (ADA / Section 504)',
      description: 'Requires schools and platforms to provide reasonable accommodations for students with disabilities.',
      example: 'Example: Providing screen-reader-compatible PDFs, captions on lecture videos, or extra exam time.',
    ),
    (
      title: 'Anti-Discrimination & Safety (Title IX)',
      description: 'Prohibits discrimination, harassment, and unequal treatment in educational programs.',
      example: 'Example: Ensuring equal funding and opportunities for all students in labs, clubs, and athletics.',
    ),
  ];

  List<({String title, String description})> _filterItems(
    List<({String title, String description})> items,
  ) {
    final q = _query.trim().toLowerCase();
    return items.where((item) {
      if (_showBookmarkedOnly && !_bookmarkedTitles.contains(item.title)) {
        return false;
      }
      if (q.isEmpty) return true;
      return item.title.toLowerCase().contains(q) ||
          item.description.toLowerCase().contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final filteredRights = _filterItems(_rights);
    final filteredResponsibilities = _filterItems(_responsibilities);
    final filteredLaws = _filterItems(
      _importantLaws
          .map((law) => (
                title: law.title,
                description: '${law.description}\n${law.example}',
              ))
          .toList(),
    );
    final hasResults = filteredRights.isNotEmpty ||
        filteredResponsibilities.isNotEmpty ||
        filteredLaws.isNotEmpty;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Text(
            'Student Rights & Responsibilities',
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Core principles for a fair and supportive learning community',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search laws, rights, or examples...',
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
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerLeft,
            child: FilterChip(
              selected: _showBookmarkedOnly,
              onSelected: (selected) => setState(() => _showBookmarkedOnly = selected),
              avatar: Icon(
                _showBookmarkedOnly ? Icons.bookmark : Icons.bookmark_border,
                size: 18,
              ),
              label: Text('Bookmarked (${_bookmarkedTitles.length})'),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            color: colors.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Icon(Icons.school_outlined, color: colors.onPrimaryContainer, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Interactive Learning Module',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '4 short lessons with a quick knowledge check.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onPrimaryContainer.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const LearningModuleScreen(),
                      ),
                    ),
                    child: const Text('Start'),
                  ),
                ],
              ),
            ),
          ),
          if (!hasResults) ...[
            const SizedBox(height: 28),
            Center(
              child: Text(
                'No matching legal information found.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ),
          ],
          if (filteredRights.isNotEmpty) ...[
            const SizedBox(height: 16),
            _SectionCard(
              title: 'Student Rights',
              icon: Icons.verified_user_outlined,
              accentColor: colors.primary,
              items: filteredRights,
              bookmarkedTitles: _bookmarkedTitles,
              onToggleBookmark: _toggleBookmark,
            ),
          ],
          if (filteredResponsibilities.isNotEmpty) ...[
            const SizedBox(height: 16),
            _SectionCard(
              title: 'Student Responsibilities',
              icon: Icons.assignment_turned_in_outlined,
              accentColor: colors.tertiary,
              items: filteredResponsibilities,
              bookmarkedTitles: _bookmarkedTitles,
              onToggleBookmark: _toggleBookmark,
            ),
          ],
          if (filteredLaws.isNotEmpty) ...[
            const SizedBox(height: 16),
            _SectionCard(
              title: 'Important Laws Explained',
              icon: Icons.gavel_outlined,
              accentColor: colors.secondary,
              items: filteredLaws,
              bookmarkedTitles: _bookmarkedTitles,
              onToggleBookmark: _toggleBookmark,
            ),
          ],
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.accentColor,
    required this.items,
    required this.bookmarkedTitles,
    required this.onToggleBookmark,
  });

  final String title;
  final IconData icon;
  final Color accentColor;
  final List<({String title, String description})> items;
  final Set<String> bookmarkedTitles;
  final ValueChanged<String> onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: accentColor, size: 22),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: accentColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          items[i].title,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          items[i].description,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => onToggleBookmark(items[i].title),
                    tooltip: bookmarkedTitles.contains(items[i].title)
                        ? 'Remove bookmark'
                        : 'Save bookmark',
                    icon: Icon(
                      bookmarkedTitles.contains(items[i].title)
                          ? Icons.bookmark
                          : Icons.bookmark_border,
                      color: bookmarkedTitles.contains(items[i].title)
                          ? accentColor
                          : colors.onSurfaceVariant,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
