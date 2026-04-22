class Product {
  final String id;
  final String name;
  final String categoryId; // Reference to Category
  final String unitId; // Reference to Unit
  final String? barcode;
  final double purchasePrice; // Cost price
  final double sellingPrice; // Retail price
  final double minimumSellingPrice; // Floor price
  final int currentStock;
  final int minimumStockAlert;
  final String? supplierId; // Reference to Supplier
  final String? imageUrl; // Path to product image
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Product({
    required this.id,
    required this.name,
    required this.categoryId,
    required this.unitId,
    this.barcode,
    required this.purchasePrice,
    required this.sellingPrice,
    required this.minimumSellingPrice,
    required this.currentStock,
    required this.minimumStockAlert,
    this.supplierId,
    this.imageUrl,
    this.isActive = true,
    required this.createdAt,
    required this.updatedAt,
  });

  // Profit calculation
  double get profitPerUnit => sellingPrice - purchasePrice;
  double get profitMargin => (profitPerUnit / purchasePrice) * 100;
  double get totalValue => currentStock * purchasePrice;

  // Stock status
  bool get isLowStock => currentStock <= minimumStockAlert && currentStock > 0;
  bool get isOutOfStock => currentStock == 0;
  bool get isStockOk => currentStock > minimumStockAlert;

  Product copyWith({
    String? id,
    String? name,
    String? categoryId,
    String? unitId,
    String? barcode,
    double? purchasePrice,
    double? sellingPrice,
    double? minimumSellingPrice,
    int? currentStock,
    int? minimumStockAlert,
    String? supplierId,
    String? imageUrl,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      categoryId: categoryId ?? this.categoryId,
      unitId: unitId ?? this.unitId,
      barcode: barcode ?? this.barcode,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      minimumSellingPrice: minimumSellingPrice ?? this.minimumSellingPrice,
      currentStock: currentStock ?? this.currentStock,
      minimumStockAlert: minimumStockAlert ?? this.minimumStockAlert,
      supplierId: supplierId ?? this.supplierId,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  String toString() =>
      'Product(id: $id, name: $name, currentStock: $currentStock, sellingPrice: $sellingPrice)';
}
