import 'package:sqflite/sqflite.dart';
import '../models/product_model.dart';
import 'database_helper.dart';

class ProductLocalDataSource {
  final DatabaseHelper databaseHelper;

  ProductLocalDataSource(this.databaseHelper);

  Future<void> addProduct(ProductModel product) async {
    final db = await databaseHelper.database;
    await db.insert(
      DatabaseHelper.tableProducts,
      product.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<ProductModel>> getAllProducts() async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableProducts,
      orderBy: '${DatabaseHelper.colProductName} ASC',
    );
    return result.map((json) => ProductModel.fromJson(json)).toList();
  }

  Future<ProductModel?> getProductById(String id) async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableProducts,
      where: '${DatabaseHelper.colProductId} = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (result.isNotEmpty) {
      return ProductModel.fromJson(result.first);
    }
    return null;
  }

  Future<ProductModel?> getProductByBarcode(String barcode) async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableProducts,
      where: '${DatabaseHelper.colProductBarcode} = ?',
      whereArgs: [barcode],
      limit: 1,
    );
    if (result.isNotEmpty) {
      return ProductModel.fromJson(result.first);
    }
    return null;
  }

  Future<List<ProductModel>> getProductsByCategory(String categoryId) async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableProducts,
      where: '${DatabaseHelper.colProductCategoryId} = ?',
      whereArgs: [categoryId],
    );
    return result.map((json) => ProductModel.fromJson(json)).toList();
  }

  Future<void> updateProduct(ProductModel product) async {
    final db = await databaseHelper.database;
    await db.update(
      DatabaseHelper.tableProducts,
      product.toJson(),
      where: '${DatabaseHelper.colProductId} = ?',
      whereArgs: [product.id],
    );
  }

  Future<void> deleteProduct(String id) async {
    final db = await databaseHelper.database;
    await db.delete(
      DatabaseHelper.tableProducts,
      where: '${DatabaseHelper.colProductId} = ?',
      whereArgs: [id],
    );
  }
}
