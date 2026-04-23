import 'package:sqflite/sqflite.dart';
import '../models/purchase_model.dart';
import '../models/purchase_item_model.dart';
import '../datasources/database_helper.dart';

class PurchaseLocalDataSource {
  final DatabaseHelper _dbHelper;

  PurchaseLocalDataSource(this._dbHelper);

  Future<void> addPurchase(PurchaseModel purchase) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      // Insert purchase
      await txn.insert(
        DatabaseHelper.tablePurchases,
        {
          DatabaseHelper.colPurchaseId: purchase.id,
          DatabaseHelper.colPurchaseSupplierId: purchase.supplierId,
          DatabaseHelper.colPurchaseInvoiceNumber: purchase.invoiceNumber,
          DatabaseHelper.colPurchaseDate: purchase.purchaseDate.toIso8601String(),
          DatabaseHelper.colPurchaseSubtotal: purchase.subtotal,
          DatabaseHelper.colPurchaseDiscount: purchase.discountAmount,
          DatabaseHelper.colPurchaseTax: purchase.taxAmount,
          DatabaseHelper.colPurchaseTransport: purchase.transportCost,
          DatabaseHelper.colPurchaseNetAmount: purchase.netAmount,
          DatabaseHelper.colPurchasePaidAmount: purchase.paidAmount,
          DatabaseHelper.colPurchaseRemaining: purchase.remainingBalance,
          DatabaseHelper.colPurchasePaymentStatus: purchase.paymentStatus,
          DatabaseHelper.colPurchaseNotes: purchase.notes,
          DatabaseHelper.colPurchaseIsActive: purchase.isActive ? 1 : 0,
          DatabaseHelper.colPurchaseCreatedAt: purchase.createdAt.toIso8601String(),
          DatabaseHelper.colPurchaseUpdatedAt: purchase.updatedAt.toIso8601String(),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      // Insert purchase items
      for (final item in purchase.items) {
        await txn.insert(
          DatabaseHelper.tablePurchaseItems,
          {
            DatabaseHelper.colPurchaseItemId: item.id,
            DatabaseHelper.colPurchaseItemPurchaseId: item.purchaseId,
            DatabaseHelper.colPurchaseItemProductId: item.productId,
            DatabaseHelper.colPurchaseItemQuantity: item.quantity,
            DatabaseHelper.colPurchaseItemUnitPrice: item.unitPrice,
            DatabaseHelper.colPurchaseItemTotalPrice: item.totalPrice,
            DatabaseHelper.colPurchaseItemNotes: item.notes,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

  Future<PurchaseModel?> getPurchaseById(String id) async {
    final db = await _dbHelper.database;
    final purchaseList = await db.query(
      DatabaseHelper.tablePurchases,
      where: '${DatabaseHelper.colPurchaseId} = ?',
      whereArgs: [id],
    );

    if (purchaseList.isEmpty) return null;

    final purchase = purchaseList.first;
    final itemsList = await db.query(
      DatabaseHelper.tablePurchaseItems,
      where: '${DatabaseHelper.colPurchaseItemPurchaseId} = ?',
      whereArgs: [id],
    );

    final items = itemsList
        .map((e) => PurchaseItemModel.fromJson(
            e.map((k, v) => MapEntry(k, v)) as Map<String, dynamic>))
        .toList();

    return PurchaseModel.fromJson({
      ...purchase,
      'items': items.map((e) => e.toJson()).toList(),
    });
  }

  Future<List<PurchaseModel>> getAllPurchases() async {
    final db = await _dbHelper.database;
    final purchaseList = await db.query(
      DatabaseHelper.tablePurchases,
      orderBy: '${DatabaseHelper.colPurchaseDate} DESC',
    );

    final purchases = <PurchaseModel>[];
    for (final purchase in purchaseList) {
      final itemsList = await db.query(
        DatabaseHelper.tablePurchaseItems,
        where: '${DatabaseHelper.colPurchaseItemPurchaseId} = ?',
        whereArgs: [purchase[DatabaseHelper.colPurchaseId]],
      );

      final items = itemsList
          .map((e) => PurchaseItemModel.fromJson(
              e.map((k, v) => MapEntry(k, v)) as Map<String, dynamic>))
          .toList();

      purchases.add(PurchaseModel.fromJson({
        ...purchase,
        'items': items.map((e) => e.toJson()).toList(),
      }));
    }

    return purchases;
  }

  Future<List<PurchaseModel>> getPurchasesBySupplier(String supplierId) async {
    final db = await _dbHelper.database;
    final purchaseList = await db.query(
      DatabaseHelper.tablePurchases,
      where: '${DatabaseHelper.colPurchaseSupplierId} = ?',
      whereArgs: [supplierId],
      orderBy: '${DatabaseHelper.colPurchaseDate} DESC',
    );

    final purchases = <PurchaseModel>[];
    for (final purchase in purchaseList) {
      final itemsList = await db.query(
        DatabaseHelper.tablePurchaseItems,
        where: '${DatabaseHelper.colPurchaseItemPurchaseId} = ?',
        whereArgs: [purchase[DatabaseHelper.colPurchaseId]],
      );

      final items = itemsList
          .map((e) => PurchaseItemModel.fromJson(
              e.map((k, v) => MapEntry(k, v)) as Map<String, dynamic>))
          .toList();

      purchases.add(PurchaseModel.fromJson({
        ...purchase,
        'items': items.map((e) => e.toJson()).toList(),
      }));
    }

    return purchases;
  }

  Future<void> updatePurchase(PurchaseModel purchase) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      // Update purchase
      await txn.update(
        DatabaseHelper.tablePurchases,
        {
          DatabaseHelper.colPurchaseSupplierId: purchase.supplierId,
          DatabaseHelper.colPurchaseInvoiceNumber: purchase.invoiceNumber,
          DatabaseHelper.colPurchaseDate: purchase.purchaseDate.toIso8601String(),
          DatabaseHelper.colPurchaseSubtotal: purchase.subtotal,
          DatabaseHelper.colPurchaseDiscount: purchase.discountAmount,
          DatabaseHelper.colPurchaseTax: purchase.taxAmount,
          DatabaseHelper.colPurchaseTransport: purchase.transportCost,
          DatabaseHelper.colPurchaseNetAmount: purchase.netAmount,
          DatabaseHelper.colPurchasePaidAmount: purchase.paidAmount,
          DatabaseHelper.colPurchaseRemaining: purchase.remainingBalance,
          DatabaseHelper.colPurchasePaymentStatus: purchase.paymentStatus,
          DatabaseHelper.colPurchaseNotes: purchase.notes,
          DatabaseHelper.colPurchaseUpdatedAt: purchase.updatedAt.toIso8601String(),
        },
        where: '${DatabaseHelper.colPurchaseId} = ?',
        whereArgs: [purchase.id],
      );

      // Delete existing items and re-insert
      await txn.delete(
        DatabaseHelper.tablePurchaseItems,
        where: '${DatabaseHelper.colPurchaseItemPurchaseId} = ?',
        whereArgs: [purchase.id],
      );

      for (final item in purchase.items) {
        await txn.insert(
          DatabaseHelper.tablePurchaseItems,
          {
            DatabaseHelper.colPurchaseItemId: item.id,
            DatabaseHelper.colPurchaseItemPurchaseId: item.purchaseId,
            DatabaseHelper.colPurchaseItemProductId: item.productId,
            DatabaseHelper.colPurchaseItemQuantity: item.quantity,
            DatabaseHelper.colPurchaseItemUnitPrice: item.unitPrice,
            DatabaseHelper.colPurchaseItemTotalPrice: item.totalPrice,
            DatabaseHelper.colPurchaseItemNotes: item.notes,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

  Future<void> deletePurchase(String id) async {
    final db = await _dbHelper.database;
    await db.transaction((txn) async {
      await txn.delete(
        DatabaseHelper.tablePurchaseItems,
        where: '${DatabaseHelper.colPurchaseItemPurchaseId} = ?',
        whereArgs: [id],
      );

      await txn.delete(
        DatabaseHelper.tablePurchases,
        where: '${DatabaseHelper.colPurchaseId} = ?',
        whereArgs: [id],
      );
    });
  }
}
