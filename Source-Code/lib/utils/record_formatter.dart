import '../models/purchase_record.dart';
import '../models/shopping_issue.dart';

abstract final class RecordFormatter {
  static String formatPurchase(PurchaseRecord r) {
    final buf = StringBuffer()
      ..writeln('BUYWISE PURCHASE RECORD')
      ..writeln('Product: ${r.productName}')
      ..writeln('Seller: ${r.sellerDetails}')
      ..writeln('Order #: ${r.orderNumber}')
      ..writeln('Date: ${r.purchaseDate}')
      ..writeln('Payment: ${r.paymentInfo}');
    if (r.amount.isNotEmpty) buf.writeln('Amount: ${r.amount}');
    if (r.notes.isNotEmpty) buf.writeln('Notes: ${r.notes}');
    return buf.toString().trimRight();
  }

  static String formatIssue(ShoppingIssue i) {
    final buf = StringBuffer()
      ..writeln('BUYWISE SHOPPING ISSUE')
      ..writeln('Summary: ${i.title}')
      ..writeln('Category: ${i.issueType} (${i.status})')
      ..writeln('Seller: ${i.sellerName}')
      ..writeln('Order #: ${i.orderNumber}')
      ..writeln('Date: ${i.createdDate}')
      ..writeln('Details: ${i.description}');
    if (i.supportingInfo.isNotEmpty) buf.writeln('Supporting Info: ${i.supportingInfo}');
    return buf.toString().trimRight();
  }
}
