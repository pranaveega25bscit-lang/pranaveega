import 'package:material_ui/material_ui.dart';

import '../data/safety_data.dart';
import '../services/storage_service.dart';
import 'topic_detail_screen.dart';

class SafetyHubScreen extends StatefulWidget {
  const SafetyHubScreen({super.key});

  @override
  State<SafetyHubScreen> createState() => _SafetyHubScreenState();
}

class _SafetyHubScreenState extends State<SafetyHubScreen> {
  final StorageService _storage = StorageService();
  Set<String> _checkedIds = <String>{};
  int _segment = 0;

  @override
  void initState() {
    super.initState();
    _loadChecklist();
  }

  Future<void> _loadChecklist() async {
    final ids = await _storage.loadCheckedSafetyIds();
    if (!mounted) return;
    setState(() => _checkedIds = ids);
  }

  Future<void> _toggleItem(String id) async {
    final next = Set<String>.from(_checkedIds);
    if (next.contains(id)) {
      next.remove(id);
    } else {
      next.add(id);
    }
    setState(() => _checkedIds = next);
    await _storage.saveCheckedSafetyIds(next);
  }

  Future<void> _resetChecklist() async {
    setState(() => _checkedIds = <String>{});
    await _storage.saveCheckedSafetyIds(<String>{});
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final total = SafetyData.checklistItems.length;
    final done = _checkedIds.length;
    final progress = total == 0 ? 0.0 : done / total;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        Text(
          'Online Shopping Safety',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          'Spot fake stores, misleading ads, payment traps, and run a quick safety check before paying.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        SegmentedButton<int>(
          segments: const [
            ButtonSegment(value: 0, icon: Icon(Icons.shield_outlined), label: Text('Safety Guides')),
            ButtonSegment(value: 1, icon: Icon(Icons.checklist_rounded), label: Text('Risk Checklist')),
          ],
          selected: {_segment},
          onSelectionChanged: (sel) => setState(() => _segment = sel.first),
        ),
        const SizedBox(height: 14),
        if (_segment == 0)
          ...SafetyData.topics.map(
            (topic) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                leading: CircleAvatar(
                  backgroundColor: scheme.primaryContainer,
                  foregroundColor: scheme.onPrimaryContainer,
                  child: Icon(topic.icon),
                ),
                title: Text(topic.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Text(topic.subtitle),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(builder: (_) => TopicDetailScreen(topic: topic)),
                  );
                },
              ),
            ),
          )
        else ...[
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.4),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Pre-Purchase Readiness: $done / $total',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      TextButton.icon(
                        onPressed: done == 0 ? null : _resetChecklist,
                        icon: const Icon(Icons.refresh, size: 18),
                        label: const Text('Reset'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(value: progress, minHeight: 8),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    done == total
                        ? 'All safety checks verified! Remember to save your invoice after ordering.'
                        : 'Complete every check before entering your card or UPI details.',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...SafetyData.checklistItems.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: CheckboxListTile(
                value: _checkedIds.contains(item.id),
                onChanged: (_) => _toggleItem(item.id),
                title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text(item.reason),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
