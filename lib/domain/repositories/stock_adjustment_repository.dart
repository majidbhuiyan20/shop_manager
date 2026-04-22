import '../entities/stock_adjustment.dart';

abstract class StockAdjustmentRepository {
  Future<List<StockAdjustment>> getAllAdjustments();
  Future<List<StockAdjustment>> getAdjustmentsForProduct(String productId);
  Future<void> saveAdjustment(StockAdjustment adjustment);
}
