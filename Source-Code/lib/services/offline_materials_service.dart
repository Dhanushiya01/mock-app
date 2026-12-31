import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class OfflineMaterial {
  const OfflineMaterial({
    required this.id,
    required this.title,
    required this.category,
    required this.content,
    required this.savedAt,
  });

  final String id;
  final String title;
  final String category;
  final String content;
  final String savedAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'content': content,
        'savedAt': savedAt,
      };

  factory OfflineMaterial.fromJson(Map<String, dynamic> json) {
    return OfflineMaterial(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      category: json['category'] as String? ?? 'General',
      content: json['content'] as String? ?? '',
      savedAt: json['savedAt'] as String? ?? '',
    );
  }
}

class OfflineMaterialsService {
  OfflineMaterialsService._();

  static const _storageKey = 'offline_learning_materials';

  static Future<List<OfflineMaterial>> loadAll() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getStringList(_storageKey) ?? const <String>[];
    final items = <OfflineMaterial>[];
    for (final entry in raw) {
      try {
        final decoded = jsonDecode(entry);
        if (decoded is Map<String, dynamic>) {
          items.add(OfflineMaterial.fromJson(decoded));
        }
      } catch (_) {
        // Skip malformed entries rather than crashing offline access.
      }
    }
    return items;
  }

  static Future<void> save(OfflineMaterial material) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await loadAll();
    items.removeWhere((item) => item.id == material.id);
    items.insert(0, material);
    await prefs.setStringList(
      _storageKey,
      items.map((item) => jsonEncode(item.toJson())).toList(),
    );
  }

  static Future<void> remove(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final items = await loadAll();
    items.removeWhere((item) => item.id == id);
    await prefs.setStringList(
      _storageKey,
      items.map((item) => jsonEncode(item.toJson())).toList(),
    );
  }
}
