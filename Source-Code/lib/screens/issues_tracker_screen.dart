import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../models/shopping_issue.dart';
import '../services/storage_service.dart';
import '../utils/record_formatter.dart';

class IssuesTrackerScreen extends StatefulWidget {
  const IssuesTrackerScreen({super.key});

  @override
  State<IssuesTrackerScreen> createState() => _IssuesTrackerScreenState();
}

class _IssuesTrackerScreenState extends State<IssuesTrackerScreen> {
  static const List<String> _issueTypes = [
    'Refund Delay',
    'Defective / Damaged Item',
    'Wrong / Missing Product',
    'Order Cancelled by Seller',
    'Payment Deducted / Fraud',
    'Misleading Ad / Fake Product',
  ];

  static const List<String> _statuses = ['Open', 'Escalated', 'Resolved'];

  final StorageService _storage = StorageService();
  List<ShoppingIssue> _issues = <ShoppingIssue>[];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final raw = await _storage.loadIssues();
    if (!mounted) return;
    setState(() {
      _issues = raw.map(ShoppingIssue.fromJson).toList();
      _loading = false;
    });
  }

  Future<void> _persist() async {
    await _storage.saveIssues(_issues.map((i) => i.toJson()).toList());
  }

  Future<void> _openForm({ShoppingIssue? existing}) async {
    final titleCtrl = TextEditingController(text: existing?.title ?? '');
    final orderCtrl = TextEditingController(text: existing?.orderNumber ?? '');
    final sellerCtrl = TextEditingController(text: existing?.sellerName ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    final supportCtrl = TextEditingController(text: existing?.supportingInfo ?? '');
    var issueType = existing?.issueType ?? _issueTypes.first;
    var status = existing?.status ?? 'Open';
    final formKey = GlobalKey<FormState>();

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: Text(existing == null ? 'Log Shopping Issue' : 'Update Issue'),
          content: SingleChildScrollView(
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: titleCtrl,
                    decoration: const InputDecoration(labelText: 'Complaint Summary *'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter summary' : null,
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: issueType,
                    decoration: const InputDecoration(labelText: 'Issue Category'),
                    items: _issueTypes
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setDialogState(() => issueType = v);
                    },
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: sellerCtrl,
                    decoration: const InputDecoration(labelText: 'Seller / Platform *'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter seller/platform' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: orderCtrl,
                    decoration: const InputDecoration(labelText: 'Order Number *'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter order number' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: descCtrl,
                    maxLines: 3,
                    decoration: const InputDecoration(labelText: 'Problem Description *'),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Describe the problem' : null,
                  ),
                  const SizedBox(height: 10),
                  TextFormField(
                    controller: supportCtrl,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Supporting Info (Ticket #, Dates, Proof)',
                    ),
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    initialValue: status,
                    decoration: const InputDecoration(labelText: 'Status'),
                    items: _statuses
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setDialogState(() => status = v);
                    },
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
      final item = ShoppingIssue(
        id: existing?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
        title: titleCtrl.text.trim(),
        issueType: issueType,
        orderNumber: orderCtrl.text.trim(),
        sellerName: sellerCtrl.text.trim(),
        description: descCtrl.text.trim(),
        status: status,
        createdDate: existing?.createdDate ?? DateTime.now().toIso8601String().split('T').first,
        supportingInfo: supportCtrl.text.trim(),
      );
      setState(() {
        if (existing == null) {
          _issues.insert(0, item);
        } else {
          final idx = _issues.indexWhere((i) => i.id == existing.id);
          if (idx != -1) _issues[idx] = item;
        }
      });
      await _persist();
    }
  }

  Future<void> _deleteIssue(ShoppingIssue issue) async {
    setState(() => _issues.removeWhere((i) => i.id == issue.id));
    await _persist();
  }

  Color _statusColor(ColorScheme scheme, String status) => switch (status) {
        'Resolved' => Colors.teal,
        'Escalated' => scheme.error,
        _ => scheme.primary,
      };

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Shopping Issues (${_issues.length})',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            FilledButton.icon(
              onPressed: () => _openForm(),
              icon: const Icon(Icons.add_alert_outlined),
              label: const Text('Log Issue'),
            ),
          ],
        ),
        const SizedBox(height: 12),
        if (_issues.isEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Icon(Icons.report_problem_outlined, size: 36, color: scheme.primary),
                  const SizedBox(height: 8),
                  Text(
                    'No shopping issues logged',
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Record complaints, problem descriptions, ticket numbers, and track resolution status.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          )
        else
          ..._issues.map(
            (issue) => Card(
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
                            issue.title,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Chip(
                          label: Text(
                            issue.status,
                            style: TextStyle(
                              color: _statusColor(scheme, issue.status),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: 'Copy issue',
                          icon: const Icon(Icons.copy_outlined, size: 20),
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: RecordFormatter.formatIssue(issue)));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Issue summary copied')),
                            );
                          },
                        ),
                        IconButton(
                          tooltip: 'Edit',
                          icon: const Icon(Icons.edit_outlined, size: 20),
                          onPressed: () => _openForm(existing: issue),
                        ),
                        IconButton(
                          tooltip: 'Delete',
                          icon: Icon(Icons.delete_outline, size: 20, color: scheme.error),
                          onPressed: () => _deleteIssue(issue),
                        ),
                      ],
                    ),
                    Text('${issue.issueType} • ${issue.sellerName} • Order #${issue.orderNumber}'),
                    const SizedBox(height: 4),
                    Text(issue.description),
                    if (issue.supportingInfo.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        'Supporting Info: ${issue.supportingInfo}',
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
