import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/product.dart';
import '../../domain/entities/stock_adjustment.dart';
import 'repository_providers.dart';

// Products Provider
final productsProvider =
    StateNotifierProvider<ProductsNotifier, List<Product>>((ref) {
  return ProductsNotifier(ref, ref.watch(productRepositoryProvider));
});

class ProductsNotifier extends StateNotifier<List<Product>> {
  final Ref ref;
  final productRepository;

  ProductsNotifier(this.ref, this.productRepository) : super([]) {
    _loadProducts();
  }

  Future<void> _loadProducts() async {
    final products = await productRepository.getAllProducts();
    state = products;
  }

  Future<void> addProduct(Product product) async {
    await productRepository.saveProduct(product);
    state = [...state, product];
  }

  Future<void> updateProduct(Product product) async {
    await productRepository.updateProduct(product);
    state = [
      for (final p in state)
        if (p.id == product.id) product else p,
    ];
  }

  Future<void> deleteProduct(String productId) async {
    await productRepository.deleteProduct(productId);
    state = [for (final p in state) if (p.id != productId) p];
  }

  // Stock Operations
  Future<void> increaseStock(String productId, int quantity, String reason) async {
    final product = state.firstWhere((p) => p.id == productId);
    final newStock = product.currentStock + quantity;
    
    // Create adjustment record
    final adjustment = StockAdjustment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      productId: productId,
      previousStock: product.currentStock,
      newStock: newStock,
      reason: reason,
      adjustedBy: 'System', // Can be enhanced with user tracking
      adjustedAt: DateTime.now(),
    );
    
    await productRepository.saveStockAdjustment(adjustment);
    
    // Update product stock
    final updatedProduct =
        product.copyWith(currentStock: newStock, updatedAt: DateTime.now());
    await updateProduct(updatedProduct);
  }

  Future<void> decreaseStock(String productId, int quantity, String reason) async {
    final product = state.firstWhere((p) => p.id == productId);
    final newStock = (product.currentStock - quantity).clamp(0, 999999);
    
    // Create adjustment record
    final adjustment = StockAdjustment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      productId: productId,
      previousStock: product.currentStock,
      newStock: newStock,
      reason: reason,
      adjustedBy: 'System',
      adjustedAt: DateTime.now(),
    );
    
    await productRepository.saveStockAdjustment(adjustment);
    
    // Update product stock
    final updatedProduct =
        product.copyWith(currentStock: newStock, updatedAt: DateTime.now());
    await updateProduct(updatedProduct);
  }

  Future<void> adjustStock(String productId, int actualStock, String reason,
      {String? notes}) async {
    final product = state.firstWhere((p) => p.id == productId);
    
    // Create adjustment record
    final adjustment = StockAdjustment(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      productId: productId,
      previousStock: product.currentStock,
      newStock: actualStock,
      reason: reason,
      notes: notes,
      adjustedBy: 'System',
      adjustedAt: DateTime.now(),
    );
    
    await productRepository.saveStockAdjustment(adjustment);
    
    // Update product stock
    final updatedProduct =
        product.copyWith(currentStock: actualStock, updatedAt: DateTime.now());
    await updateProduct(updatedProduct);
  }

  // Search functionality
  List<Product> searchByName(String query) {
    if (query.isEmpty) return state;
    return state
        .where((p) =>
            p.name.toLowerCase().contains(query.toLowerCase()) ||
            (p.barcode?.contains(query) ?? false))
        .toList();
  }

  // Filter functionality
  List<Product> filterByCategory(String categoryId) {
    return state.where((p) => p.categoryId == categoryId).toList();
  }

  List<Product> filterByLowStock() {
    return state.where((p) => p.isLowStock).toList();
  }

  List<Product> filterByOutOfStock() {
    return state.where((p) => p.isOutOfStock).toList();
  }

  Product? findByBarcode(String barcode) {
    try {
      return state.firstWhere((p) => p.barcode == barcode);
    } catch (e) {
      return null;
    }
  }
}

// Stock Adjustments Provider
final stockAdjustmentsProvider =
    StateNotifierProvider<StockAdjustmentsNotifier, List<StockAdjustment>>(
        (ref) {
  return StockAdjustmentsNotifier(
      ref, ref.watch(stockAdjustmentRepositoryProvider));
});

class StockAdjustmentsNotifier extends StateNotifier<List<StockAdjustment>> {
  final Ref ref;
  final stockAdjustmentRepository;

  StockAdjustmentsNotifier(this.ref, this.stockAdjustmentRepository) : super([]) {
    _loadAdjustments();
  }

  Future<void> _loadAdjustments() async {
    final adjustments = await stockAdjustmentRepository.getAllAdjustments();
    state = adjustments;
  }

  Future<void> addAdjustment(StockAdjustment adjustment) async {
    await stockAdjustmentRepository.saveAdjustment(adjustment);
    state = [...state, adjustment];
  }

  List<StockAdjustment> getAdjustmentsForProduct(String productId) {
    return state.where((a) => a.productId == productId).toList();
  }
}

// Search query provider (for UI state)
final productSearchQueryProvider = StateProvider<String>((ref) => '');

// Selected category filter provider
final selectedCategoryFilterProvider = StateProvider<String?>((ref) => null);

// Stock filter mode provider
final stockFilterProvider = StateProvider<String>((ref) => 'all'); // 'all', 'low', 'out'

// Filtered products provider
final filteredProductsProvider = Provider<List<Product>>((ref) {
  final products = ref.watch(productsProvider);
  final searchQuery = ref.watch(productSearchQueryProvider);
  final categoryFilter = ref.watch(selectedCategoryFilterProvider);
  final stockFilter = ref.watch(stockFilterProvider);

  var filtered = products;

  // Apply search filter
  if (searchQuery.isNotEmpty) {
    filtered = filtered
        .where((p) =>
            p.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
            (p.barcode?.contains(searchQuery) ?? false))
        .toList();
  }

  // Apply category filter
  if (categoryFilter != null) {
    filtered = filtered.where((p) => p.categoryId == categoryFilter).toList();
  }

  // Apply stock filter
  if (stockFilter == 'low') {
    filtered = filtered.where((p) => p.isLowStock).toList();
  } else if (stockFilter == 'out') {
    filtered = filtered.where((p) => p.isOutOfStock).toList();
  }

  return filtered;
});

// Statistics providers
final lowStockCountProvider = Provider<int>((ref) {
  final products = ref.watch(productsProvider);
  return products.where((p) => p.isLowStock).length;
});

final outOfStockCountProvider = Provider<int>((ref) {
  final products = ref.watch(productsProvider);
  return products.where((p) => p.isOutOfStock).length;
});

final totalStockValueProvider = Provider<double>((ref) {
  final products = ref.watch(productsProvider);
  return products.fold<double>(0, (sum, p) => sum + p.totalValue);
});
