class PoDelayModel {
  final String material;
  final String description;
  final int delayDays;
  final DateTime deliveryDate;
  final DateTime postDate;

  PoDelayModel({
    required this.material,
    required this.description,
    required this.delayDays,
    required this.deliveryDate,
    required this.postDate,
  });

  factory PoDelayModel.fromJson(Map<String, dynamic> json) {
    return PoDelayModel(
      material: json['Matnr'] ?? '',
      description: json['Maktx'] ?? '',
      delayDays: json['DelayDays'] ?? 0,
      deliveryDate: _parseSapDate(json['DelivDate']),
      postDate: _parseSapDate(json['PostDate']),
    );
  }

  static DateTime _parseSapDate(String sapDate) {
    final regex = RegExp(r'\d+');
    final match = regex.firstMatch(sapDate);
    if (match != null) {
      final milliseconds = int.parse(match.group(0)!);
      return DateTime.fromMillisecondsSinceEpoch(milliseconds);
    }
    return DateTime.now();
  }
}