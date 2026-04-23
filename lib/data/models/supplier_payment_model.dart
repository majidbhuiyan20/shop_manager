import '../../domain/entities/supplier_payment.dart';

class SupplierPaymentModel extends SupplierPayment {
  SupplierPaymentModel({
    required String id,
    required String supplierId,
    String? purchaseId,
    required double amount,
    required String paymentMethod,
    required DateTime paymentDate,
    String? referenceNumber,
    String? notes,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super(
          id: id,
          supplierId: supplierId,
          purchaseId: purchaseId,
          amount: amount,
          paymentMethod: paymentMethod,
          paymentDate: paymentDate,
          referenceNumber: referenceNumber,
          notes: notes,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory SupplierPaymentModel.fromEntity(SupplierPayment payment) {
    return SupplierPaymentModel(
      id: payment.id,
      supplierId: payment.supplierId,
      purchaseId: payment.purchaseId,
      amount: payment.amount,
      paymentMethod: payment.paymentMethod,
      paymentDate: payment.paymentDate,
      referenceNumber: payment.referenceNumber,
      notes: payment.notes,
      createdAt: payment.createdAt,
      updatedAt: payment.updatedAt,
    );
  }

  factory SupplierPaymentModel.fromJson(Map<String, dynamic> json) {
    return SupplierPaymentModel(
      id: json['id'] as String,
      supplierId: json['supplierId'] as String,
      purchaseId: json['purchaseId'] as String?,
      amount: (json['amount'] as num).toDouble(),
      paymentMethod: json['paymentMethod'] as String,
      paymentDate: DateTime.parse(json['paymentDate'] as String),
      referenceNumber: json['referenceNumber'] as String?,
      notes: json['notes'] as String?,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'supplierId': supplierId,
      'purchaseId': purchaseId,
      'amount': amount,
      'paymentMethod': paymentMethod,
      'paymentDate': paymentDate.toIso8601String(),
      'referenceNumber': referenceNumber,
      'notes': notes,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
