import 'package:flutter/material.dart';

class StockScreen extends StatefulWidget {
  const StockScreen({super.key});

  @override
  State<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends State<StockScreen> {
  final List<Map<String, dynamic>> _items = [
    {"name": "ذهب خام", "quantity": 10, "price": 12000},
    {"name": "خاتم", "quantity": 5, "price": 20000},
    {"name": "سلسلة", "quantity": 2, "price": 35000},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("📦 إدارة المخزون"),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              _showAddItemDialog(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: DataTable(
            columns: const [
              DataColumn(label: Text("المنتج")),
              DataColumn(label: Text("الكمية")),
              DataColumn(label: Text("السعر (دج)")),
            ],
            rows: _items.map((item) {
              return DataRow(
                cells: [
                  DataCell(Text(item["name"])),
                  DataCell(Text(item["quantity"].toString())),
                  DataCell(Text(item["price"].toString())),
                ],
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  void _showAddItemDialog(BuildContext context) {
    final nameController = TextEditingController();
    final qtyController = TextEditingController();
    final priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("➕ إضافة منتج"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: nameController, decoration: const InputDecoration(labelText: "اسم المنتج")),
            TextField(controller: qtyController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "الكمية")),
            TextField(controller: priceController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "السعر")),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("إلغاء")),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _items.add({
                  "name": nameController.text,
                  "quantity": int.tryParse(qtyController.text) ?? 0,
                  "price": int.tryParse(priceController.text) ?? 0,
                });
              });
              Navigator.pop(context);
            },
            child: const Text("إضافة"),
          ),
        ],
      ),
    );
  }
}
