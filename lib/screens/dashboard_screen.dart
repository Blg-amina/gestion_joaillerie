import 'package:flutter/material.dart';
import '../widgets/kpi_card.dart';
import '../widgets/sales_chart.dart';
import '../widgets/inventory_chart.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SingleChildScrollView(
        child: Column(
          children: [
            // KPIs
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Expanded(child: KpiCard(title: "Total Sales", value: "120,000 DA", icon: Icons.sell)),
                SizedBox(width: 12),
                Expanded(child: KpiCard(title: "Total Stock", value: "450 g", icon: Icons.inventory)),
                SizedBox(width: 12),
                Expanded(child: KpiCard(title: "Purchases", value: "80,000 DA", icon: Icons.shopping_cart)),
                SizedBox(width: 12),
                Expanded(child: KpiCard(title: "Profit / Loss", value: "+40,000 DA", icon: Icons.trending_up)),
              ],
            ),
            const SizedBox(height: 20),
            // Charts
            Row(
              children: const [
                Expanded(child: SalesChart()),
                SizedBox(width: 16),
                Expanded(child: InventoryChart()),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
