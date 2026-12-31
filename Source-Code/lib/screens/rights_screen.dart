import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'flashcards_screen.dart';
import 'learning_module_screen.dart';
import 'legal_glossary_screen.dart';
import 'offline_materials_screen.dart';
import 'safety_module_screen.dart';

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

  static const _womensRights = [
    (
      title: 'Right to Equality & Non-Discrimination',
      description: 'Guarantees equal rights, opportunities, and protection from gender-based discrimination in education, work, and public life.',
    ),
    (
      title: 'Right to Education & Equal Opportunity',
      description: 'Every woman and girl has the right to quality education, scholarships, and participation in academic and leadership roles.',
    ),
    (
      title: 'Right to a Safe & Harassment-Free Space',
      description: 'Protection against sexual harassment, stalking, and intimidation on campus, online, and in the workplace.',
    ),
    (
      title: 'Right to Legal Support & Privacy',
      description: 'Access to confidential reporting, legal aid, and protection of personal identity during safety or harassment complaints.',
    ),
  ];

  static const _safetyAndHelplines = [
    (
      title: 'Emergency Services (112)',
      description: 'National emergency helpline for immediate police, medical, or fire assistance available 24/7.',
    ),
    (
      title: 'Women Helpline (181 / 1091)',
      description: '24/7 toll-free helpline for women facing distress, violence, or harassment, offering guidance and emergency support.',
    ),
    (
      title: 'Cyber Crime Helpline (1930)',
      description: 'Report online harassment, cyberbullying, blackmail, or unauthorized sharing of personal photos or data.',
    ),
    (
      title: 'Personal Safety Tips',
      description: 'Share live location with trusted contacts, use well-lit routes, keep emergency numbers on speed dial, and document incidents.',
    ),
  ];

  static const _cybercrimeAwareness = [
    (
      title: 'Recognize Phishing & Scams',
      description: 'Watch out for urgent messages, fake prize links, or impersonators asking for OTPs, passwords, or bank details.',
    ),
    (
      title: 'Strong Passwords & 2FA',
      description: 'Use unique passwords for every account and turn on two-factor authentication to block unauthorized logins.',
    ),
    (
      title: 'Protect Privacy & Social Media',
      description: 'Keep profiles private, limit sharing personal details or live locations publicly, and review app permissions regularly.',
    ),
    (
      title: 'Document & Report Cybercrime',
      description: 'Take screenshots of abusive messages, fake profiles, or suspicious transactions, block the sender, and report to helpline 1930 or the cybercrime portal.',
    ),
  ];

  static const _educationRights = [
    (
      title: 'Right to Free & Compulsory Education',
      description: 'Children have the right to free, equitable, and accessible primary and foundational education without discrimination.',
    ),
    (
      title: 'Right to Quality & Inclusive Learning',
      description: 'Every learner deserves qualified instruction, safe classrooms, up-to-date learning materials, and support for diverse needs.',
    ),
    (
      title: 'Right to Financial Aid & Scholarships',
      description: 'Eligible students can access scholarships, fee waivers, and learning resources regardless of family income or background.',
    ),
    (
      title: 'Right to Fair Grievance Redressal',
      description: 'Students and parents can raise concerns about admission, fees, grading, or treatment through transparent school grievance channels.',
    ),
  ];

  static const _governmentResources = [
    (
      title: 'India Code — Official Laws & Acts',
      description: 'Central and state legislation repository maintained by the Government of India.\nhttps://www.indiacode.nic.in',
    ),
    (
      title: 'National Cyber Crime Reporting Portal',
      description: 'Report cybercrime, online harassment, and financial fraud (Helpline 1930).\nhttps://cybercrime.gov.in',
    ),
    (
      title: 'National Commission for Women (NCW)',
      description: "Official portal for women's rights, complaints, and legal support.\nhttps://ncw.nic.in",
    ),
    (
      title: 'NALSA — Free Legal Aid Services',
      description: 'National Legal Services Authority providing free legal aid and awareness.\nhttps://nalsa.gov.in',
    ),
    (
      title: 'Ministry of Education',
      description: 'Official information on Right to Education (RTE), policies, and scholarships.\nhttps://www.education.gov.in',
    ),
    (
      title: 'Emergency Response Support System (112)',
      description: 'National single-number emergency service for police, medical, and fire help.\nhttps://112.gov.in',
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
    final filteredWomensRights = _filterItems(_womensRights);
    final filteredSafety = _filterItems(_safetyAndHelplines);
    final filteredCybercrime = _filterItems(_cybercrimeAwareness);
    final filteredEducationRights = _filterItems(_educationRights);
    final filteredGovResources = _filterItems(_governmentResources);
    final hasResults = filteredRights.isNotEmpty ||
        filteredResponsibilities.isNotEmpty ||
        filteredLaws.isNotEmpty ||
        filteredWomensRights.isNotEmpty ||
        filteredSafety.isNotEmpty ||
        filteredCybercrime.isNotEmpty ||
        filteredEducationRights.isNotEmpty ||
        filteredGovResources.isNotEmpty;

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
          const SizedBox(height: 12),
          Card(
            color: colors.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Icon(Icons.shield_outlined, color: colors.onSecondaryContainer, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Safety Awareness Module',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.onSecondaryContainer,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '4 lessons on digital, campus, and personal safety.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSecondaryContainer.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const SafetyModuleScreen(),
                      ),
                    ),
                    child: const Text('Start'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Icon(Icons.menu_book_outlined, color: colors.primary, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Legal Glossary',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Quick definitions for key rights and safety terms.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.tonal(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const LegalGlossaryScreen(),
                      ),
                    ),
                    child: const Text('Open'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: colors.tertiaryContainer.withValues(alpha: 0.7),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Icon(Icons.style_outlined, color: colors.onTertiaryContainer, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Legal Flashcards',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: colors.onTertiaryContainer,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Tap-to-flip cards to practice key legal terms.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onTertiaryContainer.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.tonal(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const FlashcardsScreen(),
                      ),
                    ),
                    child: const Text('Practice'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  Icon(Icons.offline_pin_outlined, color: colors.primary, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Offline Learning Materials',
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Save core rights and safety guides for offline reading.',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  FilledButton.tonal(
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => const OfflineMaterialsScreen(),
                      ),
                    ),
                    child: const Text('Manage'),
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
          if (filteredWomensRights.isNotEmpty) ...[
            const SizedBox(height: 16),
            _SectionCard(
              title: "Women's Rights",
              icon: Icons.diversity_3_outlined,
              accentColor: colors.primary,
              items: filteredWomensRights,
              bookmarkedTitles: _bookmarkedTitles,
              onToggleBookmark: _toggleBookmark,
            ),
          ],
          if (filteredSafety.isNotEmpty) ...[
            const SizedBox(height: 16),
            _SectionCard(
              title: 'Safety Information & Helplines',
              icon: Icons.health_and_safety_outlined,
              accentColor: colors.error,
              items: filteredSafety,
              bookmarkedTitles: _bookmarkedTitles,
              onToggleBookmark: _toggleBookmark,
            ),
          ],
          if (filteredCybercrime.isNotEmpty) ...[
            const SizedBox(height: 16),
            _SectionCard(
              title: 'Cybercrime Awareness & Prevention',
              icon: Icons.security_outlined,
              accentColor: colors.secondary,
              items: filteredCybercrime,
              bookmarkedTitles: _bookmarkedTitles,
              onToggleBookmark: _toggleBookmark,
            ),
          ],
          if (filteredEducationRights.isNotEmpty) ...[
            const SizedBox(height: 16),
            _SectionCard(
              title: 'Education Rights',
              icon: Icons.school_outlined,
              accentColor: colors.tertiary,
              items: filteredEducationRights,
              bookmarkedTitles: _bookmarkedTitles,
              onToggleBookmark: _toggleBookmark,
            ),
          ],
          if (filteredGovResources.isNotEmpty) ...[
            const SizedBox(height: 16),
            _SectionCard(
              title: 'Official Government Legal Resources',
              icon: Icons.account_balance_outlined,
              accentColor: colors.primary,
              items: filteredGovResources,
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
