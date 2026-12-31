import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  static const _bookmarksKey = 'bookmarked_legal_topics';
  List<String> _bookmarks = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      _bookmarks = prefs.getStringList(_bookmarksKey) ?? const <String>[];
      _loading = false;
    });
  }

  Future<void> _remove(String title) async {
    final updated = List<String>.from(_bookmarks)..remove(title);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, updated);
    if (!mounted) return;
    setState(() => _bookmarks = updated);
  }

  Future<void> _clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_bookmarksKey, const <String>[]);
    if (!mounted) return;
    setState(() => _bookmarks = []);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Bookmarks'),
        actions: [
          if (_bookmarks.isNotEmpty)
            TextButton(
              onPressed: _clearAll,
              child: const Text('Clear all'),
            ),
        ],
      ),
      body: SafeArea(
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _bookmarks.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.bookmark_border,
                            size: 48,
                            color: colors.onSurfaceVariant,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'No bookmarks saved yet.',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Tap the bookmark icon on any topic in the Rights tab to save it here.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(20, 14, 20, 28),
                    itemCount: _bookmarks.length,
                    itemBuilder: (context, index) {
                      final title = _bookmarks[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: Icon(Icons.bookmark, color: colors.primary),
                          title: Text(title),
                          trailing: IconButton(
                            tooltip: 'Remove bookmark',
                            icon: const Icon(Icons.delete_outline),
                            onPressed: () => _remove(title),
                          ),
                        ),
                      );
                    },
                  ),
      ),
    );
  }
}
