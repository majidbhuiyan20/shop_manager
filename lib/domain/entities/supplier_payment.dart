class SupplierPayment {
  final String id;
  final String supplierId;
  final String? purchaseId; // Nullable for general payments not tied to a purchase
  final double amount;
  final String paymentMethod; // 'cash', 'bank', 'mobile_banking', 'check'
  final DateTime paymentDate;
  final String? referenceNumber; // check #, transaction ID, etc.
  final String? notes;
  final DateTime createdAt;
  final DateTime updatedAt;

  SupplierPayment({
    required this.id,
    required this.supplierId,
    this.purchaseId,
    required this.amount,
    required this.paymentMethod,
    required this.paymentDate,
    this.referenceNumber,
    this.notes,
    required this.createdAt,
    required this.updatedAt,
  });

  SupplierPayment copyWith({
    String? id,
    String? supplierId,
    String? purchaseId,
    double? amount,
    String? paymentMethod,
    DateTime? paymentDate,
    String? referenceNumber,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return SupplierPayment(
      id: id ?? this.id,
      supplierId: supplierId ?? this.supplierId,
      purchaseId: purchaseId ?? this.purchaseId,
      amount: amount ?? this.amount,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentDate: paymentDate ?? this.paymentDate,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      notes: notes ?? this.notes,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
