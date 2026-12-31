import 'package:flutter_test/flutter_test.dart';
import 'package:urbania/data/municipality_services_data.dart';

void main() {
  test('All 7 core municipality services are defined with complete fields', () {
    expect(municipalityServices.length, 7);

    final ids = municipalityServices.map((s) => s.id).toSet();
    expect(
      ids,
      containsAll([
        'birth-certificate',
        'death-certificate',
        'property-tax',
        'water-supply',
        'sanitation',
        'building-permission',
        'trade-license',
      ]),
    );

    for (final service in municipalityServices) {
      expect(service.title.isNotEmpty, isTrue);
      expect(service.department.isNotEmpty, isTrue);
      expect(service.summary.isNotEmpty, isTrue);
      expect(service.eligibility.isNotEmpty, isTrue);
      expect(service.steps.isNotEmpty, isTrue);
      expect(service.requiredDocuments.isNotEmpty, isTrue);
      expect(service.officialReferenceUrl.startsWith('https://'), isTrue);
    }
  });
}
