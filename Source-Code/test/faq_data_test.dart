import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/data/faq_data.dart';

void main() {
  test('FAQ entries have non-empty questions and answers', () {
    expect(kLearnaFaqs, isNotEmpty);
    for (final faq in kLearnaFaqs) {
      expect(faq.question.trim(), isNotEmpty);
      expect(faq.answer.trim(), isNotEmpty);
    }
  });
}
