import 'package:material_ui/material_ui.dart';

import '../models/evidence_item.dart';
import '../services/storage_service.dart';

class EvidenceVaultScreen extends StatefulWidget {
  const EvidenceVaultScreen({super.key});

  @override
  State<EvidenceVaultScreen> createState() => _EvidenceVaultScreenState();
}

class _EvidenceVaultScreenState extends State<EvidenceVaultScreen> {
  static const List<String> _categories = [
    'All',
    'Screenshot',
    'Invoice',
    'Payment Receipt',
    'Unboxing Video',
    'Chat Log',
  ];

  final StorageService _storage = StorageService();
  List<EvidenceItem> _items = <EvidenceItem>[];
  String _selectedCategory = 'All';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final raw = await _storage.loadEvidence();
    if (!mounted) return;
    setState(() {
      _items = raw.map(EvidenceItem.fromJson).toList();
      _loading = false;
    });
  }

  Future<void> _persist() async {
    await _storage.saveEvidence(_items.map((e) => e.toJson()).toList());
  }

  Future<void> _openForm({EvidenceItem? existing}) async {
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final orderCtrl = TextEditingController(text: existing?.orderRef ?? '');
    final paymentCtrl = TextEditingController(text: existing?.paymentRef ?? '');
    final noteCtrl = TextEditingController(text: existing?.fileLocationOrNote ?? '');
    var category = existing?.category ?? 'Screenshot';
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(existing == null ? 'Add Evidence' : 'Edit Evidence'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(labelText: 'Evidence Title *'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter a title' : null,
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: category,
                    decoration: const InputDecoration(labelText: 'Evidence Type'),
                    items: _categories
                        .where((c) => c != 'All')
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setDialogState(() => category = v);
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: orderCtrl,
                    decoration: const InputDecoration(labelText: 'Order Number / Reference *'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter order reference' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: paymentCtrl,
                    decoration: const InputDecoration(labelText: 'Payment / UTR Reference'),
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: noteCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'File Name / Folder / Key Details *',
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter file or note details' : null,
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                if (formKey.currentState?.validate() ?? false) {
                  Navigator.of(ctx).pop(true);
                }
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (saved == true) {
      final item = EvidenceItem(
        id: existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        title: titleCtrl.text.trim(),
        category: category,
        orderRef: orderCtrl.text.trim(),
        paymentRef: paymentCtrl.text.trim(),
        fileLocationOrNote: noteCtrl.text.trim(),
        dateAdded: existing?.dateAdded ?? DateTime.now().toIso8601String().split('T').first,
      );
      setState(() {
        if (existing == null) {
          _items.insert(0, item);
        } else {
          final idx = _items.indexWhere((e) => e.id == existing.id);
          if (idx != -1) _items[idx] = item;
        }
      });
      await _persist();
    }
  }

  Future<void> _deleteItem(EvidenceItem item) async {
    setState(() => _items.removeWhere((e) => e.id == item.id));
    await _persist();
  }

  IconData _iconFor(String cat) => switch (cat) {
        'Invoice' => Icons.receipt_long_outlined,
        'Payment Receipt' => Icons.payments_outlined,
        'Unboxing Video' => Icons.videocam_outlined,
        'Chat Log' => Icons.chat_bubble_outline,
        _ => Icons.image_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    final filtered = _selectedCategory == 'All'
        ? _items
        : _items.where((e) => e.category == _selectedCategory).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Evidence Organizer (${_items.length})',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            FilledButton.icon(
              onPressed: () => _openForm(),
              icon: const Icon(Icons.add),
              label: const Text('Add Proof'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 38,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: _categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final cat = _categories[index];
              return ChoiceChip(
                label: Text(cat),
                selected: _selectedCategory == cat,
                onSelected: (_) => setState(() => _selectedCategory = cat),
              );
            },
          ),
        ),
        const SizedBox(height: 12),
        if (filtered.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.folder_copy_outlined, size: 36, color: scheme.primary),
                  const SizedBox(height: 8),
                  Text(
                    'No evidence entries yet',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Organize screenshot names, PDF invoices, UTR numbers, and unboxing proof per order.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          )
        else
          ...filtered.map(
            (e) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: scheme.primaryContainer,
                  foregroundColor: scheme.onPrimaryContainer,
                  child: Icon(_iconFor(e.category)),
                ),
                title: Text(e.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${e.category} • Order: ${e.orderRef} • ${e.dateAdded}'),
                    if (e.paymentRef.isNotEmpty) Text('Payment Ref: ${e.paymentRef}'),
                    Text(e.fileLocationOrNote),
                  ],
                ),
                isThreeLine: true,
                trailing: PopupMenuButton<String>(
                  onSelected: (value) {
                    if (value == 'edit') _openForm(existing: e);
                    if (value == 'delete') _deleteItem(e);
                  },
                  itemBuilder: (_) => const [
                    PopupMenuItem(value: 'edit', child: Text('Edit')),
                    PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
