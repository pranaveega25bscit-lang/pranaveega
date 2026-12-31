import 'package:material_ui/material_ui.dart';

import '../data/rights_data.dart';
import 'topic_detail_screen.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({
    super.key,
    required this.onNavigateTab,
    this.onOpenPrivacy,
    this.onOpenComplaintPrep,
    this.onOpenDisputeGuide,
  });

  final ValueChanged<int> onNavigateTab;
  final VoidCallback? onOpenPrivacy;
  final VoidCallback? onOpenComplaintPrep;
  final VoidCallback? onOpenDisputeGuide;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              colors: [scheme.primary, scheme.tertiary],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: scheme.onPrimary.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'ONLINE SHOPPING LEGAL AWARENESS',
                  style: textTheme.labelSmall?.copyWith(
                    color: scheme.onPrimary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.7,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Shop Smart. Know Your Rights.',
                style: textTheme.headlineSmall?.copyWith(
                  color: scheme.onPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Buywise helps you spot unsafe deals, understand refund & defect laws, keep purchase proof organized, and prepare strong consumer complaints.',
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onPrimary.withValues(alpha: 0.92),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                children: [
                  FilledButton.tonalIcon(
                    onPressed: () => onNavigateTab(1),
                    icon: const Icon(Icons.gavel_rounded, size: 18),
                    label: const Text('Explore Rights'),
                  ),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: scheme.onPrimary,
                      side: BorderSide(color: scheme.onPrimary.withValues(alpha: 0.55)),
                    ),
                    onPressed: () => onNavigateTab(2),
                    icon: const Icon(Icons.checklist_rounded, size: 18),
                    label: const Text('Safety Checklist'),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Quick Tools',
          style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            final crossAxisCount = constraints.maxWidth >= 600 ? 4 : 2;
            return GridView.count(
              crossAxisCount: crossAxisCount,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 1.15,
              children: [
                _QuickActionTile(
                  icon: Icons.verified_user_outlined,
                  title: 'Safety Check',
                  subtitle: 'Verify before buying',
                  onTap: () => onNavigateTab(2),
                ),
                _QuickActionTile(
                  icon: Icons.receipt_long_outlined,
                  title: 'Log Purchase',
                  subtitle: 'Save order & invoice',
                  onTap: () => onNavigateTab(3),
                ),
                _QuickActionTile(
                  icon: Icons.support_agent_outlined,
                  title: 'Dispute Guide',
                  subtitle: 'Resolve seller issues',
                  onTap: onOpenDisputeGuide ?? () => onNavigateTab(3),
                ),
                _QuickActionTile(
                  icon: Icons.quiz_outlined,
                  title: 'Rights Quiz',
                  subtitle: 'Test your knowledge',
                  onTap: () => onNavigateTab(4),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        Card(
          color: scheme.secondaryContainer.withValues(alpha: 0.5),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_outline_rounded, color: scheme.onSecondaryContainer),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Smart Shopper Tip',
                        style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Always record an unboxing video for high-value deliveries and save the tax invoice. It is your strongest proof if an item arrives damaged or incorrect.',
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 18),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Core Consumer Rights',
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            TextButton(
              onPressed: () => onNavigateTab(1),
              child: const Text('View all'),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ...RightsData.topics.take(2).map(
              (topic) => Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: scheme.primaryContainer,
                    child: Icon(topic.icon, color: scheme.onPrimaryContainer),
                  ),
                  title: Text(topic.title, style: const TextStyle(fontWeight: FontWeight.w600)),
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
        if (onOpenComplaintPrep != null || onOpenPrivacy != null) ...[
          const SizedBox(height: 8),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            children: [
              if (onOpenComplaintPrep != null)
                ActionChip(
                  avatar: const Icon(Icons.assignment_outlined, size: 18),
                  label: const Text('Complaint Prep'),
                  onPressed: onOpenComplaintPrep,
                ),
              if (onOpenPrivacy != null)
                ActionChip(
                  avatar: const Icon(Icons.privacy_tip_outlined, size: 18),
                  label: const Text('Data & Privacy'),
                  onPressed: onOpenPrivacy,
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _QuickActionTile extends StatelessWidget {
  const _QuickActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: scheme.primary, size: 26),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
