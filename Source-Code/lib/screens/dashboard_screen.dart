import 'package:material_ui/material_ui.dart';

import 'splash_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key, required this.onCalculate});

  final VoidCallback onCalculate;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
        children: [
          Row(
            children: [
              const LearnaLogo(size: 42),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Learna',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Rainwater collection planner',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [colors.primary, colors.tertiary],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'READY TO PLAN?',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.78),
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Estimate your rainwater potential',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Calculate harvestable volume and recommended storage in seconds.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.88),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: onCalculate,
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: colors.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                  ),
                  icon: const Icon(Icons.calculate),
                  label: const Text('Start calculation'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const _DailyLegalTipCard(),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: _InfoTile(
                  icon: Icons.water_drop_outlined,
                  title: 'Runoff Factor',
                  value: '0.75 – 0.90',
                  subtitle: 'Typical roof efficiency',
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _InfoTile(
                  icon: Icons.savings_outlined,
                  title: 'Water Saved',
                  value: 'Up to 40%',
                  subtitle: 'Outdoor & household use',
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How it works',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const _StepRow(
                    number: '1',
                    title: 'Enter roof area',
                    subtitle: 'Measure your catchment surface in m² or sq ft.',
                  ),
                  const SizedBox(height: 12),
                  const _StepRow(
                    number: '2',
                    title: 'Add local rainfall',
                    subtitle: 'Use average monthly or annual rainfall data.',
                  ),
                  const SizedBox(height: 12),
                  const _StepRow(
                    number: '3',
                    title: 'View tank sizing',
                    subtitle: 'Get instant harvestable liters and storage tips.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyLegalTipCard extends StatefulWidget {
  const _DailyLegalTipCard();

  @override
  State<_DailyLegalTipCard> createState() => _DailyLegalTipCardState();
}

class _DailyLegalTipCardState extends State<_DailyLegalTipCard> {
  static const _tips = [
    (
      category: 'Student Rights',
      tip: 'Always ask for clear grading criteria before major assignments and review feedback to track your progress.',
    ),
    (
      category: "Women's Rights",
      tip: 'Every student and employee has the right to a safe, harassment-free environment and confidential reporting.',
    ),
    (
      category: 'Cybercrime & Safety',
      tip: 'Never share OTPs or passwords over phone or chat. Report online scams or harassment to helpline 1930.',
    ),
    (
      category: 'Education Rights',
      tip: 'Check if you qualify for scholarships, fee waivers, or reasonable academic accommodations at your institution.',
    ),
    (
      category: 'Personal Safety',
      tip: 'Keep emergency numbers (112, 181) on speed dial and share your route with a trusted contact when traveling late.',
    ),
    (
      category: 'Privacy',
      tip: 'Your academic records are confidential. Review app and social media privacy settings regularly.',
    ),
    (
      category: 'Grievance Support',
      tip: 'If you face unfair treatment or harassment, document dates and screenshots before filing a formal complaint.',
    ),
  ];

  late int _index = DateTime.now().day % _tips.length;

  void _nextTip() {
    setState(() => _index = (_index + 1) % _tips.length);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final current = _tips[_index];

    return Card(
      color: colors.secondaryContainer.withValues(alpha: 0.7),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.lightbulb_outline,
                  color: colors.onSecondaryContainer,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Daily Legal Awareness Tip',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: colors.onSecondaryContainer,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: _nextTip,
                  child: const Text('Next tip'),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              current.category.toUpperCase(),
              style: theme.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
                color: colors.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              current.tip,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSecondaryContainer,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: colors.primary, size: 22),
            const SizedBox(height: 10),
            Text(
              title,
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.number,
    required this.title,
    required this.subtitle,
  });

  final String number;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 13,
          backgroundColor: colors.primaryContainer,
          foregroundColor: colors.onPrimaryContainer,
          child: Text(
            number,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
