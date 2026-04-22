import '../../domain/entities/category.dart';
import '../../domain/repositories/category_repository.dart';
import '../datasources/category_local_datasource.dart';
import '../models/category_model.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final CategoryLocalDataSource categoryLocalDataSource;

  CategoryRepositoryImpl(this.categoryLocalDataSource);

  @override
  Future<void> addCategory(Category category) async {
    final categoryModel = CategoryModel.fromEntity(category);
    await categoryLocalDataSource.addCategory(categoryModel);
  }

  @override
  Future<List<Category>> getAllCategories() async {
    final categories = await categoryLocalDataSource.getAllCategories();
    return categories.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Category?> getCategoryById(String id) async {
    final category = await categoryLocalDataSource.getCategoryById(id);
    return category?.toEntity();
  }

  @override
  Future<void> updateCategory(Category category) async {
    final categoryModel = CategoryModel.fromEntity(category);
    await categoryLocalDataSource.updateCategory(categoryModel);
  }

  @override
  Future<void> deleteCategory(String id) async {
    await categoryLocalDataSource.deleteCategory(id);
  }
}
