import 'package:flutter/material.dart';

class PoCard extends StatelessWidget {
  final String po;
  final String vendor;
  final String amount;
  final String type;
  final String group;
  final String date;
  final String aging;

  const PoCard({
    super.key,
    required this.po,
    required this.vendor,
    required this.amount,
    required this.type,
    required this.group,
    required this.date,
    required this.aging,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [Color(0xFFFFF0D8), Color(0xFFFFC254)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Header
          Row(
            children: [
              CircleAvatar(
                radius: 12,
                backgroundColor: Colors.blue.shade100,
                child: const Text("1", style: TextStyle(fontSize: 12)),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  "PO NO: $po",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(aging, style: const TextStyle(color: Colors.white, fontSize: 12)),
              )
            ],
          ),

          const SizedBox(height: 12),

          Text("VENDOR: $vendor"),
          Text("AMOUNT: $amount"),
          Text("Type: $type"),
          Text("Purchase Grp: $group"),

          const SizedBox(height: 12),

          //Buttons
          Row(
            children: [
              _actionChip(Icons.schedule, "Delay ALV", Colors.blue),
              const SizedBox(width: 8),
              _actionChip(Icons.close, "Rejection ALV", Colors.red),
            ],
          )
        ],
      ),
    );
  }

  Widget _actionChip(IconData icon, String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 4),
          Text(text, style: TextStyle(color: color)),
        ],
      ),
    );
  }
}
