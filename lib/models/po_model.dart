// class PurchaseOrder {
//   final String poNumber;
//   final String vendor;
//   final String amount;
//   final String type;
//   final String purchaseGroup;
//   final String date;
//   final int daysLeft;
//
//   PurchaseOrder({
//     required this.poNumber,
//     required this.vendor,
//     required this.amount,
//     required this.type,
//     required this.purchaseGroup,
//     required this.date,
//     required this.daysLeft,
//   });
// }

class PoModel {
  final String purchaseOrder;
  final String vendorName;
  final String totalAmount;
  final String currency;
  final String createdDate;

  PoModel({
    required this.purchaseOrder,
    required this.vendorName,
    required this.totalAmount,
    required this.currency,
    required this.createdDate,
  });
}
