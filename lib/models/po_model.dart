class PurchaseOrder {
  final String poNumber;
  final String vendor;
  final String amount;
  final String type;
  final String purchaseGroup;
  final String date;
  final int daysLeft;

  PurchaseOrder({
    required this.poNumber,
    required this.vendor,
    required this.amount,
    required this.type,
    required this.purchaseGroup,
    required this.date,
    required this.daysLeft,
  });
}
