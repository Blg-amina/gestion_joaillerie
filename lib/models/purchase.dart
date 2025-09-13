// lib/models/purchase.dart
class Purchase {
  final String id;
  final String supplierId;
  final String itemCode; // code of raw item (e.g., RAW_GOLD)
  final double weight;
  final double pricePerG;
  final double total;
  final String date; // ISO string

  Purchase({
    required this.id,
    required this.supplierId,
    required this.itemCode,
    required this.weight,
    required this.pricePerG,
    required this.total,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'supplier_id': supplierId,
        'item_code': itemCode,
        'weight': weight,
        'price_per_g': pricePerG,
        'total': total,
        'date': date,
      };

  factory Purchase.fromMap(Map<String, dynamic> m) => Purchase(
        id: m['id'] as String,
        supplierId: m['supplier_id'] as String,
        itemCode: m['item_code'] as String,
        weight: (m['weight'] as num).toDouble(),
        pricePerG: (m['price_per_g'] as num).toDouble(),
        total: (m['total'] as num).toDouble(),
        date: m['date'] as String,
      );
}
