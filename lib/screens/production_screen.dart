import 'package:flutter/material.dart';

class ProductionScreen extends StatefulWidget {
  const ProductionScreen({super.key});

  @override
  State<ProductionScreen> createState() => _ProductionScreenState();
}

class _ProductionScreenState extends State<ProductionScreen> {
  final TextEditingController rawGoldController = TextEditingController();
  final TextEditingController productController = TextEditingController();
  final TextEditingController lossController = TextEditingController();

  double? lossResult;

  void calculateLoss() {
    double raw = double.tryParse(rawGoldController.text) ?? 0;
    double prod = double.tryParse(productController.text) ?? 0;
    setState(() {
      lossResult = raw - prod;
      lossController.text = lossResult!.toStringAsFixed(2);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Production / Fonte")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: rawGoldController,
              decoration: const InputDecoration(
                labelText: "Raw Gold (g)",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: productController,
              decoration: const InputDecoration(
                labelText: "Final Products Weight (g)",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: calculateLoss,
              icon: const Icon(Icons.calculate),
              label: const Text("Calculate Loss"),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: lossController,
              decoration: const InputDecoration(
                labelText: "Calculated Loss (g)",
                border: OutlineInputBorder(),
              ),
              readOnly: true,
            ),
            if (lossResult != null) ...[
              const SizedBox(height: 20),
              Text(
                "Loss: ${lossResult!.toStringAsFixed(2)} g",
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
