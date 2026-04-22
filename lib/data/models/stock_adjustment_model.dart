import '../../domain/entities/stock_adjustment.dart';

class StockAdjustmentModel {
  final String id;
  final String productId;
  final int previousStock;
  final int newStock;
  final String reason;
  final String? notes;
  final String adjustedBy;
  final DateTime adjustedAt;

  StockAdjustmentModel({
    required this.id,
    required this.productId,
    required this.previousStock,
    required this.newStock,
    required this.reason,
    this.notes,
    required this.adjustedBy,
    required this.adjustedAt,
  });

  StockAdjustment toEntity() {
    return StockAdjustment(
      id: id,
      productId: productId,
      previousStock: previousStock,
      newStock: newStock,
      reason: reason,
      notes: notes,
      adjustedBy: adjustedBy,
      adjustedAt: adjustedAt,
    );
  }

  factory StockAdjustmentModel.fromEntity(StockAdjustment adjustment) {
    return StockAdjustmentModel(
      id: adjustment.id,
      productId: adjustment.productId,
      previousStock: adjustment.previousStock,
      newStock: adjustment.newStock,
      reason: adjustment.reason,
      notes: adjustment.notes,
      adjustedBy: adjustment.adjustedBy,
      adjustedAt: adjustment.adjustedAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'previousStock': previousStock,
      'newStock': newStock,
      'reason': reason,
      'notes': notes,
      'adjustedBy': adjustedBy,
      'adjustedAt': adjustedAt.toIso8601String(),
    };
  }

  factory StockAdjustmentModel.fromJson(Map<String, dynamic> json) {
    return StockAdjustmentModel(
      id: json['id'] as String,
      productId: json['productId'] as String,
      previousStock: json['previousStock'] as int,
      newStock: json['newStock'] as int,
      reason: json['reason'] as String,
      notes: json['notes'] as String?,
      adjustedBy: json['adjustedBy'] as String,
      adjustedAt: DateTime.parse(json['adjustedAt'] as String),
    );
  }
}
