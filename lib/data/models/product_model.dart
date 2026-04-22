import '../../domain/entities/product.dart';

class ProductModel {
  final String id;
  final String name;
  final String categoryId;
  final String unitId;
  final String? barcode;
  final double purchasePrice;
  final double sellingPrice;
  final double minimumSellingPrice;
  final int currentStock;
  final int minimumStockAlert;
  final String? supplierId;
  final String? imageUrl;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  ProductModel({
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

  Product toEntity() {
    return Product(
      id: id,
      name: name,
      categoryId: categoryId,
      unitId: unitId,
      barcode: barcode,
      purchasePrice: purchasePrice,
      sellingPrice: sellingPrice,
      minimumSellingPrice: minimumSellingPrice,
      currentStock: currentStock,
      minimumStockAlert: minimumStockAlert,
      supplierId: supplierId,
      imageUrl: imageUrl,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }

  factory ProductModel.fromEntity(Product product) {
    return ProductModel(
      id: product.id,
      name: product.name,
      categoryId: product.categoryId,
      unitId: product.unitId,
      barcode: product.barcode,
      purchasePrice: product.purchasePrice,
      sellingPrice: product.sellingPrice,
      minimumSellingPrice: product.minimumSellingPrice,
      currentStock: product.currentStock,
      minimumStockAlert: product.minimumStockAlert,
      supplierId: product.supplierId,
      imageUrl: product.imageUrl,
      isActive: product.isActive,
      createdAt: product.createdAt,
      updatedAt: product.updatedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'categoryId': categoryId,
      'unitId': unitId,
      'barcode': barcode,
      'purchasePrice': purchasePrice,
      'sellingPrice': sellingPrice,
      'minimumSellingPrice': minimumSellingPrice,
      'currentStock': currentStock,
      'minimumStockAlert': minimumStockAlert,
      'supplierId': supplierId,
      'imageUrl': imageUrl,
      'isActive': isActive ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      categoryId: json['categoryId'] as String,
      unitId: json['unitId'] as String,
      barcode: json['barcode'] as String?,
      purchasePrice: (json['purchasePrice'] as num).toDouble(),
      sellingPrice: (json['sellingPrice'] as num).toDouble(),
      minimumSellingPrice: (json['minimumSellingPrice'] as num).toDouble(),
      currentStock: json['currentStock'] as int,
      minimumStockAlert: json['minimumStockAlert'] as int,
      supplierId: json['supplierId'] as String?,
      imageUrl: json['imageUrl'] as String?,
      isActive: (json['isActive'] as int) == 1,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }
}
