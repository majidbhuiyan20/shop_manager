import '../../domain/entities/supplier_payment.dart';
import '../../domain/repositories/supplier_payment_repository.dart';
import '../datasources/supplier_payment_local_datasource.dart';
import '../models/supplier_payment_model.dart';

class SupplierPaymentRepositoryImpl implements SupplierPaymentRepository {
  final SupplierPaymentLocalDataSource _localDataSource;

  SupplierPaymentRepositoryImpl(this._localDataSource);

  @override
  Future<void> addPayment(SupplierPayment payment) async {
    final model = SupplierPaymentModel.fromEntity(payment as SupplierPaymentModel);
    await _localDataSource.addPayment(model);
  }

  @override
  Future<SupplierPayment?> getPaymentById(String id) async {
    return await _localDataSource.getPaymentById(id);
  }

  @override
  Future<List<SupplierPayment>> getAllPayments() async {
    return await _localDataSource.getAllPayments();
  }

  @override
  Future<List<SupplierPayment>> getPaymentsBySupplier(String supplierId) async {
    return await _localDataSource.getPaymentsBySupplier(supplierId);
  }

  @override
  Future<List<SupplierPayment>> getPaymentsByPurchase(String purchaseId) async {
    return await _localDataSource.getPaymentsByPurchase(purchaseId);
  }

  @override
  Future<void> updatePayment(SupplierPayment payment) async {
    final model = SupplierPaymentModel.fromEntity(payment as SupplierPaymentModel);
    await _localDataSource.updatePayment(model);
  }

  @override
  Future<void> deletePayment(String id) async {
    await _localDataSource.deletePayment(id);
  }
}
