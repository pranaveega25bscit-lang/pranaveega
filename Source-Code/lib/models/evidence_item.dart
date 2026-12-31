class EvidenceItem {
  const EvidenceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.orderRef,
    required this.paymentRef,
    required this.fileLocationOrNote,
    required this.dateAdded,
  });

  final String id;
  final String title;
  final String category; // Screenshot, Invoice, Payment Receipt, Unboxing Video, Chat Log
  final String orderRef;
  final String paymentRef;
  final String fileLocationOrNote;
  final String dateAdded;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'category': category,
        'orderRef': orderRef,
        'paymentRef': paymentRef,
        'fileLocationOrNote': fileLocationOrNote,
        'dateAdded': dateAdded,
      };

  factory EvidenceItem.fromJson(Map<String, dynamic> json) => EvidenceItem(
        id: json['id'] as String? ?? '',
        title: json['title'] as String? ?? '',
        category: json['category'] as String? ?? 'Screenshot',
        orderRef: json['orderRef'] as String? ?? '',
        paymentRef: json['paymentRef'] as String? ?? '',
        fileLocationOrNote: json['fileLocationOrNote'] as String? ?? '',
        dateAdded: json['dateAdded'] as String? ?? '',
      );
}
