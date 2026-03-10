class RejectionModel {
  final String material;
  final String description;
  final String receiptQty;
  final String acceptedQty;
  final String rejectedQty;
  final String type;

  RejectionModel({
    required this.material,
    required this.description,
    required this.receiptQty,
    required this.acceptedQty,
    required this.rejectedQty,
    required this.type,
  });

  factory RejectionModel.fromJson(Map<String, dynamic> json) {
    return RejectionModel(
      material: json['Matnr'] ?? '',
      description: json['Maktx'] ?? '',
      receiptQty: json['ReceiptQty'] ?? '0',
      acceptedQty: json['AcceptedQty'] ?? '0',
      rejectedQty: json['RejectedQty'] ?? '0',
      type: json['stk_type'] ?? '',
    );
  }
}