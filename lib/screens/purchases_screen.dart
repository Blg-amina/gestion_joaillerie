import 'package:flutter/material.dart';

class PurchasesScreen extends StatefulWidget {
  const PurchasesScreen({super.key});

  @override
  State<PurchasesScreen> createState() => _PurchasesScreenState();
}

class _PurchasesScreenState extends State<PurchasesScreen> {
  final List<Map<String, dynamic>> _purchases = [];

  final supplierController = TextEditingController();
  final weightController = TextEditingController();
  final priceController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🛒 تسجيل شراء")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(controller: supplierController, decoration: const InputDecoration(labelText: "المورد")),
                    const SizedBox(height: 8),
                    TextField(controller: weightController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "الوزن (غرام)")),
                    const SizedBox(height: 8),
                    TextField(controller: priceController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "السعر الإجمالي (دج)")),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _addPurchase,
                      child: const Text("تسجيل"),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListView.builder(
                  itemCount: _purchases.length,
                  itemBuilder: (context, index) {
                    final p = _purchases[index];
                    return ListTile(
                      leading: const Icon(Icons.shopping_bag),
                      title: Text("مورد: ${p['supplier']}"),
                      subtitle: Text("وزن: ${p['weight']}غ - السعر: ${p['price']} دج"),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _addPurchase() {
    setState(() {
      _purchases.add({
        "supplier": supplierController.text,
        "weight": double.tryParse(weightController.text) ?? 0,
        "price": int.tryParse(priceController.text) ?? 0,
      });
    });

    supplierController.clear();
    weightController.clear();
    priceController.clear();
  }
}
