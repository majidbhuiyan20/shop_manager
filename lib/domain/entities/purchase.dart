class Purchase {
  final String id;
  final String supplierId;
  final String invoiceNumber;
  final DateTime purchaseDate;
  final List<PurchaseItem> items;
  final double subtotal;
  final double discountAmount;
  final double taxAmount;
  final double transportCost;
  final double netAmount;
  final double paidAmount;
  final double remainingBalance;
  final String paymentStatus; // 'full', 'partial', 'pending'
  final String? notes;
  final bool isActive;
  final DateTime createdAt;
  final DateTime updatedAt;

  Purchase({
    required this.id,
    required this.supplierId,
    required this.invoiceNumber,
    required this.purchaseDate,
    required this.items,
    required this.subtotal,
    required this.discountAmount,
    required this.taxAmount,
    required this.transportCost,
    required this.netAmount,
    required this.paidAmount,
    required this.remainingBalance,
    required this.paymentStatus,
    this.notes,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });

  // Calculate subtotal from items
  static double calculateSubtotal(List<PurchaseItem> items) {
    return items.fold(0.0, (sum, item) => sum + item.totalPrice);
  }

  // Calculate net amount including tax and transport, minus discount
  double get totalToPay =>
      subtotal - discountAmount + taxAmount + transportCost;

  // Check if fully paid
  bool get isFullyPaid => remainingBalance == 0;

  // Check if partially paid
  bool get isPartiallypaid =>
      paidAmount > 0 && remainingBalance > 0 && paidAmount < netAmount;

  // Check if pending
  bool get isPending => paidAmount == 0;

  Purchase copyWith({
    String? id,
    String? supplierId,
    String? invoiceNumber,
    DateTime? purchaseDate,
    List<PurchaseItem>? items,
    double? subtotal,
    double? discountAmount,
    double? taxAmount,
    double? transportCost,
    double? netAmount,
    double? paidAmount,
    double? remainingBalance,
    String? paymentStatus,
    String? notes,
    bool? isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Purchase(
      id: id ?? this.id,
      supplierId: supplierId ?? this.supplierId,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      purchaseDate: purchaseDate ?? this.purchaseDate,
      items: items ?? this.items,
      subtotal: subtotal ?? this.subtotal,
      discountAmount: discountAmount ?? this.discountAmount,
      taxAmount: taxAmount ?? this.taxAmount,
      transportCost: transportCost ?? this.transportCost,
      netAmount: netAmount ?? this.netAmount,
      paidAmount: paidAmount ?? this.paidAmount,
      remainingBalance: remainingBalance ?? this.remainingBalance,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      notes: notes ?? this.notes,
      isActive: isActive ?? this.isActive,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class PurchaseItem {
  final String id;
  final String purchaseId;
  final String productId;
  final int quantity;
  final double unitPrice;
  final double totalPrice;
  final String? notes;

  PurchaseItem({
    required this.id,
    required this.purchaseId,
    required this.productId,
    required this.quantity,
    required this.unitPrice,
    required this.totalPrice,
    this.notes,
  });

  // Calculate total price
  static double calculateTotal(int quantity, double unitPrice) {
    return quantity * unitPrice;
  }

  PurchaseItem copyWith({
    String? id,
    String? purchaseId,
    String? productId,
    int? quantity,
    double? unitPrice,
    double? totalPrice,
    String? notes,
  }) {
    return PurchaseItem(
      id: id ?? this.id,
      purchaseId: purchaseId ?? this.purchaseId,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      unitPrice: unitPrice ?? this.unitPrice,
      totalPrice: totalPrice ?? this.totalPrice,
      notes: notes ?? this.notes,
    );
  }
}
