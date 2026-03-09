class VendorPerfModel {
  final String vendorName;
  final int totalOrder;
  final int delayedOrder;
  final int onTimeDelivery;
  final String averageDeliveryPercentage;
  final String material;

  VendorPerfModel({
    required this.vendorName,
    required this.totalOrder,
    required this.delayedOrder,
    required this.onTimeDelivery,
    required this.averageDeliveryPercentage,
    required this.material,
  });

  factory VendorPerfModel.fromJson(Map<String, dynamic> json) {
    return VendorPerfModel(
      vendorName: json['VendorName'] ?? '',
      totalOrder: json['TotalOrder'] ?? 0,
      delayedOrder: json['DelayedOrder'] ?? 0,
      onTimeDelivery: json['OnTimeDelivery'] ?? 0,
      averageDeliveryPercentage:
      json['AverageDeliveryTimePercentage'] ?? "0",
      material: json['Material'] ?? '',
    );
  }
}