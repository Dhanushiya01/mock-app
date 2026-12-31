import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/data/daily_tips_data.dart';

void main() {
  test('daily legal tips contain valid categories and tips', () {
    expect(kDailyLegalTips.length, greaterThanOrEqualTo(5));
    for (final item in kDailyLegalTips) {
      expect(item.category.trim(), isNotEmpty);
      expect(item.tip.trim(), isNotEmpty);
    }
  });
}
