import 'package:flutter_test/flutter_test.dart';

import 'package:urbania/app.dart';

void main() {
  testWidgets('Urbania splash transitions to main navigation', (tester) async {
    await tester.pumpWidget(const UrbaniaApp());
    expect(find.text('Urbania'), findsOneWidget);
    expect(find.text('Loading municipal guide...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Checklist'), findsOneWidget);
    expect(find.text('Reference'), findsOneWidget);
  });
}
