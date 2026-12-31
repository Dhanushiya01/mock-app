import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/data/offline_packs_data.dart';

void main() {
  test('starter offline packs have unique ids and non-empty content', () {
    expect(kStarterOfflinePacks, isNotEmpty);
    final ids = <String>{};
    for (final pack in kStarterOfflinePacks) {
      expect(ids.add(pack.id), isTrue, reason: 'Duplicate id: ${pack.id}');
      expect(pack.title.trim(), isNotEmpty);
      expect(pack.category.trim(), isNotEmpty);
      expect(pack.content.trim(), isNotEmpty);
    }
  });
}
