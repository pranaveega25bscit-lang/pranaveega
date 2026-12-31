import 'package:material_ui/material_ui.dart';

import 'purchase_history_screen.dart';

class RecordsHubScreen extends StatefulWidget {
  const RecordsHubScreen({super.key});

  @override
  State<RecordsHubScreen> createState() => _RecordsHubScreenState();
}

class _RecordsHubScreenState extends State<RecordsHubScreen> {
  int _segment = 0;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        Text(
          'Purchase & Evidence Records',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          'Document your online orders, organize invoices & screenshots, and track shopping issues locally.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 0, icon: Icon(Icons.shopping_bag_outlined), label: Text('Purchases')),
            ButtonSegment(value: 1, icon: Icon(Icons.folder_copy_outlined), label: Text('Evidence')),
            ButtonSegment(value: 2, icon: Icon(Icons.report_problem_outlined), label: Text('Issues')),
          ],
          selected: {_segment},
          onSelectionChanged: (sel) => setState(() => _segment = sel.first),
        ),
        const SizedBox(height: 14),
        if (_segment == 0)
          const PurchaseHistoryScreen()
        else if (_segment == 1)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('Evidence Vault — coming in the next milestone.'),
            ),
          )
        else
          const Card(
            child: Padding(
              padding: EdgeInsets.all(20),
              child: Text('Shopping Issues Tracker — coming in the next milestone.'),
            ),
          ),
      ],
    );
  }
}
