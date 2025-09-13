import 'package:flutter/material.dart';

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  final TextEditingController customerController = TextEditingController();
  final TextEditingController productController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  final List<Map<String, dynamic>> sales = [];

  void addSale() {
    setState(() {
      sales.add({
        "customer": customerController.text,
        "product": productController.text,
        "price": double.tryParse(priceController.text) ?? 0,
      });
      customerController.clear();
      productController.clear();
      priceController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sales & Invoices")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: customerController,
              decoration: const InputDecoration(
                labelText: "Customer Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: productController,
              decoration: const InputDecoration(
                labelText: "Product",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: priceController,
              decoration: const InputDecoration(
                labelText: "Price (DZD)",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: addSale,
              icon: const Icon(Icons.add_shopping_cart),
              label: const Text("Add Sale"),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text("Customer")),
                    DataColumn(label: Text("Product")),
                    DataColumn(label: Text("Price (DZD)")),
                  ],
                  rows: sales
                      .map(
                        (s) => DataRow(cells: [
                          DataCell(Text(s["customer"])),
                          DataCell(Text(s["product"])),
                          DataCell(Text(s["price"].toString())),
                        ]),
                      )
                      .toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
