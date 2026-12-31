import 'package:material_ui/material_ui.dart';

import '../data/dispute_data.dart';
import '../data/learning_data.dart';
import '../data/rights_data.dart';
import '../data/safety_data.dart';
import '../models/awareness_topic.dart';
import 'topic_detail_screen.dart';

class GlobalSearchScreen extends StatefulWidget {
  const GlobalSearchScreen({super.key});

  @override
  State<GlobalSearchScreen> createState() => _GlobalSearchScreenState();
}

class _GlobalSearchScreenState extends State<GlobalSearchScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final q = _query.trim().toLowerCase();

    final allTopics = <AwarenessTopic>[
      ...RightsData.topics,
      ...SafetyData.topics,
      ...DisputeData.topics,
    ];

    final matchingTopics = allTopics.where((t) {
      if (q.isEmpty) return true;
      return t.title.toLowerCase().contains(q) ||
          t.subtitle.toLowerCase().contains(q) ||
          t.category.toLowerCase().contains(q) ||
          t.summary.toLowerCase().contains(q);
    }).toList();

    final matchingGlossary = LearningData.glossary.where((g) {
      if (q.isEmpty) return false;
      return g.term.toLowerCase().contains(q) || g.definition.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search Buywise')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          TextField(
            autofocus: true,
            onChanged: (v) => setState(() => _query = v),
            decoration: const InputDecoration(
              hintText: 'Search rights, refunds, scams, chargeback, NCH...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 14),
          if (matchingTopics.isEmpty && matchingGlossary.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Text('No matching legal guides or glossary terms found.'),
              ),
            )
          else ...[
            if (matchingTopics.isNotEmpty) ...[
              Text(
                'Legal & Safety Guides (${matchingTopics.length})',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              ...matchingTopics.map(
                (t) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: scheme.primaryContainer,
                      foregroundColor: scheme.onPrimaryContainer,
                      child: Icon(t.icon),
                    ),
                    title: Text(t.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text('${t.category} • ${t.subtitle}'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(builder: (_) => TopicDetailScreen(topic: t)),
                      );
                    },
                  ),
                ),
              ),
            ],
            if (matchingGlossary.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Legal Glossary (${matchingGlossary.length})',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              ...matchingGlossary.map(
                (g) => Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    title: Text(g.term, style: TextStyle(fontWeight: FontWeight.w700, color: scheme.primary)),
                    subtitle: Text(g.definition),
                  ),
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }
}
