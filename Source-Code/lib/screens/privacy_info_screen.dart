import 'package:material_ui/material_ui.dart';

import '../services/storage_service.dart';

class PrivacyInfoScreen extends StatefulWidget {
  const PrivacyInfoScreen({super.key});

  @override
  State<PrivacyInfoScreen> createState() => _PrivacyInfoScreenState();
}

class _PrivacyInfoScreenState extends State<PrivacyInfoScreen> {
  final StorageService _storage = StorageService();
  bool _clearing = false;

  Future<void> _confirmAndClear() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Clear All Local Records?'),
        content: const Text(
          'This removes your saved purchases, evidence entries, shopping issues, safety checklist, and learning progress from this device.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Clear Data'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() => _clearing = true);
      await _storage.clearAllLocalData();
      if (!mounted) return;
      setState(() => _clearing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('All local Buywise data cleared')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Data & Privacy Information')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.4),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.lock_outline_rounded, color: scheme.primary),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Buywise is 100% offline-first. Your purchase records, evidence notes, issue logs, and learning progress stay strictly on your device.',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          const _PrivacyCard(
            icon: Icons.receipt_long_outlined,
            title: 'Purchase, Evidence & Issue Records',
            body:
                'Transactions, seller details, order numbers, evidence references, and complaint logs are saved locally using device SharedPreferences. Nothing is uploaded to any external server.',
          ),
          const _PrivacyCard(
            icon: Icons.school_outlined,
            title: 'Learning Progress & Quiz Scores',
            body:
                'Completed lessons, safety checklist ticks, and your best quiz score are stored locally on your device so your progress persists across app restarts.',
          ),
          const _PrivacyCard(
            icon: Icons.cloud_off_outlined,
            title: 'No Account, Tracking, or Analytics',
            body:
                'Buywise does not require login, does not collect personal identifiers, and does not share your shopping records with third parties.',
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _clearing ? null : _confirmAndClear,
            icon: const Icon(Icons.delete_sweep_outlined),
            label: Text(_clearing ? 'Clearing...' : 'Clear All Local Data'),
          ),
        ],
      ),
    );
  }
}

class _PrivacyCard extends StatelessWidget {
  const _PrivacyCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: scheme.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(body),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
