import 'package:uuid/uuid.dart';
import '../../domain/entities/purchase.dart';
import 'purchase_item_model.dart';

class PurchaseModel extends Purchase {
  PurchaseModel({
    required String id,
    required String supplierId,
    required String invoiceNumber,
    required DateTime purchaseDate,
    required List<PurchaseItemModel> items,
    required double subtotal,
    required double discountAmount,
    required double taxAmount,
    required double transportCost,
    required double netAmount,
    required double paidAmount,
    required double remainingBalance,
    required String paymentStatus,
    String? notes,
    required bool isActive,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) : super(
          id: id,
          supplierId: supplierId,
          invoiceNumber: invoiceNumber,
          purchaseDate: purchaseDate,
          items: items,
          subtotal: subtotal,
          discountAmount: discountAmount,
          taxAmount: taxAmount,
          transportCost: transportCost,
          netAmount: netAmount,
          paidAmount: paidAmount,
          remainingBalance: remainingBalance,
          paymentStatus: paymentStatus,
          notes: notes,
          isActive: isActive,
          createdAt: createdAt,
          updatedAt: updatedAt,
        );

  factory PurchaseModel.fromEntity(Purchase purchase) {
    return PurchaseModel(
      id: purchase.id,
      supplierId: purchase.supplierId,
      invoiceNumber: purchase.invoiceNumber,
      purchaseDate: purchase.purchaseDate,
      items: purchase.items
          .map((e) => PurchaseItemModel.fromEntity(e))
          .toList(),
      subtotal: purchase.subtotal,
      discountAmount: purchase.discountAmount,
      taxAmount: purchase.taxAmount,
      transportCost: purchase.transportCost,
      netAmount: purchase.netAmount,
      paidAmount: purchase.paidAmount,
      remainingBalance: purchase.remainingBalance,
      paymentStatus: purchase.paymentStatus,
      notes: purchase.notes,
      isActive: purchase.isActive,
      createdAt: purchase.createdAt,
      updatedAt: purchase.updatedAt,
    );
  }

  factory PurchaseModel.fromJson(Map<String, dynamic> json) {
    final itemsJson = json['items'] as List<dynamic>? ?? [];
    return PurchaseModel(
      id: json['id'] as String,
      supplierId: json['supplierId'] as String,
      invoiceNumber: json['invoiceNumber'] as String? ?? '',
      purchaseDate: DateTime.parse(json['purchaseDate'] as String),
      items: itemsJson
          .map((e) => PurchaseItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      subtotal: (json['subtotal'] as num).toDouble(),
      discountAmount: (json['discountAmount'] as num).toDouble(),
      taxAmount: (json['taxAmount'] as num).toDouble(),
      transportCost: (json['transportCost'] as num).toDouble(),
      netAmount: (json['netAmount'] as num).toDouble(),
      paidAmount: (json['paidAmount'] as num).toDouble(),
      remainingBalance: (json['remainingBalance'] as num).toDouble(),
      paymentStatus: json['paymentStatus'] as String,
      notes: json['notes'] as String?,
      isActive: (json['isActive'] as int) == 1,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'supplierId': supplierId,
      'invoiceNumber': invoiceNumber,
      'purchaseDate': purchaseDate.toIso8601String(),
      'items': (items as List<PurchaseItemModel>).map((e) => e.toJson()).toList(),
      'subtotal': subtotal,
      'discountAmount': discountAmount,
      'taxAmount': taxAmount,
      'transportCost': transportCost,
      'netAmount': netAmount,
      'paidAmount': paidAmount,
      'remainingBalance': remainingBalance,
      'paymentStatus': paymentStatus,
      'notes': notes,
      'isActive': isActive ? 1 : 0,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }
}
