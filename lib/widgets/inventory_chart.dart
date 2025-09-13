import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class InventoryChart extends StatelessWidget {
  const InventoryChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Inventory Levels", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SizedBox(
              height: 200,
              child: BarChart(
                BarChartData(
                  titlesData: FlTitlesData(show: true),
                  barGroups: [
                    BarChartGroupData(x: 0, barRods: [BarChartRodData(toY: 3, color: Colors.amber)]),
                    BarChartGroupData(x: 1, barRods: [BarChartRodData(toY: 4, color: Colors.amber)]),
                    BarChartGroupData(x: 2, barRods: [BarChartRodData(toY: 2, color: Colors.amber)]),
                    BarChartGroupData(x: 3, barRods: [BarChartRodData(toY: 5, color: Colors.amber)]),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
