import 'package:sqflite/sqflite.dart';
import '../models/unit_model.dart';
import 'database_helper.dart';

class UnitLocalDataSource {
  final DatabaseHelper databaseHelper;

  UnitLocalDataSource(this.databaseHelper);

  Future<void> addUnit(UnitModel unit) async {
    final db = await databaseHelper.database;
    await db.insert(
      DatabaseHelper.tableUnits,
      unit.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<UnitModel>> getAllUnits() async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableUnits,
      orderBy: '${DatabaseHelper.colUnitCreatedAt} DESC',
    );
    return result.map((json) => UnitModel.fromJson(json)).toList();
  }

  Future<UnitModel?> getUnitById(String id) async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableUnits,
      where: '${DatabaseHelper.colUnitId} = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (result.isNotEmpty) {
      return UnitModel.fromJson(result.first);
    }
    return null;
  }

  Future<void> updateUnit(UnitModel unit) async {
    final db = await databaseHelper.database;
    await db.update(
      DatabaseHelper.tableUnits,
      unit.toJson(),
      where: '${DatabaseHelper.colUnitId} = ?',
      whereArgs: [unit.id],
    );
  }

  Future<void> deleteUnit(String id) async {
    final db = await databaseHelper.database;
    await db.delete(
      DatabaseHelper.tableUnits,
      where: '${DatabaseHelper.colUnitId} = ?',
      whereArgs: [id],
    );
  }
}
