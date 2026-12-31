import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/data/glossary_data.dart';

void main() {
  test('glossary terms have unique names and valid definitions', () {
    expect(kGlossaryTerms, isNotEmpty);
    final seen = <String>{};
    for (final entry in kGlossaryTerms) {
      expect(seen.add(entry.term), isTrue, reason: 'Duplicate term: ${entry.term}');
      expect(entry.category.trim(), isNotEmpty);
      expect(entry.definition.trim(), isNotEmpty);
    }
  });
}
