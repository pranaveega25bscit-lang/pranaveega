import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class ComplaintPrepScreen extends StatefulWidget {
  const ComplaintPrepScreen({super.key});

  @override
  State<ComplaintPrepScreen> createState() => _ComplaintPrepScreenState();
}

class _ComplaintPrepScreenState extends State<ComplaintPrepScreen> {
  final _nameCtrl = TextEditingController();
  final _sellerCtrl = TextEditingController();
  final _orderCtrl = TextEditingController();
  final _dateCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _summaryCtrl = TextEditingController();
  final _reliefCtrl = TextEditingController(text: 'Full refund to original payment method');
  final _evidenceChecklist = <String, bool>{
    'Tax Invoice / Order Confirmation PDF': false,
    'Payment Receipt / UTR / Bank Statement': false,
    'Product Defect / Wrong Item Photos or Unboxing Video': false,
    'Seller Support / Grievance Officer Chat & Email Thread': false,
  };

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

  String _buildComplaintDraft() {
    final attached = _evidenceChecklist.entries
        .where((e) => e.value)
        .map((e) => '- ${e.key}')
        .join('\n');
    return '''
CONSUMER COMPLAINT SUMMARY
--------------------------
Complainant: ${_nameCtrl.text.trim().isEmpty ? '[Your Name]' : _nameCtrl.text.trim()}
Seller / Platform: ${_sellerCtrl.text.trim().isEmpty ? '[Seller / Platform Name]' : _sellerCtrl.text.trim()}
Order Number: ${_orderCtrl.text.trim().isEmpty ? '[Order #]' : _orderCtrl.text.trim()}
Purchase Date: ${_dateCtrl.text.trim().isEmpty ? '[YYYY-MM-DD]' : _dateCtrl.text.trim()}
Amount Paid: ${_amountCtrl.text.trim().isEmpty ? '[Amount]' : _amountCtrl.text.trim()}

Issue Description:
${_summaryCtrl.text.trim().isEmpty ? '[Describe the defect, non-delivery, or refund delay clearly]' : _summaryCtrl.text.trim()}

Requested Relief:
${_reliefCtrl.text.trim()}

Supporting Documents Ready:
${attached.isEmpty ? '- [Select supporting documents above]' : attached}
''';
  }

  Future<void> _copyDraft() async {
    await Clipboard.setData(ClipboardData(text: _buildComplaintDraft()));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Complaint summary copied to clipboard')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Complaint Preparation')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          Card(
            color: scheme.primaryContainer.withValues(alpha: 0.4),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Organize your facts, dates, and supporting proof here before filing on a platform Grievance Portal, National Consumer Helpline (1915), or E-Daakhil.',
              ),
            ),
          ),
          const SizedBox(height: 14),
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
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: _copyDraft,
            icon: const Icon(Icons.copy_all_outlined),
            label: const Text('Copy Formatted Complaint Summary'),
          ),
        ],
      ),
    );
  }
}
