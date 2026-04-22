import '../../domain/entities/store.dart';

abstract class StoreRepository {
  Future<void> saveStore(Store store);
  Future<Store?> getStore();
  Future<void> updateStore(Store store);
  Future<void> deleteStore(String id);
}
