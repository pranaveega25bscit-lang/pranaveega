import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:buywise/app.dart';
import 'package:buywise/screens/complaint_prep_screen.dart';

void main() {
  testWidgets('Buywise app shell renders home dashboard, rights, and safety checklist', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const BuywiseApp());

    expect(find.text('Buywise'), findsOneWidget);
    expect(find.text('Shop Smart. Know Your Rights.'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Rights'), findsOneWidget);
    expect(find.text('Safety'), findsOneWidget);
    expect(find.text('Records'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);

    await tester.tap(find.text('Rights'));
    await tester.pumpAndSettle();
    expect(find.text('Consumer Rights & Protections'), findsOneWidget);
    expect(find.text('Basic Legal Rights of Online Shoppers'), findsOneWidget);
    await tester.tap(find.text('Refunds & Returns'));
    await tester.pumpAndSettle();
    expect(find.text('Refunds, Returns, Replacements & Cancellations'), findsOneWidget);

    await tester.tap(find.text('Safety'));
    await tester.pumpAndSettle();
    expect(find.text('Online Shopping Safety'), findsOneWidget);
    expect(find.text('Misleading Ads & False Product Descriptions'), findsOneWidget);
    await tester.tap(find.text('Risk Checklist'));
    await tester.pumpAndSettle();
    expect(find.text('Pre-Purchase Readiness: 0 / 7'), findsOneWidget);

    await tester.tap(find.text('Records'));
    await tester.pumpAndSettle();
    expect(find.text('Purchase & Evidence Records'), findsOneWidget);
    await tester.tap(find.text('Evidence'));
    await tester.pumpAndSettle();
    expect(find.text('Evidence Organizer (0)'), findsOneWidget);
    await tester.tap(find.text('Issues'));
    await tester.pumpAndSettle();
    expect(find.text('Shopping Issues (0)'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Dispute Guide'));
    await tester.pumpAndSettle();
    expect(find.text('Dispute Resolution Guide'), findsOneWidget);
    expect(find.text('Consumer Complaint Procedures & Authorities'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Learn'));
    await tester.pumpAndSettle();
    expect(find.text('Learning Centre'), findsOneWidget);
    expect(find.text('Learning Progress: 0 / 5'), findsOneWidget);
    await tester.tap(find.text('Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 5'), findsOneWidget);
    await tester.tap(find.text('Glossary'));
    await tester.pumpAndSettle();
    expect(find.text('Chargeback'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Complaint Prep'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Complaint Prep'));
    await tester.pumpAndSettle();
    expect(find.text('Complaint Draft & Prep'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Live Complaint Draft Preview'),
      200,
      scrollable: find.descendant(
        of: find.byType(ComplaintPrepScreen),
        matching: find.byType(Scrollable),
      ).first,
    );
    expect(find.text('Live Complaint Draft Preview'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Data & Privacy'));
    await tester.pumpAndSettle();
    expect(find.text('Data & Privacy Information'), findsOneWidget);
  });
}
