import 'package:material_ui/material_ui.dart';

import '../data/dispute_data.dart';
import '../widgets/helpline_card.dart';
import 'topic_detail_screen.dart';

class DisputeGuideScreen extends StatelessWidget {
  const DisputeGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Dispute Resolution Guide')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.4),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Step-by-Step Escalation Ladder',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '1. In-App / Seller Support  →  2. Platform Grievance Officer  →  3. National Consumer Helpline (1915)  →  4. Consumer Commission (E-Daakhil)',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          ...DisputeData.topics.map(
            (topic) => Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
          ),
          const SizedBox(height: 4),
          const HelplineCard(),
        ],
      ),
    );
  }
}
