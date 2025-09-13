// lib/providers/app_provider.dart
import 'package:flutter/material.dart';
import '../repositories/repository.dart';

class AppProvider extends ChangeNotifier {
  final Repository _repo = Repository();

  // data caches
  List<Map<String, dynamic>> items = [];
  List<Map<String, dynamic>> suppliers = [];
  List<Map<String, dynamic>> purchases = [];
  List<Map<String, dynamic>> batches = [];
  List<Map<String, dynamic>> customers = [];
  List<Map<String, dynamic>> sales = [];
  List<Map<String, dynamic>> users = [];

  bool isLoading = false;

  // Load initial sets
  Future<void> loadInitialData() async {
    isLoading = true;
    notifyListeners();

    try {
      items = await _repo.getItems();
      suppliers = await _repo.getSuppliers();
      purchases = await _repo.getPurchases();
      batches = await _repo.getProductionBatches();
      customers = await _repo.getCustomers();
      sales = await _repo.getSales();
      users = await _repo.getUsers();
    } catch (e) {
      debugPrint('Error loading initial data: $e');
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ---------- Items ----------
  Future<void> addItem(Map<String, dynamic> item) async {
    await _repo.createItem(item);
    items = await _repo.getItems();
    notifyListeners();
  }

  Future<void> updateItem(String id, Map<String, dynamic> changes) async {
    await _repo.updateItem(id, changes);
    items = await _repo.getItems();
    notifyListeners();
  }

  Future<void> deleteItem(String id) async {
    await _repo.deleteItem(id);
    items = await _repo.getItems();
    notifyListeners();
  }

  // ---------- Suppliers ----------
  Future<void> addSupplier(Map<String, dynamic> supplier) async {
    await _repo.createSupplier(supplier);
    suppliers = await _repo.getSuppliers();
    notifyListeners();
  }

  Future<void> addPurchase(Map<String, dynamic> purchase) async {
    await _repo.createPurchase(purchase);
    purchases = await _repo.getPurchases();
    // also update raw item stock if purchase.item_code exists
    final item = await _repo.findItemByCode(purchase['item_code']);
    if (item != null) {
      // add weight to existing raw item
      await _repo.updateItemQtyAndWeight(item['id'] as String, 0, purchase['weight'] as double);
    } else {
      // create new raw item entry (example code)
      await _repo.createItem({
        'code': purchase['item_code'],
        'name': purchase['item_code'],
        'type': 'Raw',
        'carat': purchase['carat'] ?? '24',
        'weight': purchase['weight'],
        'qty': 1,
        'buy_price': purchase['price_per_g'],
        'sell_price': 0.0,
        'id': null, // repository will set id
      });
    }
    notifyListeners();
  }

  // ---------- Production ----------
  Future<void> createProductionBatch(Map<String, dynamic> batch, List<Map<String, dynamic>> outputs, {String? rawItemCode}) async {
    await _repo.createProductionBatch(batch, outputs);
    batches = await _repo.getProductionBatches();
    // deduct raw material from rawItemCode if provided
    if (rawItemCode != null) {
      final raw = await _repo.findItemByCode(rawItemCode);
      if (raw != null) {
        final weightIn = batch['weight_in'] as double;
        await _repo.updateItemQtyAndWeight(raw['id'] as String, 0, -weightIn);
      }
    }
    items = await _repo.getItems();
    notifyListeners();
  }

  // ---------- Sales ----------
  Future<void> createSale(Map<String, dynamic> sale, List<Map<String, dynamic>> saleItems) async {
    await _repo.createSale(sale, saleItems);
    sales = await _repo.getSales();
    items = await _repo.getItems();
    notifyListeners();
  }

  // ---------- Customers ----------
  Future<void> addCustomer(Map<String, dynamic> c) async {
    await _repo.createCustomer(c);
    customers = await _repo.getCustomers();
    notifyListeners();
  }

  // ---------- Users ----------
  Future<void> addUser(Map<String, dynamic> u) async {
    await _repo.createUser(u);
    users = await _repo.getUsers();
    notifyListeners();
  }

  Future<Map<String, dynamic>?> authenticate(String username, String password) async {
    return await _repo.authenticate(username, password);
  }
}
