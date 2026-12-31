import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:buywise/screens/complaint_prep_screen.dart';
import 'package:buywise/screens/global_search_screen.dart';
import 'package:buywise/screens/privacy_info_screen.dart';
import 'package:buywise/theme/app_theme.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('GlobalSearchScreen filters guides and glossary terms', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const GlobalSearchScreen(),
      ),
    );

    await tester.enterText(find.byType(TextField), 'Chargeback');
    await tester.pumpAndSettle();
    expect(find.text('Legal Glossary (1)'), findsOneWidget);
  });

  testWidgets('ComplaintPrepScreen saves a complaint draft locally', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const ComplaintPrepScreen(),
      ),
    );

    await tester.enterText(find.widgetWithText(TextField, 'Seller / Platform Name'), 'ShopZone');
    await tester.enterText(find.widgetWithText(TextField, 'Order Number'), 'ORD-555');

    final listScrollable = find.descendant(
      of: find.byType(ComplaintPrepScreen),
      matching: find.byType(Scrollable),
    ).first;

    await tester.scrollUntilVisible(find.text('Save Draft'), 200, scrollable: listScrollable);
    await tester.tap(find.text('Save Draft'));
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(
      find.text('Saved Complaint Drafts (1)'),
      200,
      scrollable: listScrollable,
    );
    expect(find.text('Saved Complaint Drafts (1)'), findsOneWidget);
  });

  testWidgets('PrivacyInfoScreen shows offline-first details and clear button', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light,
        home: const PrivacyInfoScreen(),
      ),
    );

    expect(find.text('Data & Privacy Information'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Clear All Local Data'), 200);
    expect(find.text('Clear All Local Data'), findsOneWidget);
  });
}
