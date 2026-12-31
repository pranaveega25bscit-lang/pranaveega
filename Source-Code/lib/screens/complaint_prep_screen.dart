import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../services/storage_service.dart';

class ComplaintPrepScreen extends StatefulWidget {
  const ComplaintPrepScreen({super.key});

  @override
  State<ComplaintPrepScreen> createState() => _ComplaintPrepScreenState();
}

class _ComplaintPrepScreenState extends State<ComplaintPrepScreen> {
  static const Map<String, ({String summary, String relief})> _templates = {
    'Refund Delay': (
      summary:
          'I returned/cancelled the order within the allowed window, and the refund was approved, but the amount has not been credited to my original payment method yet.',
      relief: 'Immediate refund to original payment method with ARN/UTR reference',
    ),
    'Defective / Damaged Item': (
      summary:
          'The delivered product arrived damaged or stopped working shortly after delivery despite normal use. Photos/unboxing video are available as proof.',
      relief: 'Free pickup and full refund or brand-new replacement',
    ),
    'Wrong / Missing Product': (
      summary:
          'The package delivered contained a different item or was missing parts listed on the product page and tax invoice.',
      relief: 'Correct product delivery or full refund without return penalty',
    ),
    'Non-Delivery / Stuck Order': (
      summary:
          'Payment was completed, but the order has not been delivered past the promised delivery date and tracking has stalled.',
      relief: 'Order cancellation and full refund to original payment source',
    ),
    'Unauthorized / Fraud Charge': (
      summary:
          'An unauthorized or duplicate charge occurred for this transaction. I am attaching payment/UTR details for immediate reversal.',
      relief: 'Immediate reversal/chargeback of the disputed amount',
    ),
  };

  final StorageService _storage = StorageService();
  final _nameCtrl = TextEditingController();
  final _sellerCtrl = TextEditingController();
  final _orderCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _summaryCtrl = TextEditingController();
  final _reliefCtrl = TextEditingController(text: 'Full refund to original payment method');
  String _selectedTemplate = 'Refund Delay';
  List<Map<String, dynamic>> _savedDrafts = <Map<String, dynamic>>[];

  final _evidenceChecklist = <String, bool>{
    'Tax Invoice / Order Confirmation PDF': false,
    'Payment Receipt / UTR / Bank Statement': false,
    'Product Defect / Wrong Item Photos or Unboxing Video': false,
    'Seller Support / Grievance Officer Chat & Email Thread': false,
  };

  @override
  void initState() {
    super.initState();
    _loadDrafts();
  }

  Future<void> _loadDrafts() async {
    final drafts = await _storage.loadComplaintDrafts();
    if (!mounted) return;
    setState(() => _savedDrafts = drafts);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _sellerCtrl.dispose();
    _orderCtrl.dispose();
    _dateCtrl.dispose();
    _amountCtrl.dispose();
    _summaryCtrl.dispose();
    _reliefCtrl.dispose();
    super.dispose();
  }

  void _applyTemplate(String templateName) {
    final tpl = _templates[templateName];
    if (tpl == null) return;
    setState(() {
      _selectedTemplate = templateName;
      _summaryCtrl.text = tpl.summary;
      _reliefCtrl.text = tpl.relief;
    });
  }

  String _buildComplaintDraft() {
    final attached = _evidenceChecklist.entries
        .where((e) => e.value)
        .map((e) => '- ${e.key}')
        .join('\n');
    return '''Subject: Formal Consumer Complaint — $_selectedTemplate (Order ${_orderCtrl.text.trim().isEmpty ? '[Order #]' : _orderCtrl.text.trim()})

Dear Grievance Officer / Support Team,

I am writing to formally escalate an unresolved shopping issue regarding my order with ${_sellerCtrl.text.trim().isEmpty ? '[Seller / Platform Name]' : _sellerCtrl.text.trim()}.

ORDER DETAILS
- Complainant: ${_nameCtrl.text.trim().isEmpty ? '[Your Name]' : _nameCtrl.text.trim()}
- Seller / Platform: ${_sellerCtrl.text.trim().isEmpty ? '[Seller / Platform Name]' : _sellerCtrl.text.trim()}
- Order Number: ${_orderCtrl.text.trim().isEmpty ? '[Order #]' : _orderCtrl.text.trim()}
- Purchase Date: ${_dateCtrl.text.trim().isEmpty ? '[YYYY-MM-DD]' : _dateCtrl.text.trim()}
- Amount Paid: ${_amountCtrl.text.trim().isEmpty ? '[Amount]' : _amountCtrl.text.trim()}

ISSUE SUMMARY ($_selectedTemplate)
${_summaryCtrl.text.trim().isEmpty ? '[Describe the defect, non-delivery, or refund delay clearly]' : _summaryCtrl.text.trim()}

REQUESTED RELIEF
${_reliefCtrl.text.trim()}

SUPPORTING DOCUMENTS READY
${attached.isEmpty ? '- [Select supporting documents above]' : attached}

Please acknowledge this complaint and provide a resolution timeline within 48 hours.

Sincerely,
${_nameCtrl.text.trim().isEmpty ? '[Your Name]' : _nameCtrl.text.trim()}''';
  }

  Future<void> _copyDraft([String? customText]) async {
    await Clipboard.setData(ClipboardData(text: customText ?? _buildComplaintDraft()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Complaint draft copied to clipboard')),
    );
  }

  Future<void> _saveDraft() async {
    final draft = <String, dynamic>{
      'id': DateTime.now().microsecondsSinceEpoch.toString(),
      'template': _selectedTemplate,
      'seller': _sellerCtrl.text.trim().isEmpty ? 'Unspecified Seller' : _sellerCtrl.text.trim(),
      'orderNumber': _orderCtrl.text.trim().isEmpty ? 'N/A' : _orderCtrl.text.trim(),
      'savedDate': DateTime.now().toIso8601String().split('T').first,
      'text': _buildComplaintDraft(),
    };
    setState(() => _savedDrafts.insert(0, draft));
    await _storage.saveComplaintDrafts(_savedDrafts);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Complaint draft saved locally')),
    );
  }

  Future<void> _deleteDraft(String id) async {
    setState(() => _savedDrafts.removeWhere((d) => d['id'] == id));
    await _storage.saveComplaintDrafts(_savedDrafts);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final draftPreview = _buildComplaintDraft();

    return Scaffold(
      appBar: AppBar(title: const Text('Complaint Draft & Prep')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.4),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Pick a complaint template, fill in your order details, preview the formal letter below, and save or copy it for Grievance Officer, NCH (1915), or E-Daakhil filing.',
              ),
            ),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            initialValue: _selectedTemplate,
            decoration: const InputDecoration(labelText: 'Complaint Template'),
            items: _templates.keys
                .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                .toList(),
            onChanged: (v) {
              if (v != null) _applyTemplate(v);
            },
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _nameCtrl,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'Your Full Name'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _sellerCtrl,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'Seller / Platform Name'),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _orderCtrl,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(labelText: 'Order Number'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TextField(
                  controller: _dateCtrl,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(labelText: 'Purchase Date'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _amountCtrl,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'Amount Paid'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _summaryCtrl,
            maxLines: 3,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'Chronological Issue Summary'),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _reliefCtrl,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(labelText: 'Requested Relief (Refund / Replacement)'),
          ),
          const SizedBox(height: 16),
          Text(
            'Supporting Documents Checklist',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          ..._evidenceChecklist.keys.map(
            (key) => Card(
              margin: const EdgeInsets.only(bottom: 6),
              child: CheckboxListTile(
                value: _evidenceChecklist[key],
                onChanged: (v) => setState(() => _evidenceChecklist[key] = v ?? false),
                title: Text(key),
                controlAffinity: ListTileControlAffinity.leading,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Live Complaint Draft Preview',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Card(
            color: scheme.surfaceContainerLow,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: SelectableText(
                draftPreview,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(fontFamily: 'monospace'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: _copyDraft,
                  icon: const Icon(Icons.copy_all_outlined),
                  label: const Text('Copy Draft'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: _saveDraft,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Save Draft'),
                ),
              ),
            ],
          ),
          if (_savedDrafts.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text(
              'Saved Complaint Drafts (${_savedDrafts.length})',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            ..._savedDrafts.map(
              (d) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text(
                    '${d['template']} • ${d['seller']}',
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text('Order: ${d['orderNumber']} • Saved: ${d['savedDate']}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'Copy saved draft',
                        icon: const Icon(Icons.copy_outlined, size: 20),
                        onPressed: () => _copyDraft(d['text'] as String? ?? ''),
                      ),
                      IconButton(
                        tooltip: 'Delete',
                        icon: Icon(Icons.delete_outline, size: 20, color: scheme.error),
                        onPressed: () => _deleteDraft(d['id'] as String? ?? ''),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
