import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:uuid/uuid.dart';

import '../../../generated_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/product.dart';
import '../../../domain/entities/stock_adjustment.dart';
import '../../providers/product_providers.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_elevated_button.dart';

class StockAdjustmentScreen extends ConsumerStatefulWidget {
  final String productId;

  const StockAdjustmentScreen({super.key, required this.productId});

  @override
  ConsumerState<StockAdjustmentScreen> createState() =>
      _StockAdjustmentScreenState();
}

class _StockAdjustmentScreenState extends ConsumerState<StockAdjustmentScreen> {
  late TextEditingController actualStockController;
  late TextEditingController notesController;

  String? selectedReason;
  bool isLoading = false;
  Product? product;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    actualStockController = TextEditingController();
    notesController = TextEditingController();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final products = ref.watch(productsProvider);
    product = products.firstWhere(
      (p) => p.id == widget.productId,
      orElse: () => null as dynamic,
    );
    if (product != null && actualStockController.text.isEmpty) {
      actualStockController.text = product!.currentStock.toString();
    }
  }

  @override
  void dispose() {
    actualStockController.dispose();
    notesController.dispose();
    super.dispose();
  }

  List<String> _getReasonOptions() => [
        'Damaged',
        'Theft/Loss',
        'Counting Error',
        'Returned by Customer',
        'Other',
      ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final products = ref.watch(productsProvider);
    final adjustments = ref.watch(stockAdjustmentsProvider);

    product ??= products.firstWhere(
      (p) => p.id == widget.productId,
      orElse: () => null as dynamic,
    );

    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.adjustStock)),
        body: Center(
          child: Text(l10n.noProducts),
        ),
      );
    }

    final productAdjustments = adjustments
        .where((adj) => adj.productId == widget.productId)
        .toList()
      ..sort((a, b) => b.adjustedAt.compareTo(a.adjustedAt));

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.adjustStock),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.1),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.3),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product!.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                    const Gap(8),
                    Row(
                      children: [
                        Expanded(
                          child: _buildInfoRow(
                            l10n.currentStock,
                            product!.currentStock.toString(),
                          ),
                        ),
                        Expanded(
                          child: _buildInfoRow(
                            l10n.minimumStockAlert,
                            product!.minimumStockAlert.toString(),
                          ),
                        ),
                      ],
                    ),
                    if (product!.isLowStock)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.orange.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            l10n.lowStock,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.orange,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const Gap(24),

              // Adjustment Form
              Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Actual Stock
                    Text(
                      l10n.actualStock,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                    const Gap(8),
                    CustomTextField(
                      label: l10n.actualStock,
                      hint: l10n.openingStockHint,
                      controller: actualStockController,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return l10n.validationRequired;
                        }
                        if (int.tryParse(value) == null) {
                          return l10n.validationInvalidNumber;
                        }
                        if (int.parse(value) < 0) {
                          return 'Quantity cannot be negative';
                        }
                        return null;
                      },
                    ),
                    const Gap(16),

                    // Adjustment Difference Display
                    if (actualStockController.text.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.gray100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              l10n.adjustmentReason,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.gray600,
                              ),
                            ),
                            Text(
                              _getAdjustmentText(),
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: _getAdjustmentColor(),
                              ),
                            ),
                          ],
                        ),
                      ),
                    const Gap(16),

                    // Reason Selection
                    Text(
                      l10n.adjustmentReason,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                    const Gap(8),
                    DropdownButtonFormField<String>(
                      value: selectedReason,
                      items: _getReasonOptions()
                          .map(
                            (reason) => DropdownMenuItem(
                              value: reason,
                              child: Text(reason),
                            ),
                          )
                          .toList(),
                      onChanged: (value) {
                        setState(() => selectedReason = value);
                      },
                      decoration: InputDecoration(
                        hintText: l10n.adjustmentReason,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                      validator: (value) {
                        if (value == null) {
                          return l10n.validationRequired;
                        }
                        return null;
                      },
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
                      hint: 'Optional notes...',
                      controller: notesController,
                      maxLines: 3,
                    ),
                    const Gap(24),

                    // Apply Button
                    CustomElevatedButton(
                      label: l10n.adjustStock,
                      isLoading: isLoading,
                      disabled: isLoading,
                      onPressed: _applyAdjustment,
                    ),
                    const Gap(12),

                    // Cancel Button
                    OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(48),
                        side: const BorderSide(color: AppColors.borderLight),
                      ),
                      child: Text(l10n.cancel),
                    ),
                    const Gap(24),
                  ],
                ),
              ),

              // Stock History
              if (productAdjustments.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.stockHistory,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                    const Gap(12),
                    ...productAdjustments
                        .map((adj) => _buildAdjustmentHistoryItem(adj, l10n))
                        .toList(),
                    const Gap(20),
                  ],
                )
              else
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Center(
                    child: Text(
                      l10n.noHistory,
                      style: const TextStyle(
                        color: AppColors.gray500,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _getAdjustmentText() {
    try {
      final actual = int.parse(actualStockController.text);
      final difference = actual - product!.currentStock;
      if (difference > 0) {
        return '+$difference units';
      } else if (difference < 0) {
        return '$difference units';
      } else {
        return 'No change';
      }
    } catch (_) {
      return '';
    }
  }

  Color _getAdjustmentColor() {
    try {
      final actual = int.parse(actualStockController.text);
      final difference = actual - product!.currentStock;
      if (difference > 0) return AppColors.success;
      if (difference < 0) return AppColors.error;
      return AppColors.gray600;
    } catch (_) {
      return AppColors.gray600;
    }
  }

  Widget _buildInfoRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColors.gray600,
          ),
        ),
        const Gap(4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildAdjustmentHistoryItem(
    StockAdjustment adj,
    AppLocalizations l10n,
  ) {
    final isIncrease = adj.isIncrease;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                adj.reason,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color:
                      (isIncrease ? AppColors.success : AppColors.error)
                          .withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  isIncrease
                      ? '+${adj.adjustmentAmount}'
                      : '${adj.adjustmentAmount}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: isIncrease ? AppColors.success : AppColors.error,
                  ),
                ),
              ),
            ],
          ),
          const Gap(8),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${l10n.currentStock}: ${adj.previousStock} → ${adj.newStock}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.gray600,
                  ),
                ),
              ),
            ],
          ),
          if (adj.notes != null && adj.notes!.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                adj.notes!,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.gray500,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              '${adj.adjustedBy} - ${_formatDate(adj.adjustedAt)}',
              style: const TextStyle(
                fontSize: 11,
                color: AppColors.gray500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')} ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }

  Future<void> _applyAdjustment() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      final actualStock = int.parse(actualStockController.text);
      final adjustment = StockAdjustment(
        id: const Uuid().v4(),
        productId: widget.productId,
        previousStock: product!.currentStock,
        newStock: actualStock,
        reason: selectedReason!,
        notes: notesController.text.trim().isEmpty
            ? null
            : notesController.text.trim(),
        adjustedBy: 'Admin', // TODO: Get from user session
        adjustedAt: DateTime.now(),
      );

      ref.read(stockAdjustmentsProvider.notifier).addAdjustment(adjustment);

      // Also update product stock via adjustStock
      ref
          .read(productsProvider.notifier)
          .adjustStock(widget.productId, actualStock, selectedReason!);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context).stockAdjustedSuccess),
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
