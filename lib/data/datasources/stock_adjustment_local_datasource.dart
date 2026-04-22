import 'package:sqflite/sqflite.dart';
import '../models/stock_adjustment_model.dart';
import 'database_helper.dart';

class StockAdjustmentLocalDataSource {
  final DatabaseHelper databaseHelper;

  StockAdjustmentLocalDataSource(this.databaseHelper);

  Future<void> addAdjustment(StockAdjustmentModel adjustment) async {
    final db = await databaseHelper.database;
    await db.insert(
      DatabaseHelper.tableStockAdjustments,
      adjustment.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<StockAdjustmentModel>> getAllAdjustments() async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableStockAdjustments,
      orderBy: '${DatabaseHelper.colStockAdjustmentAdjustedAt} DESC',
    );
    return result.map((json) => StockAdjustmentModel.fromJson(json)).toList();
  }

  Future<List<StockAdjustmentModel>> getAdjustmentsForProduct(
      String productId) async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableStockAdjustments,
      where: '${DatabaseHelper.colStockAdjustmentProductId} = ?',
      whereArgs: [productId],
      orderBy: '${DatabaseHelper.colStockAdjustmentAdjustedAt} DESC',
    );
    return result.map((json) => StockAdjustmentModel.fromJson(json)).toList();
  }

  Future<StockAdjustmentModel?> getAdjustmentById(String id) async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableStockAdjustments,
      where: '${DatabaseHelper.colStockAdjustmentId} = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (result.isNotEmpty) {
      return StockAdjustmentModel.fromJson(result.first);
    }
    return null;
  }
}
