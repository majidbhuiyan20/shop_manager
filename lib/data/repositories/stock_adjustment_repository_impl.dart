import '../../domain/entities/stock_adjustment.dart';
import '../../domain/repositories/stock_adjustment_repository.dart';
import '../datasources/stock_adjustment_local_datasource.dart';
import '../models/stock_adjustment_model.dart';

class StockAdjustmentRepositoryImpl implements StockAdjustmentRepository {
  final StockAdjustmentLocalDataSource localDataSource;

  StockAdjustmentRepositoryImpl(this.localDataSource);

  @override
  Future<List<StockAdjustment>> getAllAdjustments() async {
    final models = await localDataSource.getAllAdjustments();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<StockAdjustment>> getAdjustmentsForProduct(
      String productId) async {
    final models = await localDataSource.getAdjustmentsForProduct(productId);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> saveAdjustment(StockAdjustment adjustment) async {
    final model = StockAdjustmentModel.fromEntity(adjustment);
    await localDataSource.addAdjustment(model);
  }
}
