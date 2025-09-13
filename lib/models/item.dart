// lib/models/item.dart
class Item {
  final String id;
  final String code;
  final String name;
  final String type; // e.g. 'Raw', 'Ring', 'Necklace', 'Bracelet'
  final String carat; // e.g. '24', '22', '925'
  final double weight; // total weight in grams (for raw) or per item weight
  final int qty;
  final double buyPrice; // per gram or per item depending on type
  final double sellPrice;

  Item({
    required this.id,
    required this.code,
    required this.name,
    required this.type,
    required this.carat,
    required this.weight,
    required this.qty,
    required this.buyPrice,
    required this.sellPrice,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'code': code,
        'name': name,
        'type': type,
        'carat': carat,
        'weight': weight,
        'qty': qty,
        'buy_price': buyPrice,
        'sell_price': sellPrice,
      };

  factory Item.fromMap(Map<String, dynamic> m) => Item(
        id: m['id'] as String,
        code: m['code'] as String,
        name: m['name'] as String,
        type: m['type'] as String,
        carat: m['carat'] as String,
        weight: (m['weight'] as num).toDouble(),
        qty: m['qty'] as int,
        buyPrice: (m['buy_price'] as num).toDouble(),
        sellPrice: (m['sell_price'] as num).toDouble(),
      );
}
