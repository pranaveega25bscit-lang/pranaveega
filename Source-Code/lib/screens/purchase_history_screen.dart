import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/purchase_record.dart';
import '../services/storage_service.dart';
import '../utils/record_formatter.dart';

class PurchaseHistoryScreen extends StatefulWidget {
  const PurchaseHistoryScreen({super.key});

  @override
  State<PurchaseHistoryScreen> createState() => _PurchaseHistoryScreenState();
}

class _PurchaseHistoryScreenState extends State<PurchaseHistoryScreen> {
  final StorageService _storage = StorageService();
  List<PurchaseRecord> _records = <PurchaseRecord>[];
  String _query = '';
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final raw = await _storage.loadPurchases();
    if (!mounted) return;
    setState(() {
      _records = raw.map(PurchaseRecord.fromJson).toList();
      _loading = false;
    });
  }

  Future<void> _persist() async {
    await _storage.savePurchases(_records.map((r) => r.toJson()).toList());
  }

  Future<void> _openForm({PurchaseRecord? existing}) async {
    final productCtrl = TextEditingController(text: existing?.productName ?? '');
    final sellerCtrl = TextEditingController(text: existing?.sellerDetails ?? '');
    final orderCtrl = TextEditingController(text: existing?.orderNumber ?? '');
    final dateCtrl = TextEditingController(
      text: existing?.purchaseDate ?? DateTime.now().toIso8601String().split('T').first,
    );
    final paymentCtrl = TextEditingController(text: existing?.paymentInfo ?? '');
    final amountCtrl = TextEditingController(text: existing?.amount ?? '');
    final notesCtrl = TextEditingController(text: existing?.notes ?? '');
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(existing == null ? 'Record Purchase' : 'Edit Purchase'),
        content: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: productCtrl,
                  decoration: const InputDecoration(labelText: 'Product Name *'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter product name' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: sellerCtrl,
                  decoration: const InputDecoration(labelText: 'Seller / Platform Details *'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter seller details' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: orderCtrl,
                  decoration: const InputDecoration(labelText: 'Order Number *'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter order number' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: dateCtrl,
                  decoration: const InputDecoration(labelText: 'Purchase Date (YYYY-MM-DD) *'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter purchase date' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: paymentCtrl,
                  decoration: const InputDecoration(labelText: 'Payment Method & Ref (e.g. UPI / Card) *'),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter payment info' : null,
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: amountCtrl,
                  decoration: const InputDecoration(labelText: 'Amount Paid'),
                ),
                const SizedBox(height: 10),
                TextFormField(
                  controller: notesCtrl,
                  maxLines: 2,
                  decoration: const InputDecoration(labelText: 'Notes / Warranty Window'),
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
    );

    if (saved == true) {
      final item = PurchaseRecord(
        id: existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        productName: productCtrl.text.trim(),
        sellerDetails: sellerCtrl.text.trim(),
        orderNumber: orderCtrl.text.trim(),
        purchaseDate: dateCtrl.text.trim(),
        paymentInfo: paymentCtrl.text.trim(),
        amount: amountCtrl.text.trim(),
        notes: notesCtrl.text.trim(),
      );
      setState(() {
        if (existing == null) {
          _records.insert(0, item);
        } else {
          final idx = _records.indexWhere((r) => r.id == existing.id);
          if (idx != -1) _records[idx] = item;
        }
      });
      await _persist();
    }
  }

  Future<void> _deleteRecord(PurchaseRecord record) async {
    setState(() => _records.removeWhere((r) => r.id == record.id));
    await _persist();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final q = _query.trim().toLowerCase();
    final filtered = _records.where((r) {
      if (q.isEmpty) return true;
      return r.productName.toLowerCase().contains(q) ||
          r.sellerDetails.toLowerCase().contains(q) ||
          r.orderNumber.toLowerCase().contains(q);
    }).toList();

    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                onChanged: (v) => setState(() => _query = v),
                decoration: const InputDecoration(
                  hintText: 'Search product, seller, or order #',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            const SizedBox(width: 10),
            FilledButton.icon(
              onPressed: () => _openForm(),
              icon: const Icon(Icons.add),
              label: const Text('Add'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (filtered.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.receipt_long_outlined, size: 36, color: scheme.primary),
                  const SizedBox(height: 8),
                  Text(
                    _records.isEmpty
                        ? 'No purchases recorded yet'
                        : 'No matching purchases found',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Tap Add to save product name, seller, order number, date, and payment info.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          )
        else
          ...filtered.map(
            (r) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            r.productName,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        if (r.amount.isNotEmpty)
                          Chip(label: Text(r.amount)),
                        IconButton(
                          tooltip: 'Copy record',
                          icon: const Icon(Icons.copy_outlined, size: 20),
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: RecordFormatter.formatPurchase(r)));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Purchase record copied')),
                            );
                          },
                        ),
                        IconButton(
                          tooltip: 'Edit',
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          onPressed: () => _openForm(existing: r),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          icon: Icon(Icons.delete_outline, size: 20, color: scheme.error),
                          onPressed: () => _deleteRecord(r),
                        ),
                      ],
                    ),
                    Text('Seller: ${r.sellerDetails}'),
                    Text('Order #: ${r.orderNumber}  •  Date: ${r.purchaseDate}'),
                    Text('Payment: ${r.paymentInfo}'),
                    if (r.notes.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Notes: ${r.notes}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}
