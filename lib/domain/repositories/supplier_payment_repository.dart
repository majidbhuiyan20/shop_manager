import '../entities/supplier_payment.dart';

abstract class SupplierPaymentRepository {
  Future<void> addPayment(SupplierPayment payment);
  Future<SupplierPayment?> getPaymentById(String id);
  Future<List<SupplierPayment>> getAllPayments();
  Future<List<SupplierPayment>> getPaymentsBySupplier(String supplierId);
  Future<List<SupplierPayment>> getPaymentsByPurchase(String purchaseId);
  Future<void> updatePayment(SupplierPayment payment);
  Future<void> deletePayment(String id);
}
