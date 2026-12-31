import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/data/flashcards_data.dart';

void main() {
  test('flashcards deck has non-empty terms and definitions', () {
    expect(kLegalFlashcards, isNotEmpty);
    for (final card in kLegalFlashcards) {
      expect(card.term.trim(), isNotEmpty);
      expect(card.category.trim(), isNotEmpty);
      expect(card.definition.trim(), isNotEmpty);
    }
  });
}
