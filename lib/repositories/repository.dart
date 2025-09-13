// lib/repositories/repository.dart
import 'package:uuid/uuid.dart';
import '../db/app_database.dart';
import 'package:sqflite_common/sqlite_api.dart';

class Repository {
  final Database _db = AppDatabase.db;
  final Uuid _uuid = const Uuid();

  // ---------- Items ----------
  Future<String> createItem(Map<String, dynamic> data) async {
    final id = _uuid.v4();
    data['id'] = id;
    await _db.insert('items', data);
    return id;
  }

  Future<List<Map<String, dynamic>>> getItems({String? where, List<dynamic>? whereArgs}) async {
    return await _db.query('items', where: where, whereArgs: whereArgs, orderBy: 'name');
  }

  Future<int> updateItem(String id, Map<String, dynamic> changes) async {
    return await _db.update('items', changes, where: 'id=?', whereArgs: [id]);
  }

  Future<int> deleteItem(String id) async {
    return await _db.delete('items', where: 'id=?', whereArgs: [id]);
  }

  // update qty and weight atomically (qtyDelta can be negative)
  Future<void> updateItemQtyAndWeight(String id, int qtyDelta, double weightDelta) async {
    await _db.transaction((txn) async {
      final rows = await txn.query('items', where: 'id=?', whereArgs: [id]);
      if (rows.isEmpty) return;
      final row = rows.first;
      final newQty = (row['qty'] as int) + qtyDelta;
      final newWeight = (row['weight'] as num).toDouble() + weightDelta;
      await txn.update('items', {'qty': newQty, 'weight': newWeight}, where: 'id=?', whereArgs: [id]);
    });
  }

  // ---------- Suppliers ----------
  Future<String> createSupplier(Map<String, dynamic> data) async {
    final id = _uuid.v4();
    data['id'] = id;
    await _db.insert('suppliers', data);
    return id;
  }

  Future<List<Map<String, dynamic>>> getSuppliers() async {
    return await _db.query('suppliers', orderBy: 'name');
  }

  Future<int> updateSupplier(String id, Map<String, dynamic> changes) async {
    return await _db.update('suppliers', changes, where: 'id=?', whereArgs: [id]);
  }

  Future<int> deleteSupplier(String id) async {
    return await _db.delete('suppliers', where: 'id=?', whereArgs: [id]);
  }

  // ---------- Purchases ----------
  Future<String> createPurchase(Map<String, dynamic> data) async {
    final id = _uuid.v4();
    data['id'] = id;
    await _db.insert('purchases', data);
    return id;
  }

  Future<List<Map<String, dynamic>>> getPurchases() async {
    return await _db.query('purchases', orderBy: 'date DESC');
  }

  // ---------- Production Batches ----------
  Future<String> createProductionBatch(Map<String, dynamic> data, List<Map<String, dynamic>> outputs) async {
    final batchId = _uuid.v4();
    data['id'] = batchId;
    await _db.transaction((txn) async {
      await txn.insert('production_batches', data);
      // outputs is list of maps: item_code, name, type, carat, weight, qty, cost_per_item
      for (final out in outputs) {
        final outId = _uuid.v4();
        final outRow = {
          'id': outId,
          'batch_id': batchId,
          'item_code': out['item_code'],
          'name': out['name'],
          'type': out['type'],
          'carat': out['carat'],
          'weight': out['weight'],
          'qty': out['qty'],
          'cost_per_item': out['cost_per_item'] ?? 0.0,
        };
        await txn.insert('production_outputs', outRow);

        // update inventory: find by code, if exists update qty & weight, else insert new item
        final found = await txn.query('items', where: 'code=?', whereArgs: [out['item_code']]);
        if (found.isNotEmpty) {
          final existing = found.first;
          final newQty = (existing['qty'] as int) + (out['qty'] as int);
          final newWeight = (existing['weight'] as num).toDouble() + (out['weight'] as double);
          await txn.update('items', {'qty': newQty, 'weight': newWeight, 'buy_price': out['cost_per_item']}, where: 'id=?', whereArgs: [existing['id']]);
        } else {
          final newItem = {
            'id': _uuid.v4(),
            'code': out['item_code'],
            'name': out['name'],
            'type': out['type'],
            'carat': out['carat'],
            'weight': out['weight'],
            'qty': out['qty'],
            'buy_price': out['cost_per_item'] ?? 0.0,
            'sell_price': 0.0,
          };
          await txn.insert('items', newItem);
        }
      }
    });
    return batchId;
  }

  Future<List<Map<String, dynamic>>> getProductionBatches() async {
    return await _db.query('production_batches', orderBy: 'date DESC');
  }

  Future<List<Map<String, dynamic>>> getProductionOutputs(String batchId) async {
    return await _db.query('production_outputs', where: 'batch_id=?', whereArgs: [batchId]);
  }

  // ---------- Customers ----------
  Future<String> createCustomer(Map<String, dynamic> data) async {
    final id = _uuid.v4();
    data['id'] = id;
    await _db.insert('customers', data);
    return id;
  }

  Future<List<Map<String, dynamic>>> getCustomers() async {
    return await _db.query('customers', orderBy: 'name');
  }

  // ---------- Sales ----------
  Future<String> createSale(Map<String, dynamic> sale, List<Map<String, dynamic>> saleItems) async {
    final saleId = _uuid.v4();
    sale['id'] = saleId;
    await _db.transaction((txn) async {
      await txn.insert('sales', sale);
      for (final si in saleItems) {
        final siId = _uuid.v4();
        final row = {
          'id': siId,
          'sale_id': saleId,
          'item_code': si['item_code'],
          'name': si['name'],
          'weight': si['weight'],
          'price_per_g': si['price_per_g'],
          'qty': si['qty'],
          'total': si['total'],
        };
        await txn.insert('sale_items', row);

        // deduct stock (search item by code)
        final found = await txn.query('items', where: 'code=?', whereArgs: [si['item_code']]);
        if (found.isNotEmpty) {
          final item = found.first;
          final newQty = (item['qty'] as int) - (si['qty'] as int);
          final newWeight = (item['weight'] as num).toDouble() - (si['weight'] as double);
          await txn.update('items', {'qty': newQty, 'weight': newWeight}, where: 'id=?', whereArgs: [item['id']]);
        }
      }
    });
    return saleId;
  }

  Future<List<Map<String, dynamic>>> getSales() async {
    return await _db.query('sales', orderBy: 'date DESC');
  }

  Future<List<Map<String, dynamic>>> getSaleItems(String saleId) async {
    return await _db.query('sale_items', where: 'sale_id=?', whereArgs: [saleId]);
  }

  // ---------- Users ----------
  Future<String> createUser(Map<String, dynamic> data) async {
    final id = _uuid.v4();
    data['id'] = id;
    await _db.insert('users', data);
    return id;
  }

  Future<List<Map<String, dynamic>>> getUsers() async {
    return await _db.query('users', orderBy: 'username');
  }

  Future<Map<String, dynamic>?> authenticate(String username, String password) async {
    // NOTE: In production hash the password
    final rows = await _db.query('users', where: 'username=? AND password=?', whereArgs: [username, password]);
    if (rows.isEmpty) return null;
    return rows.first;
  }

  // ---------- Activity logs ----------
  Future<void> insertLog(String userId, String action) async {
    final id = _uuid.v4();
    await _db.insert('activity_logs', {'id': id, 'user_id': userId, 'action': action, 'date': DateTime.now().toIso8601String()});
  }

  Future<List<Map<String, dynamic>>> getLogs() async {
    return await _db.query('activity_logs', orderBy: 'date DESC');
  }

  // ---------- Misc helpers ----------
  Future<Map<String, dynamic>?> findItemByCode(String code) async {
    final rows = await _db.query('items', where: 'code=?', whereArgs: [code]);
    if (rows.isEmpty) return null;
    return rows.first;
  }
}
