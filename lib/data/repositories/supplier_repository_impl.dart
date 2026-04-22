import '../../domain/entities/supplier.dart';
import '../../domain/repositories/supplier_repository.dart';
import '../datasources/supplier_local_datasource.dart';
import '../models/supplier_model.dart';

class SupplierRepositoryImpl implements SupplierRepository {
  final SupplierLocalDataSource supplierLocalDataSource;

  SupplierRepositoryImpl(this.supplierLocalDataSource);

  @override
  Future<void> addSupplier(Supplier supplier) async {
    final supplierModel = SupplierModel.fromEntity(supplier);
    await supplierLocalDataSource.addSupplier(supplierModel);
  }

  @override
  Future<List<Supplier>> getAllSuppliers() async {
    final suppliers = await supplierLocalDataSource.getAllSuppliers();
    return suppliers.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Supplier?> getSupplierById(String id) async {
    final supplier = await supplierLocalDataSource.getSupplierById(id);
    return supplier?.toEntity();
  }

  @override
  Future<void> updateSupplier(Supplier supplier) async {
    final supplierModel = SupplierModel.fromEntity(supplier);
    await supplierLocalDataSource.updateSupplier(supplierModel);
  }

  @override
  Future<void> deleteSupplier(String id) async {
    await supplierLocalDataSource.deleteSupplier(id);
  }
}
