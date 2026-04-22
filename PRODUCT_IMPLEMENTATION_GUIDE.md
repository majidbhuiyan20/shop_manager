# 🚀 PRODUCT MANAGEMENT - IMPLEMENTATION GUIDE

**Complete backend infrastructure ready!** Here's how to build the UI screens.

---

## 📱 Screen Implementation Order

### 1️⃣ ProductSetupScreen (Main List) - Use This Template

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../generated_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../providers/product_providers.dart';
import '../../widgets/custom_elevated_button.dart';

class ProductSetupScreen extends ConsumerStatefulWidget {
  const ProductSetupScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<ProductSetupScreen> createState() => _ProductSetupScreenState();
}

class _ProductSetupScreenState extends ConsumerState<ProductSetupScreen> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final products = ref.watch(productsProvider);
    final searchQuery = ref.watch(productSearchQueryProvider);
    final filteredProducts = ref.watch(filteredProductsProvider);
    final lowStockCount = ref.watch(lowStockCountProvider);
    final outOfStockCount = ref.watch(outOfStockCountProvider);
    final totalValue = ref.watch(totalStockValueProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.productSetup),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Stats Cards
              Row(
                children: [
                  _buildStatCard(
                    title: l10n.totalProducts,
                    value: products.length.toString(),
                    color: AppColors.primary,
                  ),
                  const Gap(12),
                  _buildStatCard(
                    title: l10n.lowStock,
                    value: lowStockCount.toString(),
                    color: Colors.orange,
                  ),
                  const Gap(12),
                  _buildStatCard(
                    title: l10n.outOfStock,
                    value: outOfStockCount.toString(),
                    color: AppColors.error,
                  ),
                ],
              ),
              const Gap(20),

              // Search and Filters
              TextField(
                decoration: InputDecoration(
                  hintText: l10n.searchProduct,
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onChanged: (value) {
                  ref.read(productSearchQueryProvider.notifier).state = value;
                },
              ),
              const Gap(16),

              // Filter buttons
              Row(
                children: [
                  FilterChip(
                    label: Text(l10n.allProducts),
                    selected: ref.watch(stockFilterProvider) == 'all',
                    onSelected: (_) {
                      ref.read(stockFilterProvider.notifier).state = 'all';
                    },
                  ),
                  const Gap(8),
                  FilterChip(
                    label: Text(l10n.lowStock),
                    selected: ref.watch(stockFilterProvider) == 'low',
                    onSelected: (_) {
                      ref.read(stockFilterProvider.notifier).state = 'low';
                    },
                  ),
                  const Gap(8),
                  FilterChip(
                    label: Text(l10n.outOfStock),
                    selected: ref.watch(stockFilterProvider) == 'out',
                    onSelected: (_) {
                      ref.read(stockFilterProvider.notifier).state = 'out';
                    },
                  ),
                ],
              ),
              const Gap(20),

              // Products List
              if (filteredProducts.isEmpty)
                Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.shopping_cart_outlined,
                        size: 48,
                        color: AppColors.gray300,
                      ),
                      const Gap(16),
                      Text(l10n.noProducts),
                    ],
                  ),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredProducts.length,
                  separatorBuilder: (_, __) => const Gap(8),
                  itemBuilder: (context, index) {
                    final product = filteredProducts[index];
                    return _buildProductCard(context, product, l10n);
                  },
                ),
              const Gap(20),

              // Add Product Button
              CustomElevatedButton(
                label: l10n.addProduct,
                onPressed: () {
                  // Navigate to AddProductScreen
                  // Navigator.pushNamed(context, '/products/add');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String title,
    required String value,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          border: Border.all(color: color.withOpacity(0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(fontSize: 12, color: AppColors.gray600),
            ),
            const Gap(4),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(
    BuildContext context,
    product,
    AppLocalizations l10n,
  ) {
    final statusColor = product.isOutOfStock
        ? AppColors.error
        : product.isLowStock
            ? Colors.orange
            : AppColors.success;
    final statusText = product.isOutOfStock
        ? l10n.outOfStock
        : product.isLowStock
            ? l10n.lowStock
            : l10n.stockOk;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: product.imageUrl != null
                ? Image.network(product.imageUrl!, fit: BoxFit.cover)
                : const Icon(Icons.shopping_bag, color: AppColors.primary),
          ),
          const Gap(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const Gap(4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        statusText,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: statusColor,
                        ),
                      ),
                    ),
                    const Gap(8),
                    Text(
                      '${product.currentStock} pcs',
                      style: const TextStyle(fontSize: 12, color: AppColors.gray600),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () {
              // Show edit/delete options
              showModalBottomSheet(
                context: context,
                builder: (context) => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ListTile(
                      title: Text(l10n.edit),
                      onTap: () {
                        // Navigate to edit screen
                      },
                    ),
                    ListTile(
                      title: Text(l10n.adjustStock),
                      onTap: () {
                        // Navigate to adjustment screen
                      },
                    ),
                    ListTile(
                      title: Text(l10n.delete, style: const TextStyle(color: AppColors.error)),
                      onTap: () {
                        // Show delete confirmation
                      },
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
    );
  }
}
```

---

### 2️⃣ AddProductScreen Template

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../domain/entities/product.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_elevated_button.dart';
import '../../providers/product_providers.dart';
import '../../providers/setup_providers.dart';

class AddProductScreen extends ConsumerStatefulWidget {
  const AddProductScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends ConsumerState<AddProductScreen> {
  late TextEditingController _nameController;
  late TextEditingController _barcodeController;
  late TextEditingController _purchasePriceController;
  late TextEditingController _sellingPriceController;
  late TextEditingController _minimumPriceController;
  late TextEditingController _openingStockController;
  late TextEditingController _minAlertController;

  String? _selectedCategory;
  String? _selectedUnit;
  String? _selectedSupplier;
  bool _isLoading = false;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    _barcodeController = TextEditingController();
    _purchasePriceController = TextEditingController();
    _sellingPriceController = TextEditingController();
    _minimumPriceController = TextEditingController();
    _openingStockController = TextEditingController();
    _minAlertController = TextEditingController();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _barcodeController.dispose();
    _purchasePriceController.dispose();
    _sellingPriceController.dispose();
    _minimumPriceController.dispose();
    _openingStockController.dispose();
    _minAlertController.dispose();
    super.dispose();
  }

  Future<void> _addProduct() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedCategory == null || _selectedUnit == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select category and unit')),
      );
      return;
    }

    setState(() => _isLoading = true);

    try {
      final product = Product(
        id: const Uuid().v4(),
        name: _nameController.text.trim(),
        categoryId: _selectedCategory!,
        unitId: _selectedUnit!,
        barcode: _barcodeController.text.trim().isEmpty
            ? null
            : _barcodeController.text.trim(),
        purchasePrice: double.parse(_purchasePriceController.text),
        sellingPrice: double.parse(_sellingPriceController.text),
        minimumSellingPrice: double.parse(_minimumPriceController.text),
        currentStock: int.parse(_openingStockController.text),
        minimumStockAlert: int.parse(_minAlertController.text),
        supplierId: _selectedSupplier,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await ref.read(productsProvider.notifier).addProduct(product);

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.productCreatedSuccess),
            backgroundColor: AppColors.success,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final categories = ref.watch(categoriesProvider);
    final units = ref.watch(unitsProvider);
    final suppliers = ref.watch(suppliersProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.addProduct)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              children: [
                // Basic Info
                CustomTextField(
                  label: l10n.productName,
                  hint: l10n.productNameHint,
                  controller: _nameController,
                  validator: (v) => v?.isEmpty ?? true ? l10n.validationRequired : null,
                ),
                const Gap(16),

                // Category
                DropdownButtonFormField<String>(
                  value: _selectedCategory,
                  hint: Text(l10n.selectCategory),
                  items: categories
                      .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedCategory = v),
                  validator: (v) => v == null ? l10n.validationRequired : null,
                ),
                const Gap(16),

                // Unit
                DropdownButtonFormField<String>(
                  value: _selectedUnit,
                  hint: Text(l10n.selectUnit),
                  items: units
                      .map((u) => DropdownMenuItem(value: u.id, child: Text(u.name)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedUnit = v),
                  validator: (v) => v == null ? l10n.validationRequired : null,
                ),
                const Gap(16),

                // Barcode
                CustomTextField(
                  label: l10n.barcode,
                  hint: l10n.barcodeHint,
                  controller: _barcodeController,
                ),
                const Gap(16),

                // Pricing
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: l10n.purchasePrice,
                        hint: '0.00',
                        controller: _purchasePriceController,
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v?.isEmpty ?? true) return l10n.validationRequired;
                          if (double.tryParse(v!) == null)
                            return l10n.validationInvalidNumber;
                          return null;
                        },
                      ),
                    ),
                    const Gap(12),
                    Expanded(
                      child: CustomTextField(
                        label: l10n.sellingPrice,
                        hint: '0.00',
                        controller: _sellingPriceController,
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v?.isEmpty ?? true) return l10n.validationRequired;
                          if (double.tryParse(v!) == null)
                            return l10n.validationInvalidNumber;
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const Gap(16),

                CustomTextField(
                  label: l10n.minimumSellingPrice,
                  hint: '0.00',
                  controller: _minimumPriceController,
                  keyboardType: TextInputType.number,
                  validator: (v) {
                    if (v?.isEmpty ?? true) return l10n.validationRequired;
                    if (double.tryParse(v!) == null)
                      return l10n.validationInvalidNumber;
                    return null;
                  },
                ),
                const Gap(16),

                // Stock
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        label: l10n.openingStock,
                        hint: '0',
                        controller: _openingStockController,
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v?.isEmpty ?? true) return l10n.validationRequired;
                          if (int.tryParse(v!) == null)
                            return l10n.validationInvalidNumber;
                          return null;
                        },
                      ),
                    ),
                    const Gap(12),
                    Expanded(
                      child: CustomTextField(
                        label: l10n.minimumStockAlert,
                        hint: '5',
                        controller: _minAlertController,
                        keyboardType: TextInputType.number,
                        validator: (v) {
                          if (v?.isEmpty ?? true) return l10n.validationRequired;
                          if (int.tryParse(v!) == null)
                            return l10n.validationInvalidNumber;
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const Gap(16),

                // Supplier
                DropdownButtonFormField<String>(
                  value: _selectedSupplier,
                  hint: Text(l10n.selectSupplier),
                  items: suppliers
                      .map((s) => DropdownMenuItem(value: s.id, child: Text(s.name)))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedSupplier = v),
                ),
                const Gap(32),

                CustomElevatedButton(
                  label: l10n.addProduct,
                  onPressed: _addProduct,
                  isLoading: _isLoading,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
```

---

### 3️⃣ StockAdjustmentScreen Template

```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:uuid/uuid.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../domain/entities/stock_adjustment.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_elevated_button.dart';
import '../../providers/product_providers.dart';

class StockAdjustmentScreen extends ConsumerStatefulWidget {
  final String productId;

  const StockAdjustmentScreen({
    Key? key,
    required this.productId,
  }) : super(key: key);

  @override
  ConsumerState<StockAdjustmentScreen> createState() =>
      _StockAdjustmentScreenState();
}

class _StockAdjustmentScreenState extends ConsumerState<StockAdjustmentScreen> {
  late TextEditingController _actualStockController;
  late TextEditingController _notesController;
  String _selectedReason = 'counting_error';
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _actualStockController = TextEditingController();
    _notesController = TextEditingController();
  }

  @override
  void dispose() {
    _actualStockController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _adjustStock() async {
    if (_actualStockController.text.isEmpty) return;

    setState(() => _isLoading = true);

    try {
      final actualStock = int.parse(_actualStockController.text);
      await ref
          .read(productsProvider.notifier)
          .adjustStock(
            widget.productId,
            actualStock,
            _selectedReason,
            notes: _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
          );

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.stockAdjustedSuccess),
            backgroundColor: AppColors.success,
          ),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final products = ref.watch(productsProvider);
    final product =
        products.firstWhere((p) => p.id == widget.productId, orElse: () => null);
    final adjustments =
        ref.watch(stockAdjustmentsProvider);
    final history = adjustments
        .where((a) => a.productId == widget.productId)
        .toList();

    if (product == null) {
      return Scaffold(
        appBar: AppBar(title: Text(l10n.stockAdjustment)),
        body: const Center(child: Text('Product not found')),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.stockAdjustment)),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Info
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.05),
                  border: Border.all(color: AppColors.primary.withOpacity(0.2)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      product.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Gap(8),
                    Text(
                      '${l10n.currentStock}: ${product.currentStock}',
                      style: const TextStyle(fontSize: 14),
                    ),
                  ],
                ),
              ),
              const Gap(24),

              // Actual Stock
              CustomTextField(
                label: l10n.actualStock,
                hint: product.currentStock.toString(),
                controller: _actualStockController,
                keyboardType: TextInputType.number,
              ),
              const Gap(16),

              // Reason
              DropdownButtonFormField<String>(
                value: _selectedReason,
                hint: Text(l10n.adjustmentReason),
                items: [
                  DropdownMenuItem(
                    value: 'damage',
                    child: Text(l10n.reasonDamage),
                  ),
                  DropdownMenuItem(
                    value: 'theft',
                    child: Text(l10n.reasonTheft),
                  ),
                  DropdownMenuItem(
                    value: 'counting_error',
                    child: Text(l10n.reasonCountingError),
                  ),
                  DropdownMenuItem(
                    value: 'returned',
                    child: Text(l10n.reasonReturned),
                  ),
                  DropdownMenuItem(
                    value: 'other',
                    child: Text(l10n.reasonOther),
                  ),
                ],
                onChanged: (v) => setState(() => _selectedReason = v!),
              ),
              const Gap(16),

              // Notes
              CustomTextField(
                label: l10n.adjustmentNotes,
                hint: 'Optional notes...',
                controller: _notesController,
                maxLines: 3,
              ),
              const Gap(24),

              CustomElevatedButton(
                label: l10n.adjustStock,
                onPressed: _adjustStock,
                isLoading: _isLoading,
              ),
              const Gap(32),

              // History
              Text(
                l10n.stockHistory,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Gap(12),

              if (history.isEmpty)
                Center(
                  child: Text(l10n.noHistory),
                )
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: history.length,
                  separatorBuilder: (_, __) => const Gap(8),
                  itemBuilder: (context, index) {
                    final adj = history[index];
                    return _buildHistoryItem(adj, l10n);
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHistoryItem(StockAdjustment adj, AppLocalizations l10n) {
    final isIncrease = adj.isIncrease;
    final color = isIncrease ? AppColors.success : AppColors.error;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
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
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              Text(
                '${isIncrease ? '+' : ''}${adj.adjustmentAmount}',
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Gap(4),
          Text(
            '${adj.previousStock} → ${adj.newStock}',
            style: const TextStyle(fontSize: 12, color: AppColors.gray600),
          ),
          if (adj.notes != null) ...[
            const Gap(4),
            Text(
              adj.notes!,
              style: const TextStyle(fontSize: 11, color: AppColors.gray500),
            ),
          ],
        ],
      ),
    );
  }
}
```

---

## ✨ Key Implementation Tips

### 1. Navigation Setup
Add to main routes:
```dart
'/products/setup': (context) => const ProductSetupScreen(),
'/products/add': (context) => const AddProductScreen(),
'/products/adjust/:productId': (context) => StockAdjustmentScreen(
  productId: context.settings.arguments as String,
),
```

### 2. Barcode Scanning Integration
```dart
// Add mobile_scanner or qr_flutter packages
Future<void> _scanBarcode() async {
  // Implement barcode scanning
  // Set _barcodeController.text = scannedValue
}
```

### 3. Image Upload Integration
```dart
// Add image_picker package
Future<void> _uploadImage() async {
  final picker = ImagePicker();
  final image = await picker.pickImage(source: ImageSource.gallery);
  // Save image path to product
}
```

### 4. Category Filter Dropdown
```dart
// Add to ProductSetupScreen
DropdownButton<String?>(
  value: ref.watch(selectedCategoryFilterProvider),
  items: [
    DropdownMenuItem(
      value: null,
      child: Text(l10n.allCategories),
    ),
    ...categories.map((c) => DropdownMenuItem(
      value: c.id,
      child: Text(c.name),
    )),
  ],
  onChanged: (v) {
    ref.read(selectedCategoryFilterProvider.notifier).state = v;
  },
)
```

---

## 🎯 Testing Checklist

- [ ] Add 5+ products with different stock levels
- [ ] Search products by name
- [ ] Search products by barcode
- [ ] Filter by category
- [ ] Filter by low stock
- [ ] Filter by out of stock
- [ ] Adjust stock for a product
- [ ] Check adjustment history
- [ ] Verify profit calculations
- [ ] Test in all 4 languages (en, bn, ar, ur)

---

All the heavy lifting is done! You now have a fully functional backend ready for UI implementation. 🚀
