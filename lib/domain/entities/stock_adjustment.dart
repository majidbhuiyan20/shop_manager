class StockAdjustment {
  final String id;
  final String productId; // Reference to Product
  final int previousStock;
  final int newStock;
  final String reason; // 'damage', 'theft', 'counting_error', 'returned', etc.
  final String? notes;
  final String adjustedBy; // User who made the adjustment
  final DateTime adjustedAt;

  StockAdjustment({
    required this.id,
    required this.productId,
    required this.previousStock,
    required this.newStock,
    required this.reason,
    this.notes,
    required this.adjustedBy,
    required this.adjustedAt,
  });

  // Calculated fields
  int get adjustmentAmount => newStock - previousStock;
  bool get isIncrease => adjustmentAmount > 0;
  bool get isDecrease => adjustmentAmount < 0;

  StockAdjustment copyWith({
    String? id,
    String? productId,
    int? previousStock,
    int? newStock,
    String? reason,
    String? notes,
    String? adjustedBy,
    DateTime? adjustedAt,
  }) {
    return StockAdjustment(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      previousStock: previousStock ?? this.previousStock,
      newStock: newStock ?? this.newStock,
      reason: reason ?? this.reason,
      notes: notes ?? this.notes,
      adjustedBy: adjustedBy ?? this.adjustedBy,
      adjustedAt: adjustedAt ?? this.adjustedAt,
    );
  }

  @override
  String toString() =>
      'StockAdjustment(productId: $productId, previousStock: $previousStock, newStock: $newStock, reason: $reason)';
}
