import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class HelplineCard extends StatelessWidget {
  const HelplineCard({super.key});

  static const List<({String name, String contact, String purpose})> _helplines = [
    (
      name: 'National Consumer Helpline (NCH)',
      contact: '1915  •  consumerhelpline.gov.in',
      purpose: 'Pre-litigation consumer dispute mediation',
    ),
    (
      name: 'National Cyber Crime Helpline',
      contact: '1930  •  cybercrime.gov.in',
      purpose: 'Immediate reporting of online payment & UPI fraud',
    ),
    (
      name: 'E-Daakhil / E-Jagriti Portal',
      contact: 'edaakhil.nic.in',
      purpose: 'Online filing before Consumer Disputes Commissions',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      color: scheme.secondaryContainer.withValues(alpha: 0.45),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.phone_in_talk_outlined, color: scheme.onSecondaryContainer),
                const SizedBox(width: 8),
                Text(
                  'Official Helplines & Portals',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ..._helplines.map(
              (h) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(h.name, style: const TextStyle(fontWeight: FontWeight.w700)),
                          Text(h.contact, style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w600)),
                          Text(h.purpose, style: Theme.of(context).textTheme.bodySmall),
                        ],
                      ),
                    ),
                    IconButton(
                      tooltip: 'Copy contact',
                      icon: const Icon(Icons.copy_outlined, size: 18),
                      onPressed: () {
                        Clipboard.setData(ClipboardData(text: '${h.name}: ${h.contact}'));
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Copied ${h.name} details')),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
