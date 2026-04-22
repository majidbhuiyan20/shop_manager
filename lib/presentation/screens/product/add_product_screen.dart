import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:uuid/uuid.dart';

import '../../../generated_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/product.dart';
import '../../providers/product_providers.dart';
import '../../providers/setup_providers.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_elevated_button.dart';

class AddProductScreen extends ConsumerStatefulWidget {
  final String? productId;

  const AddProductScreen({super.key, this.productId});

  @override
  ConsumerState<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends ConsumerState<AddProductScreen> {
  late TextEditingController nameController;
  late TextEditingController barcodeController;
  late TextEditingController purchasePriceController;
  late TextEditingController sellingPriceController;
  late TextEditingController minimumSellingPriceController;
  late TextEditingController openingStockController;
  late TextEditingController minimumStockAlertController;

  String? selectedCategoryId;
  String? selectedUnitId;
  String? selectedSupplierId;
  String? imageUrl;

  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    barcodeController = TextEditingController();
    purchasePriceController = TextEditingController();
    sellingPriceController = TextEditingController();
    minimumSellingPriceController = TextEditingController();
    openingStockController = TextEditingController();
    minimumStockAlertController = TextEditingController();

    // If editing an existing product, load its data
    if (widget.productId != null) {
      _loadProductData();
    }
  }

  void _loadProductData() {
    // This would typically fetch the product from Riverpod state
    // For now, we'll leave it for the edit feature
  }

  @override
  void dispose() {
    nameController.dispose();
    barcodeController.dispose();
    purchasePriceController.dispose();
    sellingPriceController.dispose();
    minimumSellingPriceController.dispose();
    openingStockController.dispose();
    minimumStockAlertController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final categories = ref.watch(categoriesProvider);
    final units = ref.watch(unitsProvider);
    final suppliers = ref.watch(suppliersProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.productId == null ? l10n.addProduct : l10n.edit),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name
                Text(
                  l10n.productName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const Gap(8),
                CustomTextField(
                  label: l10n.productName,
                  hint: l10n.productNameHint,
                  controller: nameController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.validationRequired;
                    }
                    return null;
                  },
                ),
                const Gap(16),

                // Barcode
                Text(
                  l10n.barcode,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const Gap(8),
                CustomTextField(
                  label: l10n.barcode,
                  hint: l10n.barcodeHint,
                  controller: barcodeController,
                  validator: (value) {
                    // Barcode is optional but if provided should be unique
                    return null;
                  },
                ),
                const Gap(16),

                // Category
                Text(
                  l10n.selectCategory,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const Gap(8),
                DropdownButtonFormField<String>(
                  value: selectedCategoryId,
                  items: categories
                      .map(
                        (cat) => DropdownMenuItem(
                          value: cat.id,
                          child: Text(cat.name),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() => selectedCategoryId = value);
                  },
                  decoration: InputDecoration(
                    hintText: l10n.selectCategory,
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

                // Unit
                Text(
                  l10n.selectUnit,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const Gap(8),
                DropdownButtonFormField<String>(
                  value: selectedUnitId,
                  items: units
                      .map(
                        (unit) => DropdownMenuItem(
                          value: unit.id,
                          child: Text(unit.name),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() => selectedUnitId = value);
                  },
                  decoration: InputDecoration(
                    hintText: l10n.selectUnit,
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

                // Supplier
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
                        (supplier) => DropdownMenuItem(
                          value: supplier.id,
                          child: Text(supplier.name),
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

                // Purchase Price
                Text(
                  l10n.purchasePrice,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const Gap(8),
                CustomTextField(
                  label: l10n.purchasePrice,
                  hint: l10n.purchasePriceHint,
                  controller: purchasePriceController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.validationRequired;
                    }
                    if (double.tryParse(value) == null) {
                      return l10n.validationInvalidNumber;
                    }
                    return null;
                  },
                ),
                const Gap(16),

                // Selling Price
                Text(
                  l10n.sellingPrice,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const Gap(8),
                CustomTextField(
                  label: l10n.sellingPrice,
                  hint: l10n.sellingPriceHint,
                  controller: sellingPriceController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.validationRequired;
                    }
                    if (double.tryParse(value) == null) {
                      return l10n.validationInvalidNumber;
                    }
                    final sellingPrice = double.parse(value);
                    final purchasePrice =
                        double.tryParse(purchasePriceController.text) ?? 0;
                    if (sellingPrice < purchasePrice) {
                      return 'Selling price must be >= purchase price';
                    }
                    return null;
                  },
                ),
                const Gap(16),

                // Minimum Selling Price
                Text(
                  l10n.minimumSellingPrice,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const Gap(8),
                CustomTextField(
                  label: l10n.minimumSellingPrice,
                  hint: l10n.minimumSellingPriceHint,
                  controller: minimumSellingPriceController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.validationRequired;
                    }
                    if (double.tryParse(value) == null) {
                      return l10n.validationInvalidNumber;
                    }
                    final minPrice = double.parse(value);
                    final sellingPrice =
                        double.tryParse(sellingPriceController.text) ?? 0;
                    if (minPrice > sellingPrice) {
                      return 'Minimum price must be <= selling price';
                    }
                    return null;
                  },
                ),
                const Gap(16),

                // Opening Stock
                Text(
                  l10n.openingStock,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const Gap(8),
                CustomTextField(
                  label: l10n.openingStock,
                  hint: l10n.openingStockHint,
                  controller: openingStockController,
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

                // Minimum Stock Alert
                Text(
                  l10n.minimumStockAlert,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const Gap(8),
                CustomTextField(
                  label: l10n.minimumStockAlert,
                  hint: l10n.minimumStockAlertHint,
                  controller: minimumStockAlertController,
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
                const Gap(24),

                // Save Button
                CustomElevatedButton(
                  label: l10n.save,
                  isLoading: isLoading,
                  onPressed: _saveProduct,
                  disabled: isLoading,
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
                const Gap(20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _saveProduct() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      final product = Product(
        id: widget.productId ?? const Uuid().v4(),
        name: nameController.text.trim(),
        categoryId: selectedCategoryId!,
        unitId: selectedUnitId!,
        barcode: barcodeController.text.trim().isEmpty
            ? null
            : barcodeController.text.trim(),
        purchasePrice: double.parse(purchasePriceController.text),
        sellingPrice: double.parse(sellingPriceController.text),
        minimumSellingPrice:
            double.parse(minimumSellingPriceController.text),
        currentStock: int.parse(openingStockController.text),
        minimumStockAlert: int.parse(minimumStockAlertController.text),
        supplierId: selectedSupplierId,
        imageUrl: imageUrl,
        isActive: true,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      if (widget.productId == null) {
        // Add new product
        ref.read(productsProvider.notifier).addProduct(product);
      } else {
        // Update existing product
        ref.read(productsProvider.notifier).updateProduct(product);
      }

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              widget.productId == null
                  ? l10n.productCreatedSuccess
                  : l10n.productUpdatedSuccess,
            ),
            backgroundColor: AppColors.success,
            duration: const Duration(seconds: 2),
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.error),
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
