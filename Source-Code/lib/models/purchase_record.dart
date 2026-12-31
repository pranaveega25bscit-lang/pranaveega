class PurchaseRecord {
  const PurchaseRecord({
    required this.id,
    required this.productName,
    required this.sellerDetails,
    required this.orderNumber,
    required this.purchaseDate,
    required this.paymentInfo,
    required this.amount,
    this.notes = '',
  });

  final String id;
  final String productName;
  final String sellerDetails;
  final String orderNumber;
  final String purchaseDate;
  final String paymentInfo;
  final String amount;
  final String notes;

  Map<String, dynamic> toJson() => {
        'id': id,
        'productName': productName,
        'sellerDetails': sellerDetails,
        'orderNumber': orderNumber,
        'purchaseDate': purchaseDate,
        'paymentInfo': paymentInfo,
        'amount': amount,
        'notes': notes,
      };

  factory PurchaseRecord.fromJson(Map<String, dynamic> json) => PurchaseRecord(
        id: json['id'] as String? ?? '',
        productName: json['productName'] as String? ?? '',
        sellerDetails: json['sellerDetails'] as String? ?? '',
        orderNumber: json['orderNumber'] as String? ?? '',
        purchaseDate: json['purchaseDate'] as String? ?? '',
        paymentInfo: json['paymentInfo'] as String? ?? '',
        amount: json['amount'] as String? ?? '',
        notes: json['notes'] as String? ?? '',
      );
}
