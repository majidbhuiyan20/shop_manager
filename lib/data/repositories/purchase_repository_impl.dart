import '../../domain/entities/purchase.dart';
import '../../domain/repositories/purchase_repository.dart';
import '../datasources/purchase_local_datasource.dart';
import '../models/purchase_model.dart';

class PurchaseRepositoryImpl implements PurchaseRepository {
  final PurchaseLocalDataSource _localDataSource;

  PurchaseRepositoryImpl(this._localDataSource);

  @override
  Future<void> addPurchase(Purchase purchase) async {
    final model = PurchaseModel.fromEntity(purchase as PurchaseModel);
    await _localDataSource.addPurchase(model);
  }

  @override
  Future<Purchase?> getPurchaseById(String id) async {
    return await _localDataSource.getPurchaseById(id);
  }

  @override
  Future<List<Purchase>> getAllPurchases() async {
    return await _localDataSource.getAllPurchases();
  }

  @override
  Future<List<Purchase>> getPurchasesBySupplier(String supplierId) async {
    return await _localDataSource.getPurchasesBySupplier(supplierId);
  }

  @override
  Future<List<Purchase>> getPurchasesByDateRange(
      DateTime start, DateTime end) async {
    final all = await _localDataSource.getAllPurchases();
    return all
        .where((p) =>
            p.purchaseDate.isAfter(start) && p.purchaseDate.isBefore(end))
        .toList();
  }

  @override
  Future<void> updatePurchase(Purchase purchase) async {
    final model = PurchaseModel.fromEntity(purchase as PurchaseModel);
    await _localDataSource.updatePurchase(model);
  }

  @override
  Future<void> deletePurchase(String id) async {
    await _localDataSource.deletePurchase(id);
  }

  @override
  Future<List<Purchase>> getPendingPurchases() async {
    final all = await _localDataSource.getAllPurchases();
    return all.where((p) => p.paymentStatus == 'pending').toList();
  }
}
