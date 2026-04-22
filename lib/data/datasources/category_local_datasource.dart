import 'package:sqflite/sqflite.dart';
import '../models/category_model.dart';
import 'database_helper.dart';

class CategoryLocalDataSource {
  final DatabaseHelper databaseHelper;

  CategoryLocalDataSource(this.databaseHelper);

  Future<void> addCategory(CategoryModel category) async {
    final db = await databaseHelper.database;
    await db.insert(
      DatabaseHelper.tableCategories,
      category.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<CategoryModel>> getAllCategories() async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableCategories,
      orderBy: '${DatabaseHelper.colCategoryCreatedAt} DESC',
    );
    return result.map((json) => CategoryModel.fromJson(json)).toList();
  }

  Future<CategoryModel?> getCategoryById(String id) async {
    final db = await databaseHelper.database;
    final result = await db.query(
      DatabaseHelper.tableCategories,
      where: '${DatabaseHelper.colCategoryId} = ?',
      whereArgs: [id],
      limit: 1,
    );
    if (result.isNotEmpty) {
      return CategoryModel.fromJson(result.first);
    }
    return null;
  }

  Future<void> updateCategory(CategoryModel category) async {
    final db = await databaseHelper.database;
    await db.update(
      DatabaseHelper.tableCategories,
      category.toJson(),
      where: '${DatabaseHelper.colCategoryId} = ?',
      whereArgs: [category.id],
    );
  }

  Future<void> deleteCategory(String id) async {
    final db = await databaseHelper.database;
    await db.delete(
      DatabaseHelper.tableCategories,
      where: '${DatabaseHelper.colCategoryId} = ?',
      whereArgs: [id],
    );
  }
}
