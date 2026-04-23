import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:uuid/uuid.dart';

import '../../../generated_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/purchase.dart';
import '../../../domain/entities/supplier_payment.dart';
import '../../providers/purchase_providers.dart';
import '../../providers/setup_providers.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_elevated_button.dart';

class SupplierPaymentScreen extends ConsumerStatefulWidget {
  final String? supplierId;

  const SupplierPaymentScreen({super.key, this.supplierId});

  @override
  ConsumerState<SupplierPaymentScreen> createState() =>
      _SupplierPaymentScreenState();
}

class _SupplierPaymentScreenState extends ConsumerState<SupplierPaymentScreen> {
  late TextEditingController amountController;
  late TextEditingController referenceController;
  late TextEditingController notesController;

  String? selectedSupplierId;
  String paymentMethod = 'cash';
  DateTime paymentDate = DateTime.now();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    selectedSupplierId = widget.supplierId;
    amountController = TextEditingController();
    referenceController = TextEditingController();
    notesController = TextEditingController();
  }

  @override
  void dispose() {
    amountController.dispose();
    referenceController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final suppliers = ref.watch(suppliersProvider);
    final purchases = ref.watch(purchasesProvider);
    final payments = ref.watch(supplierPaymentsProvider);

    // Get purchases for selected supplier
    final supplierPurchases = selectedSupplierId != null
        ? purchases
            .where((p) => p.supplierId == selectedSupplierId)
            .toList()
        : <Purchase>[];

    // Calculate total pending for supplier
    final totalPending = supplierPurchases.fold<double>(
      0,
      (sum, p) => sum + p.remainingBalance,
    );

    // Get payments for supplier
    final supplierPayments = selectedSupplierId != null
        ? payments.where((p) => p.supplierId == selectedSupplierId).toList()
        : <SupplierPayment>[];

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.supplierPayment),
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
                  setState(() {
                    selectedSupplierId = value;
                    amountController.clear();
                  });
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
              const Gap(24),

              // Outstanding Balance Display
              if (selectedSupplierId != null && totalPending > 0)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Colors.red.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.remainingBalance,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.gray600,
                        ),
                      ),
                      const Gap(8),
                      Text(
                        '৳${totalPending.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.red,
                        ),
                      ),
                      const Gap(8),
                      Text(
                        '${supplierPurchases.length} pending invoice(s)',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.gray600,
                        ),
                      ),
                    ],
                  ),
                )
              else if (selectedSupplierId != null)
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: AppColors.success.withValues(alpha: 0.3),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.check_circle, color: AppColors.success),
                      const Gap(12),
                      Text(
                        'No outstanding balance',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.success,
                        ),
                      ),
                    ],
                  ),
                ),
              const Gap(24),

              // Payment Date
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
                    initialDate: paymentDate,
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (date != null) {
                    setState(() => paymentDate = date);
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
                        '${paymentDate.day}/${paymentDate.month}/${paymentDate.year}',
                      ),
                      const Icon(Icons.calendar_today, size: 20),
                    ],
                  ),
                ),
              ),
              const Gap(16),

              // Payment Amount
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
                controller: amountController,
                keyboardType: TextInputType.number,
              ),
              const Gap(16),

              // Payment Method
              Text(
                l10n.paymentMethod,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const Gap(8),
              DropdownButtonFormField<String>(
                value: paymentMethod,
                items: [
                  DropdownMenuItem(
                    value: 'cash',
                    child: Text(l10n.paymentMethodCash),
                  ),
                  DropdownMenuItem(
                    value: 'bank',
                    child: Text(l10n.paymentMethodBank),
                  ),
                  DropdownMenuItem(
                    value: 'mobile',
                    child: Text(l10n.paymentMethodMobile),
                  ),
                  DropdownMenuItem(
                    value: 'check',
                    child: Text(l10n.paymentMethodCheck),
                  ),
                ],
                onChanged: (value) {
                  setState(() => paymentMethod = value ?? 'cash');
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                ),
              ),
              const Gap(16),

              // Reference Number
              Text(
                l10n.referenceNumber,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const Gap(8),
              CustomTextField(
                label: l10n.referenceNumber,
                hint: 'Transaction ID (Optional)',
                controller: referenceController,
              ),
              const Gap(16),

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

              // Payment History for Selected Supplier
              if (selectedSupplierId != null && supplierPayments.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.purchaseHistory,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.black,
                      ),
                    ),
                    const Gap(12),
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: supplierPayments.length,
                      separatorBuilder: (_, __) => const Gap(8),
                      itemBuilder: (context, index) {
                        final payment = supplierPayments[index];
                        return Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.borderLight),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${payment.paymentDate.day}/${payment.paymentDate.month}/${payment.paymentDate.year}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 13,
                                    ),
                                  ),
                                  const Gap(4),
                                  Text(
                                    _getPaymentMethodLabel(
                                      payment.paymentMethod,
                                      l10n,
                                    ),
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.gray600,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                '৳${payment.amount.toStringAsFixed(2)}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                  color: AppColors.success,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                    const Gap(24),
                  ],
                ),

              // Save Button
              CustomElevatedButton(
                label: l10n.recordPayment,
                isLoading: isLoading,
                onPressed: (selectedSupplierId == null ||
                        (double.tryParse(amountController.text) ?? 0) <= 0)
                    ? () {}
                    : _recordPayment,
                disabled: selectedSupplierId == null ||
                    (double.tryParse(amountController.text) ?? 0) <= 0,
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

  String _getPaymentMethodLabel(String method, AppLocalizations l10n) {
    switch (method) {
      case 'cash':
        return l10n.paymentMethodCash;
      case 'bank':
        return l10n.paymentMethodBank;
      case 'mobile':
        return l10n.paymentMethodMobile;
      case 'check':
        return l10n.paymentMethodCheck;
      default:
        return method;
    }
  }

  Future<void> _recordPayment() async {
    setState(() => isLoading = true);

    try {
      final payment = SupplierPayment(
        id: const Uuid().v4(),
        supplierId: selectedSupplierId!,
        purchaseId: null,
        amount: double.tryParse(amountController.text) ?? 0,
        paymentMethod: paymentMethod,
        paymentDate: paymentDate,
        referenceNumber:
            referenceController.text.isEmpty ? null : referenceController.text,
        notes: notesController.text.isEmpty ? null : notesController.text,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await ref
          .read(supplierPaymentsProvider.notifier)
          .addPayment(payment);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).paymentRecorded),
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
