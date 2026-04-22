import 'package:sqflite/sqflite.dart';
import '../models/store_model.dart';
import 'database_helper.dart';

class StoreLocalDataSource {
  final DatabaseHelper databaseHelper;

  StoreLocalDataSource(this.databaseHelper);

  Future<void> saveStore(StoreModel store) async {
    final db = await databaseHelper.database;
    await db.insert(
      DatabaseHelper.tableStore,
      store.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<StoreModel?> getStore() async {
    final db = await databaseHelper.database;
    final result = await db.query(DatabaseHelper.tableStore, limit: 1);
    if (result.isNotEmpty) {
      return StoreModel.fromJson(result.first);
    }
    return null;
  }

  Future<void> updateStore(StoreModel store) async {
    final db = await databaseHelper.database;
    await db.update(
      DatabaseHelper.tableStore,
      store.toJson(),
      where: '${DatabaseHelper.colStoreId} = ?',
      whereArgs: [store.id],
    );
  }

  Future<void> deleteStore(String id) async {
    final db = await databaseHelper.database;
    await db.delete(
      DatabaseHelper.tableStore,
      where: '${DatabaseHelper.colStoreId} = ?',
      whereArgs: [id],
    );
  }
}
