import 'package:flutter_test/flutter_test.dart';

import 'package:buywise/models/evidence_item.dart';
import 'package:buywise/models/purchase_record.dart';
import 'package:buywise/models/shopping_issue.dart';

void main() {
  group('Buywise models JSON round-trip', () {
    test('PurchaseRecord serializes and deserializes all fields', () {
      const record = PurchaseRecord(
        id: 'p1',
        productName: 'Wireless Headphones',
        sellerDetails: 'AudioMart Online',
        orderNumber: 'ORD-98765',
        purchaseDate: '2026-12-30',
        paymentInfo: 'UPI UTR 123456',
        amount: 'Rs. 2499',
        notes: '1 year brand warranty',
      );
      final restored = PurchaseRecord.fromJson(record.toJson());
      expect(restored.id, 'p1');
      expect(restored.productName, 'Wireless Headphones');
      expect(restored.sellerDetails, 'AudioMart Online');
      expect(restored.orderNumber, 'ORD-98765');
      expect(restored.purchaseDate, '2026-12-30');
      expect(restored.paymentInfo, 'UPI UTR 123456');
      expect(restored.amount, 'Rs. 2499');
      expect(restored.notes, '1 year brand warranty');
    });

    test('EvidenceItem serializes and deserializes all fields', () {
      const item = EvidenceItem(
        id: 'e1',
        title: 'Tax Invoice PDF',
        category: 'Invoice',
        orderRef: 'ORD-98765',
        paymentRef: 'UTR-123456',
        fileLocationOrNote: 'Downloads/invoice_98765.pdf',
        dateAdded: '2026-12-30',
      );
      final restored = EvidenceItem.fromJson(item.toJson());
      expect(restored.id, 'e1');
      expect(restored.category, 'Invoice');
      expect(restored.orderRef, 'ORD-98765');
      expect(restored.paymentRef, 'UTR-123456');
      expect(restored.fileLocationOrNote, 'Downloads/invoice_98765.pdf');
    });

    test('ShoppingIssue serializes and deserializes all fields', () {
      const issue = ShoppingIssue(
        id: 'i1',
        title: 'Refund not credited',
        issueType: 'Refund Delay',
        orderNumber: 'ORD-98765',
        sellerName: 'AudioMart Online',
        description: 'Return picked up 10 days ago, refund still pending.',
        status: 'Escalated',
        createdDate: '2026-12-31',
        supportingInfo: 'Ticket #TKT-441',
      );
      final restored = ShoppingIssue.fromJson(issue.toJson());
      expect(restored.id, 'i1');
      expect(restored.issueType, 'Refund Delay');
      expect(restored.status, 'Escalated');
      expect(restored.supportingInfo, 'Ticket #TKT-441');
    });
  });
}
