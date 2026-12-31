import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/services/offline_materials_service.dart';

void main() {
  test('OfflineMaterial round-trips cleanly through JSON', () {
    const original = OfflineMaterial(
      id: 'test-1',
      title: 'Test Guide',
      category: 'Safety',
      content: 'Emergency 112',
      savedAt: 'Today',
    );
    final decoded = OfflineMaterial.fromJson(original.toJson());
    expect(decoded.id, original.id);
    expect(decoded.title, original.title);
    expect(decoded.category, original.category);
    expect(decoded.content, original.content);
    expect(decoded.savedAt, original.savedAt);
  });
}
