import '../../domain/entities/product.dart';
import '../../domain/repositories/product_repository.dart';
import '../datasources/product_local_datasource.dart';
import '../models/product_model.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductLocalDataSource localDataSource;

  ProductRepositoryImpl(this.localDataSource);

  @override
  Future<List<Product>> getAllProducts() async {
    final models = await localDataSource.getAllProducts();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Product?> getProduct(String id) async {
    final model = await localDataSource.getProductById(id);
    return model?.toEntity();
  }

  @override
  Future<void> saveProduct(Product product) async {
    final model = ProductModel.fromEntity(product);
    await localDataSource.addProduct(model);
  }

  @override
  Future<void> updateProduct(Product product) async {
    final model = ProductModel.fromEntity(product);
    await localDataSource.updateProduct(model);
  }

  @override
  Future<void> deleteProduct(String id) async {
    await localDataSource.deleteProduct(id);
  }

  @override
  Future<Product?> getProductByBarcode(String barcode) async {
    final model = await localDataSource.getProductByBarcode(barcode);
    return model?.toEntity();
  }
}
