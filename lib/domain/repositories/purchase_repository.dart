import '../entities/purchase.dart';

abstract class PurchaseRepository {
  Future<void> addPurchase(Purchase purchase);
  Future<Purchase?> getPurchaseById(String id);
  Future<List<Purchase>> getAllPurchases();
  Future<List<Purchase>> getPurchasesBySupplier(String supplierId);
  Future<List<Purchase>> getPurchasesByDateRange(DateTime start, DateTime end);
  Future<void> updatePurchase(Purchase purchase);
  Future<void> deletePurchase(String id);
  Future<List<Purchase>> getPendingPurchases();
}
