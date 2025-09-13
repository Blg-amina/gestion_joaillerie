// lib/db/app_database.dart
import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:sqflite_common/sqlite_api.dart';

class AppDatabase {
  static DatabaseFactory? _factory;
  static Database? _db;

  /// Call at app startup
  static Future<void> init() async {
    // Initialize ffi for desktop
    sqfliteFfiInit();
    _factory = databaseFactoryFfi;

    // create data directory next to project (or adapt path_provider if packaged)
    final dbDir = Directory(p.join(Directory.current.path, 'data'));
    if (!await dbDir.exists()) {
      await dbDir.create(recursive: true);
    }
    final path = p.join(dbDir.path, 'jewelry.db');

    _db = await _factory!.openDatabase(path, options: OpenDatabaseOptions(
      version: 1,
      onCreate: (db, version) async {
        // Items (raw + finished)
        await db.execute('''
          CREATE TABLE items(
            id TEXT PRIMARY KEY,
            code TEXT,
            name TEXT,
            type TEXT,
            carat TEXT,
            weight REAL,
            qty INTEGER,
            buy_price REAL,
            sell_price REAL
          );
        ''');

        // Suppliers
        await db.execute('''
          CREATE TABLE suppliers(
            id TEXT PRIMARY KEY,
            name TEXT,
            phone TEXT,
            material_type TEXT
          );
        ''');

        // Purchases
        await db.execute('''
          CREATE TABLE purchases(
            id TEXT PRIMARY KEY,
            supplier_id TEXT,
            item_code TEXT,
            weight REAL,
            price_per_g REAL,
            total REAL,
            date TEXT
          );
        ''');

        // Production batches (metadata)
        await db.execute('''
          CREATE TABLE production_batches(
            id TEXT PRIMARY KEY,
            metal_type TEXT,
            carat_in TEXT,
            carat_out TEXT,
            weight_in REAL,
            wastage_percent REAL,
            labor_cost REAL,
            other_cost REAL,
            average_cost_per_g REAL,
            date TEXT
          );
        ''');

        // Each output item from a batch
        await db.execute('''
          CREATE TABLE production_outputs(
            id TEXT PRIMARY KEY,
            batch_id TEXT,
            item_code TEXT,
            name TEXT,
            type TEXT,
            carat TEXT,
            weight REAL,
            qty INTEGER,
            cost_per_item REAL
          );
        ''');

        // Customers
        await db.execute('''
          CREATE TABLE customers(
            id TEXT PRIMARY KEY,
            name TEXT,
            phone TEXT,
            address TEXT
          );
        ''');

        // Sales (invoice header)
        await db.execute('''
          CREATE TABLE sales(
            id TEXT PRIMARY KEY,
            customer_id TEXT,
            subtotal REAL,
            tax REAL,
            discount REAL,
            total REAL,
            payment_method TEXT,
            date TEXT
          );
        ''');

        // Sale items (invoice lines)
        await db.execute('''
          CREATE TABLE sale_items(
            id TEXT PRIMARY KEY,
            sale_id TEXT,
            item_code TEXT,
            name TEXT,
            weight REAL,
            price_per_g REAL,
            qty INTEGER,
            total REAL
          );
        ''');

        // Users
        await db.execute('''
          CREATE TABLE users(
            id TEXT PRIMARY KEY,
            username TEXT,
            password TEXT,
            role TEXT
          );
        ''');

        // Activity logs
        await db.execute('''
          CREATE TABLE activity_logs(
            id TEXT PRIMARY KEY,
            user_id TEXT,
            action TEXT,
            date TEXT
          );
        ''');
      },
    ));
  }

  static Database get db {
    if (_db == null) {
      throw Exception('Database not initialized. Call AppDatabase.init() first.');
    }
    return _db!;
  }
}
