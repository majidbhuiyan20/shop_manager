import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/purchase.dart';
import '../../domain/entities/supplier_payment.dart';
import 'repository_providers.dart';

// Purchase state notifier
class PurchasesNotifier extends StateNotifier<List<Purchase>> {
  final purchaseRepositoryProvider;

  PurchasesNotifier(this.purchaseRepositoryProvider) : super([]) {
    _loadPurchases();
  }

  Future<void> _loadPurchases() async {
    final repo = purchaseRepositoryProvider;
    final purchases = await repo.getAllPurchases();
    state = purchases;
  }

  Future<void> addPurchase(Purchase purchase) async {
    await purchaseRepositoryProvider.addPurchase(purchase);
    state = [...state, purchase];
  }

  Future<void> updatePurchase(Purchase purchase) async {
    await purchaseRepositoryProvider.updatePurchase(purchase);
    state = [
      for (final p in state)
        if (p.id == purchase.id) purchase else p,
    ];
  }

  Future<void> deletePurchase(String id) async {
    await purchaseRepositoryProvider.deletePurchase(id);
    state = state.where((p) => p.id != id).toList();
  }

  Future<void> recordPayment(String purchaseId, double amount) async {
    final purchase = state.firstWhere((p) => p.id == purchaseId);
    final updatedPaid = purchase.paidAmount + amount;
    final updatedRemaining = purchase.netAmount - updatedPaid;
    final newStatus = updatedRemaining <= 0 ? 'full' : 'partial';

    final updated = purchase.copyWith(
      paidAmount: updatedPaid,
      remainingBalance: updatedRemaining > 0 ? updatedRemaining : 0,
      paymentStatus: newStatus,
    );

    await updatePurchase(updated);
  }

  List<Purchase> filterBySupplier(String supplierId) {
    return state.where((p) => p.supplierId == supplierId).toList();
  }

  List<Purchase> filterByPaymentStatus(String status) {
    return state.where((p) => p.paymentStatus == status).toList();
  }

  double getTotalPendingBySupplier(String supplierId) {
    return state
        .where((p) => p.supplierId == supplierId && p.remainingBalance > 0)
        .fold(0.0, (sum, p) => sum + p.remainingBalance);
  }
}

final purchasesProvider =
    StateNotifierProvider<PurchasesNotifier, List<Purchase>>((ref) {
  return PurchasesNotifier(ref.watch(purchaseRepositoryProvider));
});

// Supplier Payment state notifier
class SupplierPaymentsNotifier extends StateNotifier<List<SupplierPayment>> {
  final supplierPaymentRepositoryProvider;

  SupplierPaymentsNotifier(this.supplierPaymentRepositoryProvider) : super([]) {
    _loadPayments();
  }

  Future<void> _loadPayments() async {
    final repo = supplierPaymentRepositoryProvider;
    final payments = await repo.getAllPayments();
    state = payments;
  }

  Future<void> addPayment(SupplierPayment payment) async {
    await supplierPaymentRepositoryProvider.addPayment(payment);
    state = [...state, payment];
  }

  Future<void> updatePayment(SupplierPayment payment) async {
    await supplierPaymentRepositoryProvider.updatePayment(payment);
    state = [
      for (final p in state)
        if (p.id == payment.id) payment else p,
    ];
  }

  Future<void> deletePayment(String id) async {
    await supplierPaymentRepositoryProvider.deletePayment(id);
    state = state.where((p) => p.id != id).toList();
  }

  List<SupplierPayment> getPaymentsBySupplier(String supplierId) {
    return state.where((p) => p.supplierId == supplierId).toList();
  }

  List<SupplierPayment> getPaymentsByPurchase(String purchaseId) {
    return state.where((p) => p.purchaseId == purchaseId).toList();
  }

  double getTotalPaidBySupplier(String supplierId) {
    return state
        .where((p) => p.supplierId == supplierId)
        .fold(0.0, (sum, p) => sum + p.amount);
  }
}

final supplierPaymentsProvider =
    StateNotifierProvider<SupplierPaymentsNotifier, List<SupplierPayment>>(
        (ref) {
  return SupplierPaymentsNotifier(ref.watch(supplierPaymentRepositoryProvider));
});

// UI state providers
final purchaseSearchQueryProvider = StateProvider<String>((ref) => '');

final selectedSupplierFilterProvider = StateProvider<String?>((ref) => null);

final paymentStatusFilterProvider =
    StateProvider<String>((ref) => 'all'); // all, pending, partial, full

// Computed provider for filtered purchases
final filteredPurchasesProvider = Provider<List<Purchase>>((ref) {
  final purchases = ref.watch(purchasesProvider);
  final searchQuery = ref.watch(purchaseSearchQueryProvider);
  final supplierFilter = ref.watch(selectedSupplierFilterProvider);
  final statusFilter = ref.watch(paymentStatusFilterProvider);

  var filtered = purchases;

  // Filter by supplier
  if (supplierFilter != null) {
    filtered = filtered.where((p) => p.supplierId == supplierFilter).toList();
  }

  // Filter by payment status
  if (statusFilter != 'all') {
    filtered = filtered.where((p) => p.paymentStatus == statusFilter).toList();
  }

  // Search by invoice number
  if (searchQuery.isNotEmpty) {
    filtered = filtered
        .where((p) =>
            p.invoiceNumber.toLowerCase().contains(searchQuery.toLowerCase()))
        .toList();
  }

  return filtered;
});

// Provider for total pending amount across all suppliers
final totalPendingProvider = Provider<double>((ref) {
  final purchases = ref.watch(purchasesProvider);
  return purchases.fold(0.0, (sum, p) => sum + p.remainingBalance);
});

// Provider for purchases by payment status
final pendingPurchasesProvider = Provider<List<Purchase>>((ref) {
  final purchases = ref.watch(purchasesProvider);
  return purchases.where((p) => p.paymentStatus == 'pending').toList();
});

final partialPurchasesProvider = Provider<List<Purchase>>((ref) {
  final purchases = ref.watch(purchasesProvider);
  return purchases.where((p) => p.paymentStatus == 'partial').toList();
});

final fullyPaidPurchasesProvider = Provider<List<Purchase>>((ref) {
  final purchases = ref.watch(purchasesProvider);
  return purchases.where((p) => p.paymentStatus == 'full').toList();
});
