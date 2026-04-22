import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/store.dart';
import '../../domain/entities/category.dart';
import '../../domain/entities/unit.dart';
import '../../domain/entities/supplier.dart';
import 'repository_providers.dart';

// Store State Provider
final storeProvider = StateNotifierProvider<StoreNotifier, Store?>((ref) {
  return StoreNotifier(ref, ref.watch(storeRepositoryProvider));
});

class StoreNotifier extends StateNotifier<Store?> {
  final Ref ref;
  final storeRepository;

  StoreNotifier(this.ref, this.storeRepository) : super(null) {
    _loadStore();
  }

  Future<void> _loadStore() async {
    final store = await storeRepository.getStore();
    state = store;
  }

  Future<void> createStore(Store store) async {
    await storeRepository.saveStore(store);
    state = store;
  }

  Future<void> updateStore(Store store) async {
    await storeRepository.updateStore(store);
    state = store;
  }
}

// Categories Provider
final categoriesProvider =
    StateNotifierProvider<CategoriesNotifier, List<Category>>((ref) {
  return CategoriesNotifier(ref, ref.watch(categoryRepositoryProvider));
});

class CategoriesNotifier extends StateNotifier<List<Category>> {
  final Ref ref;
  final categoryRepository;

  CategoriesNotifier(this.ref, this.categoryRepository) : super([]) {
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    final categories = await categoryRepository.getAllCategories();
    state = categories;
  }

  Future<void> addCategory(Category category) async {
    await categoryRepository.addCategory(category);
    await _loadCategories();
  }

  Future<void> updateCategory(Category category) async {
    await categoryRepository.updateCategory(category);
    await _loadCategories();
  }

  Future<void> deleteCategory(String id) async {
    await categoryRepository.deleteCategory(id);
    await _loadCategories();
  }
}

// Units Provider
final unitsProvider = StateNotifierProvider<UnitsNotifier, List<Unit>>((ref) {
  return UnitsNotifier(ref, ref.watch(unitRepositoryProvider));
});

class UnitsNotifier extends StateNotifier<List<Unit>> {
  final Ref ref;
  final unitRepository;

  UnitsNotifier(this.ref, this.unitRepository) : super([]) {
    _loadUnits();
  }

  Future<void> _loadUnits() async {
    final units = await unitRepository.getAllUnits();
    state = units;
  }

  Future<void> addUnit(Unit unit) async {
    await unitRepository.addUnit(unit);
    await _loadUnits();
  }

  Future<void> updateUnit(Unit unit) async {
    await unitRepository.updateUnit(unit);
    await _loadUnits();
  }

  Future<void> deleteUnit(String id) async {
    await unitRepository.deleteUnit(id);
    await _loadUnits();
  }
}

// Suppliers Provider
final suppliersProvider =
    StateNotifierProvider<SuppliersNotifier, List<Supplier>>((ref) {
  return SuppliersNotifier(ref, ref.watch(supplierRepositoryProvider));
});

class SuppliersNotifier extends StateNotifier<List<Supplier>> {
  final Ref ref;
  final supplierRepository;

  SuppliersNotifier(this.ref, this.supplierRepository) : super([]) {
    _loadSuppliers();
  }

  Future<void> _loadSuppliers() async {
    final suppliers = await supplierRepository.getAllSuppliers();
    state = suppliers;
  }

  Future<void> addSupplier(Supplier supplier) async {
    await supplierRepository.addSupplier(supplier);
    await _loadSuppliers();
  }

  Future<void> updateSupplier(Supplier supplier) async {
    await supplierRepository.updateSupplier(supplier);
    await _loadSuppliers();
  }

  Future<void> deleteSupplier(String id) async {
    await supplierRepository.deleteSupplier(id);
    await _loadSuppliers();
  }
}
