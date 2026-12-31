import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class HelplinesScreen extends StatelessWidget {
  const HelplinesScreen({super.key});

  static const _helplines = [
    (
      name: 'National Emergency Services',
      number: '112',
      description: 'Immediate police, medical, or fire assistance available 24/7.',
      icon: Icons.emergency_outlined,
    ),
    (
      name: 'Women Helpline (All India)',
      number: '181',
      description: '24/7 toll-free support for women facing distress or violence.',
      icon: Icons.support_agent_outlined,
    ),
    (
      name: 'Women Police Helpline',
      number: '1091',
      description: 'Direct police helpline for women safety emergencies.',
      icon: Icons.local_police_outlined,
    ),
    (
      name: 'Cyber Crime Helpline',
      number: '1930',
      description: 'Report online fraud, harassment, cyberbullying, and blackmail.',
      icon: Icons.security_outlined,
    ),
    (
      name: 'Childline India',
      number: '1098',
      description: '24/7 emergency helpline for children in need of care and protection.',
      icon: Icons.child_care_outlined,
    ),
    (
      name: 'NALSA Free Legal Aid',
      number: '15100',
      description: 'National Legal Services Authority helpline for free legal guidance.',
      icon: Icons.gavel_outlined,
    ),
  ];

  void _copyNumber(BuildContext context, String name, String number) {
    Clipboard.setData(ClipboardData(text: number));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Copied $name ($number)')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Emergency Helplines'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
          children: [
            Card(
              color: colors.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.warning_amber_rounded, color: colors.onErrorContainer),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'In immediate danger, call 112 right away. Tap any helpline below to copy the number.',
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colors.onErrorContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            for (final item in _helplines)
              Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: colors.primaryContainer,
                    foregroundColor: colors.onPrimaryContainer,
                    child: Icon(item.icon),
                  ),
                  title: Text(
                    item.name,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text('${item.number} — ${item.description}'),
                  trailing: IconButton(
                    tooltip: 'Copy number',
                    icon: const Icon(Icons.copy_outlined),
                    onPressed: () => _copyNumber(context, item.name, item.number),
                  ),
                  onTap: () => _copyNumber(context, item.name, item.number),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
