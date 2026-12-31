import 'package:flutter_test/flutter_test.dart';
import 'package:rainwater_calculator/data/helplines_data.dart';

void main() {
  test('emergency helplines list is populated with valid numbers', () {
    expect(kEmergencyHelplines, isNotEmpty);
    for (final entry in kEmergencyHelplines) {
      expect(entry.name.trim(), isNotEmpty);
      expect(entry.number.trim(), isNotEmpty);
      expect(entry.description.trim(), isNotEmpty);
    }
  });
}
