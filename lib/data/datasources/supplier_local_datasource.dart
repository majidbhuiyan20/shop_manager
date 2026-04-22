import 'package:sqflite/sqflite.dart';
import '../models/supplier_model.dart';
import 'database_helper.dart';

class SupplierLocalDataSource {
  final DatabaseHelper databaseHelper;

  SupplierLocalDataSource(this.databaseHelper);

  Future<void> addSupplier(SupplierModel supplier) async {
    final db = await databaseHelper.database;
    await db.insert(
      DatabaseHelper.tableSuppliers,
      supplier.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<SupplierModel>> getAllSuppliers() async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableSuppliers,
      orderBy: '${DatabaseHelper.colSupplierCreatedAt} DESC',
    );
    return result.map((json) => SupplierModel.fromJson(json)).toList();
  }

  Future<SupplierModel?> getSupplierById(String id) async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableSuppliers,
      where: '${DatabaseHelper.colSupplierId} = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (result.isNotEmpty) {
      return SupplierModel.fromJson(result.first);
    }
    return null;
  }

  Future<void> updateSupplier(SupplierModel supplier) async {
    final db = await databaseHelper.database;
    await db.update(
      DatabaseHelper.tableSuppliers,
      supplier.toJson(),
      where: '${DatabaseHelper.colSupplierId} = ?',
      whereArgs: [supplier.id],
    );
  }

  Future<void> deleteSupplier(String id) async {
    final db = await databaseHelper.database;
    await db.delete(
      DatabaseHelper.tableSuppliers,
      where: '${DatabaseHelper.colSupplierId} = ?',
      whereArgs: [id],
    );
  }
}
