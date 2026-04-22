import '../../domain/entities/supplier.dart';

abstract class SupplierRepository {
  Future<void> addSupplier(Supplier supplier);
  Future<List<Supplier>> getAllSuppliers();
  Future<Supplier?> getSupplierById(String id);
  Future<void> updateSupplier(Supplier supplier);
  Future<void> deleteSupplier(String id);
}
