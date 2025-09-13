// lib/models/sale.dart
class Sale {
  final String id;
  final String? customerId; // optional for walk-in
  final double subtotal;
  final double tax;
  final double discount;
  final double total;
  final String paymentMethod;
  final String date;

  Sale({
    required this.id,
    this.customerId,
    required this.subtotal,
    required this.tax,
    required this.discount,
    required this.total,
    required this.paymentMethod,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'customer_id': customerId,
        'subtotal': subtotal,
        'tax': tax,
        'discount': discount,
        'total': total,
        'payment_method': paymentMethod,
        'date': date,
      };

  factory Sale.fromMap(Map<String, dynamic> m) => Sale(
        id: m['id'] as String,
        customerId: m['customer_id'] as String?,
        subtotal: (m['subtotal'] as num).toDouble(),
        tax: (m['tax'] as num).toDouble(),
        discount: (m['discount'] as num).toDouble(),
        total: (m['total'] as num).toDouble(),
        paymentMethod: m['payment_method'] as String,
        date: m['date'] as String,
      );
}
