// lib/models/supplier.dart
class Supplier {
  final String id;
  final String name;
  final String phone;
  final String materialType; // e.g. 'Gold', 'Silver'

  Supplier({
    required this.id,
    required this.name,
    required this.phone,
    required this.materialType,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'phone': phone,
        'material_type': materialType,
      };

  factory Supplier.fromMap(Map<String, dynamic> m) => Supplier(
        id: m['id'] as String,
        name: m['name'] as String,
        phone: m['phone'] as String,
        materialType: m['material_type'] as String,
      );
}
