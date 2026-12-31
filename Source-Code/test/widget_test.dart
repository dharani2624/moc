import 'package:flutter_test/flutter_test.dart';

import 'package:urbania/app.dart';

void main() {
  testWidgets('Urbania app shell renders navigation', (tester) async {
    await tester.pumpWidget(const UrbaniaApp());
    expect(find.text('Urbania'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Checklist'), findsOneWidget);
    expect(find.text('Reference'), findsOneWidget);
  });
}
