import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/database_helper.dart';
import '../../data/datasources/store_local_datasource.dart';
import '../../data/datasources/category_local_datasource.dart';
import '../../data/datasources/unit_local_datasource.dart';
import '../../data/datasources/supplier_local_datasource.dart';
import '../../data/datasources/product_local_datasource.dart';
import '../../data/datasources/stock_adjustment_local_datasource.dart';
import '../../data/datasources/purchase_local_datasource.dart';
import '../../data/datasources/supplier_payment_local_datasource.dart';
import '../../data/repositories/store_repository_impl.dart';
import '../../data/repositories/category_repository_impl.dart';
import '../../data/repositories/unit_repository_impl.dart';
import '../../data/repositories/supplier_repository_impl.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../data/repositories/stock_adjustment_repository_impl.dart';
import '../../data/repositories/purchase_repository_impl.dart';
import '../../data/repositories/supplier_payment_repository_impl.dart';
import '../../domain/repositories/store_repository.dart';
import '../../domain/repositories/category_repository.dart';
import '../../domain/repositories/unit_repository.dart';
import '../../domain/repositories/supplier_repository.dart';
import '../../domain/repositories/product_repository.dart';
import '../../domain/repositories/stock_adjustment_repository.dart';
import '../../domain/repositories/purchase_repository.dart';
import '../../domain/repositories/supplier_payment_repository.dart';

// Database provider
final databaseHelperProvider = Provider((ref) {
  return DatabaseHelper();
});

// Data sources
final storeLocalDataSourceProvider = Provider((ref) {
  return StoreLocalDataSource(ref.watch(databaseHelperProvider));
});

final categoryLocalDataSourceProvider = Provider((ref) {
  return CategoryLocalDataSource(ref.watch(databaseHelperProvider));
});

final unitLocalDataSourceProvider = Provider((ref) {
  return UnitLocalDataSource(ref.watch(databaseHelperProvider));
});

final supplierLocalDataSourceProvider = Provider((ref) {
  return SupplierLocalDataSource(ref.watch(databaseHelperProvider));
});

// Repositories
final storeRepositoryProvider = Provider<StoreRepository>((ref) {
  return StoreRepositoryImpl(ref.watch(storeLocalDataSourceProvider));
});

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return CategoryRepositoryImpl(ref.watch(categoryLocalDataSourceProvider));
});

final unitRepositoryProvider = Provider<UnitRepository>((ref) {
  return UnitRepositoryImpl(ref.watch(unitLocalDataSourceProvider));
});

final supplierRepositoryProvider = Provider<SupplierRepository>((ref) {
  return SupplierRepositoryImpl(ref.watch(supplierLocalDataSourceProvider));
});

// Product data source
final productLocalDataSourceProvider = Provider((ref) {
  return ProductLocalDataSource(ref.watch(databaseHelperProvider));
});

// Stock adjustment data source
final stockAdjustmentLocalDataSourceProvider = Provider((ref) {
  return StockAdjustmentLocalDataSource(ref.watch(databaseHelperProvider));
});

// Product repository
final productRepositoryProvider = Provider<ProductRepository>((ref) {
  return ProductRepositoryImpl(ref.watch(productLocalDataSourceProvider));
});

// Stock adjustment repository
final stockAdjustmentRepositoryProvider =
    Provider<StockAdjustmentRepository>((ref) {
  return StockAdjustmentRepositoryImpl(
      ref.watch(stockAdjustmentLocalDataSourceProvider));
});

// Purchase data source
final purchaseLocalDataSourceProvider = Provider((ref) {
  return PurchaseLocalDataSource(ref.watch(databaseHelperProvider));
});

// Supplier payment data source
final supplierPaymentLocalDataSourceProvider = Provider((ref) {
  return SupplierPaymentLocalDataSource(ref.watch(databaseHelperProvider));
});

// Purchase repository
final purchaseRepositoryProvider = Provider<PurchaseRepository>((ref) {
  return PurchaseRepositoryImpl(ref.watch(purchaseLocalDataSourceProvider));
});

// Supplier payment repository
final supplierPaymentRepositoryProvider =
    Provider<SupplierPaymentRepository>((ref) {
  return SupplierPaymentRepositoryImpl(
      ref.watch(supplierPaymentLocalDataSourceProvider));
});
