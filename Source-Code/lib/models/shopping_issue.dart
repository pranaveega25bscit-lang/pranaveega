class ShoppingIssue {
  const ShoppingIssue({
    required this.id,
    required this.title,
    required this.issueType,
    required this.orderNumber,
    required this.sellerName,
    required this.description,
    required this.status,
    required this.createdDate,
    this.supportingInfo = '',
  });

  final String id;
  final String title;
  final String issueType;
  final String orderNumber;
  final String sellerName;
  final String description;
  final String status; // Open, Escalated, Resolved
  final String createdDate;
  final String supportingInfo;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'issueType': issueType,
        'orderNumber': orderNumber,
        'sellerName': sellerName,
        'description': description,
        'status': status,
        'createdDate': createdDate,
        'supportingInfo': supportingInfo,
      };

  factory ShoppingIssue.fromJson(Map<String, dynamic> json) => ShoppingIssue(
        id: json['id'] as String? ?? '',
        title: json['title'] as String? ?? '',
        issueType: json['issueType'] as String? ?? 'Refund Delay',
        orderNumber: json['orderNumber'] as String? ?? '',
        sellerName: json['sellerName'] as String? ?? '',
        description: json['description'] as String? ?? '',
        status: json['status'] as String? ?? 'Open',
        createdDate: json['createdDate'] as String? ?? '',
        supportingInfo: json['supportingInfo'] as String? ?? '',
      );
}
