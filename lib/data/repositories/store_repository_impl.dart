import '../../domain/entities/store.dart';
import '../../domain/repositories/store_repository.dart';
import '../datasources/store_local_datasource.dart';
import '../models/store_model.dart';

class StoreRepositoryImpl implements StoreRepository {
  final StoreLocalDataSource storeLocalDataSource;

  StoreRepositoryImpl(this.storeLocalDataSource);

  @override
  Future<void> saveStore(Store store) async {
    final storeModel = StoreModel.fromEntity(store);
    await storeLocalDataSource.saveStore(storeModel);
  }

  @override
  Future<Store?> getStore() async {
    final storeModel = await storeLocalDataSource.getStore();
    return storeModel?.toEntity();
  }

  @override
  Future<void> updateStore(Store store) async {
    final storeModel = StoreModel.fromEntity(store);
    await storeLocalDataSource.updateStore(storeModel);
  }

  @override
  Future<void> deleteStore(String id) async {
    await storeLocalDataSource.deleteStore(id);
  }
}
