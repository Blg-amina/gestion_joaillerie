// ignore_for_file: deprecated_member_use, unused_import

import 'dart:io';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';

class PdfInvoice {
  static Future<File> generateInvoice({
    required String customerName,
    required List<Map<String, dynamic>> items,
    required double total,
  }) async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        build: (context) => pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text("فاتورة البيع", style: pw.TextStyle(fontSize: 24, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 16),
            pw.Text("العميل: $customerName"),
            pw.SizedBox(height: 16),
            pw.Table.fromTextArray(
              headers: ["المنتج", "الكمية", "السعر"],
              data: items.map((e) => [e['name'], e['qty'], e['price']]).toList(),
            ),
            pw.SizedBox(height: 16),
            pw.Text("المجموع: $total DA", style: pw.TextStyle(fontSize: 18, fontWeight: pw.FontWeight.bold)),
          ],
        ),
      ),
    );

    final dir = await getTemporaryDirectory();
    final file = File("${dir.path}/invoice.pdf");
    await file.writeAsBytes(await pdf.save());
    return file;
  }
}
