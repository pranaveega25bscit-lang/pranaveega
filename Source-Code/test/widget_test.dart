import 'package:flutter_test/flutter_test.dart';

import 'package:buywise/app.dart';

void main() {
  testWidgets('Buywise app shell renders all 5 navigation tabs', (tester) async {
    await tester.pumpWidget(const BuywiseApp());

    expect(find.text('Buywise'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Rights'), findsOneWidget);
    expect(find.text('Safety'), findsOneWidget);
    expect(find.text('Records'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);

    await tester.tap(find.text('Rights'));
    await tester.pumpAndSettle();
    expect(find.text('Consumer Rights'), findsOneWidget);
  });
}
