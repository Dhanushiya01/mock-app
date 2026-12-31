import 'package:material_ui/material_ui.dart';

import '../services/offline_materials_service.dart';

class OfflineMaterialsScreen extends StatefulWidget {
  const OfflineMaterialsScreen({super.key});

  @override
  State<OfflineMaterialsScreen> createState() => _OfflineMaterialsScreenState();
}

class _OfflineMaterialsScreenState extends State<OfflineMaterialsScreen> {
  static const _starterPacks = [
    OfflineMaterial(
      id: 'student-rights-pack',
      title: 'Student Rights & Responsibilities Guide',
      category: 'Student Rights',
      content:
          'Covers equal access to learning, fair assessment, privacy (FERPA), academic integrity, and grievance redressal.',
      savedAt: 'Available offline',
    ),
    OfflineMaterial(
      id: 'womens-safety-pack',
      title: "Women's Rights & Emergency Helplines",
      category: "Women's Rights",
      content:
          'Emergency Services: 112\nWomen Helpline: 181 / 1091\nCyber Crime Helpline: 1930\nIncludes rights to equality, safety, and confidential legal aid.',
      savedAt: 'Available offline',
    ),
    OfflineMaterial(
      id: 'cybercrime-pack',
      title: 'Cybercrime Awareness & Prevention',
      category: 'Cybercrime & Safety',
      content:
          'Recognize phishing scams, enable two-factor authentication (2FA), protect social media privacy, and report incidents at cybercrime.gov.in.',
      savedAt: 'Available offline',
    ),
  ];

  List<OfflineMaterial> _saved = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final items = await OfflineMaterialsService.loadAll();
    if (!mounted) return;
    setState(() {
      _saved = items;
      _loading = false;
    });
  }

  Future<void> _savePack(OfflineMaterial pack) async {
    await OfflineMaterialsService.save(pack);
    await _refresh();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Saved "${pack.title}" for offline reading')),
    );
  }

  Future<void> _removePack(String id) async {
    await OfflineMaterialsService.remove(id);
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final savedIds = _saved.map((e) => e.id).toSet();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Offline Learning Materials'),
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
                children: [
                  Text(
                    'Save essential guides on your device so you can read them without an internet connection.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Saved on This Device (${_saved.length})',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (_saved.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          'No offline guides saved yet. Download any pack below.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    )
                  else
                    for (final item in _saved)
                      Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.offline_pin_outlined,
                                    color: colors.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      style: theme.textTheme.titleSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () => _removePack(item.id),
                                    tooltip: 'Remove offline copy',
                                    icon: const Icon(Icons.delete_outline),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.content,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: colors.onSurfaceVariant,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  const SizedBox(height: 18),
                  Text(
                    'Available Guides to Save',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  for (final pack in _starterPacks)
                    Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        leading: Icon(
                          Icons.menu_book_outlined,
                          color: colors.secondary,
                        ),
                        title: Text(pack.title),
                        subtitle: Text(pack.category),
                        trailing: savedIds.contains(pack.id)
                            ? Chip(
                                label: const Text('Saved'),
                                visualDensity: VisualDensity.compact,
                              )
                            : FilledButton.tonal(
                                onPressed: () => _savePack(pack),
                                child: const Text('Save'),
                              ),
                      ),
                    ),
                ],
              ),
      ),
    );
  }
}
