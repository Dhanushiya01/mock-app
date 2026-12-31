import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/helplines_data.dart';

class HelplinesScreen extends StatelessWidget {
  const HelplinesScreen({super.key});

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
            for (final item in kEmergencyHelplines)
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
