import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

import '../../../generated_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/product.dart';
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
    final filteredProducts = ref.watch(filteredProductsProvider);
    final lowStockCount = ref.watch(lowStockCountProvider);
    final outOfStockCount = ref.watch(outOfStockCountProvider);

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

              // Search Bar
              TextField(
                decoration: InputDecoration(
                  hintText: l10n.searchProduct,
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: ref.watch(productSearchQueryProvider).isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            ref.read(productSearchQueryProvider.notifier).state =
                                '';
                          },
                        )
                      : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
                onChanged: (value) {
                  ref.read(productSearchQueryProvider.notifier).state = value;
                },
              ),
              const Gap(16),

              // Filter Chips
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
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
              ),
              const Gap(20),

              // Products List
              if (filteredProducts.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 60),
                    child: Column(
                      children: [
                        Icon(
                          Icons.shopping_bag_outlined,
                          size: 48,
                          color: AppColors.gray300,
                        ),
                        const Gap(16),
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
                  itemCount: filteredProducts.length,
                  separatorBuilder: (_, __) => const Gap(12),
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
                  Navigator.pushNamed(context, '/products/add');
                },
              ),
              const Gap(16),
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
          color: color.withValues(alpha: 0.1),
          border: Border.all(color: color.withValues(alpha: 0.3)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 11,
                color: AppColors.gray600,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
            const Gap(4),
            Text(
              value,
              style: TextStyle(
                fontSize: 20,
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
    Product product,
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
          // Product Image/Icon
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: product.imageUrl != null
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      product.imageUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) {
                        return const Icon(
                          Icons.shopping_bag,
                          color: AppColors.primary,
                        );
                      },
                    ),
                  )
                : const Icon(
                    Icons.shopping_bag,
                    color: AppColors.primary,
                  ),
          ),
          const Gap(12),

          // Product Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    color: AppColors.black,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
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
                        color: statusColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        statusText,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: statusColor,
                        ),
                      ),
                    ),
                    const Gap(8),
                    Text(
                      '${product.currentStock} ${product.currentStock == 1 ? 'pc' : 'pcs'}',
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.gray600,
                      ),
                    ),
                  ],
                ),
                const Gap(4),
                Text(
                  '৳${product.sellingPrice.toStringAsFixed(2)}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),

          // Action Button
          PopupMenuButton(
            itemBuilder: (context) => [
              PopupMenuItem(
                child: Text(l10n.edit),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/products/edit',
                    arguments: product.id,
                  );
                },
              ),
              PopupMenuItem(
                child: Text(l10n.adjustStock),
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    '/products/adjust',
                    arguments: product.id,
                  );
                },
              ),
              PopupMenuItem(
                child: Text(
                  l10n.delete,
                  style: const TextStyle(color: AppColors.error),
                ),
                onTap: () {
                  _showDeleteConfirmation(context, product);
                },
              ),
            ],
            child: const Icon(Icons.more_vert, size: 20),
          ),
        ],
      ),
    );
  }

  void _showDeleteConfirmation(BuildContext context, Product product) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.productSetup),
        content: Text('${l10n.delete} "${product.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              ref.read(productsProvider.notifier).deleteProduct(product.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.productDeletedSuccess),
                  backgroundColor: AppColors.success,
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            child: Text(
              l10n.delete,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
