// lib/models/production_batch.dart
class ProductionBatch {
  final String id;
  final String metalType; // Gold / Silver
  final String caratIn;
  final String caratOut;
  final double weightIn;
  final double wastagePercent;
  final double laborCost;
  final double otherCost;
  final double averageCostPerG;
  final String date;

  ProductionBatch({
    required this.id,
    required this.metalType,
    required this.caratIn,
    required this.caratOut,
    required this.weightIn,
    required this.wastagePercent,
    required this.laborCost,
    required this.otherCost,
    required this.averageCostPerG,
    required this.date,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'metal_type': metalType,
        'carat_in': caratIn,
        'carat_out': caratOut,
        'weight_in': weightIn,
        'wastage_percent': wastagePercent,
        'labor_cost': laborCost,
        'other_cost': otherCost,
        'average_cost_per_g': averageCostPerG,
        'date': date,
      };

  factory ProductionBatch.fromMap(Map<String, dynamic> m) => ProductionBatch(
        id: m['id'] as String,
        metalType: m['metal_type'] as String,
        caratIn: m['carat_in'] as String,
        caratOut: m['carat_out'] as String,
        weightIn: (m['weight_in'] as num).toDouble(),
        wastagePercent: (m['wastage_percent'] as num).toDouble(),
        laborCost: (m['labor_cost'] as num).toDouble(),
        otherCost: (m['other_cost'] as num).toDouble(),
        averageCostPerG: (m['average_cost_per_g'] as num).toDouble(),
        date: m['date'] as String,
      );
}
