import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:uuid/uuid.dart';

import '../../../generated_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/purchase.dart';
import '../../../domain/entities/product.dart';
import '../../providers/purchase_providers.dart';
import '../../providers/setup_providers.dart';
import '../../providers/product_providers.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_elevated_button.dart';

class PurchaseEntryScreen extends ConsumerStatefulWidget {
  const PurchaseEntryScreen({super.key});

  @override
  ConsumerState<PurchaseEntryScreen> createState() => _PurchaseEntryScreenState();
}

class _PurchaseEntryScreenState extends ConsumerState<PurchaseEntryScreen> {
  late TextEditingController invoiceController;
  late TextEditingController discountController;
  late TextEditingController taxController;
  late TextEditingController transportController;
  late TextEditingController paidAmountController;
  late TextEditingController notesController;

  String? selectedSupplierId;
  DateTime purchaseDate = DateTime.now();
  List<PurchaseItem> items = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    invoiceController = TextEditingController();
    discountController = TextEditingController(text: '0');
    taxController = TextEditingController(text: '0');
    transportController = TextEditingController(text: '0');
    paidAmountController = TextEditingController(text: '0');
    notesController = TextEditingController();
  }

  @override
  void dispose() {
    invoiceController.dispose();
    discountController.dispose();
    taxController.dispose();
    transportController.dispose();
    paidAmountController.dispose();
    notesController.dispose();
    super.dispose();
  }

  double get subtotal =>
      items.fold(0.0, (sum, item) => sum + item.totalPrice);

  double get netAmount =>
      subtotal -
      (double.tryParse(discountController.text) ?? 0) +
      (double.tryParse(taxController.text) ?? 0) +
      (double.tryParse(transportController.text) ?? 0);

  double get remainingBalance =>
      netAmount - (double.tryParse(paidAmountController.text) ?? 0);

  String get paymentStatus {
    final paid = double.tryParse(paidAmountController.text) ?? 0;
    if (paid >= netAmount) return 'full';
    if (paid > 0) return 'partial';
    return 'pending';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final suppliers = ref.watch(suppliersProvider);
    final products = ref.watch(productsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.purchaseEntry),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Supplier Selection
              Text(
                l10n.selectSupplier,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const Gap(8),
              DropdownButtonFormField<String>(
                value: selectedSupplierId,
                items: suppliers
                    .map(
                      (s) => DropdownMenuItem(
                        value: s.id,
                        child: Text(s.name),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() => selectedSupplierId = value);
                },
                decoration: InputDecoration(
                  hintText: l10n.selectSupplier,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
                validator: (value) {
                  if (value == null) return l10n.validationRequired;
                  return null;
                },
              ),
              const Gap(16),

              // Purchase Date
              Text(
                l10n.purchaseDate,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const Gap(8),
              GestureDetector(
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: purchaseDate,
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) {
                    setState(() => purchaseDate = date);
                  }
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.borderLight),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${purchaseDate.day}/${purchaseDate.month}/${purchaseDate.year}',
                      ),
                      const Icon(Icons.calendar_today, size: 20),
                    ],
                  ),
                ),
              ),
              const Gap(16),

              // Invoice Number
              Text(
                l10n.invoiceNumber,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const Gap(8),
              CustomTextField(
                label: l10n.invoiceNumber,
                hint: 'INV-001',
                controller: invoiceController,
              ),
              const Gap(24),

              // Purchase Items Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    l10n.purchaseItems,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.black,
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: () => _showAddItemDialog(context, products),
                    icon: const Icon(Icons.add, size: 18),
                    label: Text(l10n.addPurchaseItem),
                  ),
                ],
              ),
              const Gap(12),

              if (items.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 40),
                    child: Column(
                      children: [
                        Icon(
                          Icons.shopping_cart_outlined,
                          size: 48,
                          color: AppColors.gray300,
                        ),
                        const Gap(12),
                        Text(
                          l10n.noProducts,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.gray500,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  separatorBuilder: (_, __) => const Gap(8),
                  itemBuilder: (context, index) {
                    final item = items[index];
                    final product = products.firstWhere(
                      (p) => p.id == item.productId,
                      orElse: () => products.first,
                    );

                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.borderLight),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  product.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                                const Gap(4),
                                Text(
                                  '${item.quantity} x ৳${item.unitPrice.toStringAsFixed(2)} = ৳${item.totalPrice.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.gray600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline,
                                size: 20, color: AppColors.error),
                            onPressed: () {
                              setState(() => items.removeAt(index));
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              const Gap(24),

              // Costs Section
              _buildCostField(l10n.discountAmount, discountController),
              const Gap(12),
              _buildCostField(l10n.taxAmount, taxController),
              const Gap(12),
              _buildCostField(l10n.transportCost, transportController),
              const Gap(20),

              // Summary Cards
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: AppColors.primary.withValues(alpha: 0.3)),
                ),
                child: Column(
                  children: [
                    _buildSummaryRow(l10n.subtotal,
                        '৳${subtotal.toStringAsFixed(2)}'),
                    _buildSummaryRow(l10n.discountAmount,
                        '-৳${(double.tryParse(discountController.text) ?? 0).toStringAsFixed(2)}'),
                    _buildSummaryRow(l10n.taxAmount,
                        '+৳${(double.tryParse(taxController.text) ?? 0).toStringAsFixed(2)}'),
                    _buildSummaryRow(l10n.transportCost,
                        '+৳${(double.tryParse(transportController.text) ?? 0).toStringAsFixed(2)}'),
                    const Divider(height: 20),
                    _buildSummaryRow(
                      l10n.netAmount,
                      '৳${netAmount.toStringAsFixed(2)}',
                      bold: true,
                    ),
                  ],
                ),
              ),
              const Gap(20),

              // Payment Section
              Text(
                l10n.amountPaid,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const Gap(8),
              CustomTextField(
                label: l10n.amountPaid,
                hint: '0',
                controller: paidAmountController,
                keyboardType: TextInputType.number,
                onChanged: (_) => setState(() {}),
              ),
              const Gap(16),

              // Remaining Balance Display
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: remainingBalance > 0
                      ? Colors.orange.withValues(alpha: 0.1)
                      : AppColors.success.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: remainingBalance > 0
                        ? Colors.orange.withValues(alpha: 0.3)
                        : AppColors.success.withValues(alpha: 0.3),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.pendingAmount,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                    Text(
                      '৳${remainingBalance.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: remainingBalance > 0
                            ? Colors.orange
                            : AppColors.success,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(24),

              // Notes
              Text(
                l10n.adjustmentNotes,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const Gap(8),
              CustomTextField(
                label: l10n.adjustmentNotes,
                hint: l10n.adjustmentNotes,
                controller: notesController,
                maxLines: 3,
              ),
              const Gap(24),

              // Save Button
              CustomElevatedButton(
                label: l10n.save,
                isLoading: isLoading,
                onPressed: (selectedSupplierId == null || items.isEmpty)
                    ? () {}
                    : _savePurchase,
                disabled: selectedSupplierId == null || items.isEmpty,
              ),
              const Gap(12),

              // Cancel Button
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  side: const BorderSide(color: AppColors.borderLight),
                ),
                child: Text(AppLocalizations.of(context).cancel),
              ),
              const Gap(20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCostField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.black,
          ),
        ),
        const Gap(8),
        CustomTextField(
          label: label,
          hint: '0',
          controller: controller,
          keyboardType: TextInputType.number,
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
              color: AppColors.black,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w600,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  void _showAddItemDialog(
      BuildContext context, List<Product> products) {
    final l10n = AppLocalizations.of(context);
    String? selectedProductId;
    final qtyController = TextEditingController();
    final priceController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.addPurchaseItem),
        content: StatefulBuilder(
          builder: (context, setState) => Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: selectedProductId,
                items: products
                    .map((p) => DropdownMenuItem<String>(
                          value: p.id,
                          child: Text(p.name),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => selectedProductId = value),
                decoration: InputDecoration(
                  hintText: l10n.selectProduct,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
              const Gap(12),
              CustomTextField(
                label: l10n.quantity,
                hint: '1',
                controller: qtyController,
                keyboardType: TextInputType.number,
              ),
              const Gap(12),
              CustomTextField(
                label: l10n.unitPrice,
                hint: '0',
                controller: priceController,
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: selectedProductId == null
                ? null
                : () {
                    final qty = int.tryParse(qtyController.text) ?? 1;
                    final price = double.tryParse(priceController.text) ?? 0;
                    final totalPrice = qty * price;

                    setState(() {
                      items.add(
                        PurchaseItem(
                          id: const Uuid().v4(),
                          purchaseId: '',
                          productId: selectedProductId!,
                          quantity: qty,
                          unitPrice: price,
                          totalPrice: totalPrice,
                        ),
                      );
                    });

                    Navigator.pop(context);
                  },
            child: Text(l10n.add),
          ),
        ],
      ),
    );
  }

  Future<void> _savePurchase() async {
    if (selectedSupplierId == null) return;

    setState(() => isLoading = true);

    try {
      final purchase = Purchase(
        id: const Uuid().v4(),
        supplierId: selectedSupplierId!,
        invoiceNumber: invoiceController.text.trim(),
        purchaseDate: purchaseDate,
        items: items,
        subtotal: subtotal,
        discountAmount: double.tryParse(discountController.text) ?? 0,
        taxAmount: double.tryParse(taxController.text) ?? 0,
        transportCost: double.tryParse(transportController.text) ?? 0,
        netAmount: netAmount,
        paidAmount: double.tryParse(paidAmountController.text) ?? 0,
        remainingBalance: remainingBalance,
        paymentStatus: paymentStatus,
        notes: notesController.text.isEmpty ? null : notesController.text,
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await ref.read(purchasesProvider.notifier).addPurchase(purchase);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).purchaseCreatedSuccess),
            backgroundColor: AppColors.success,
            duration: const Duration(seconds: 2),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).error),
            backgroundColor: AppColors.error,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }
}
