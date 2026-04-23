import 'package:sqflite/sqflite.dart';
import '../models/supplier_payment_model.dart';
import '../datasources/database_helper.dart';

class SupplierPaymentLocalDataSource {
  final DatabaseHelper _dbHelper;

  SupplierPaymentLocalDataSource(this._dbHelper);

  Future<void> addPayment(SupplierPaymentModel payment) async {
    final db = await _dbHelper.database;
    await db.insert(
      DatabaseHelper.tableSupplierPayments,
      {
        DatabaseHelper.colSupplierPaymentId: payment.id,
        DatabaseHelper.colSupplierPaymentSupplierId: payment.supplierId,
        DatabaseHelper.colSupplierPaymentPurchaseId: payment.purchaseId,
        DatabaseHelper.colSupplierPaymentAmount: payment.amount,
        DatabaseHelper.colSupplierPaymentMethod: payment.paymentMethod,
        DatabaseHelper.colSupplierPaymentDate: payment.paymentDate.toIso8601String(),
        DatabaseHelper.colSupplierPaymentReference: payment.referenceNumber,
        DatabaseHelper.colSupplierPaymentNotes: payment.notes,
        DatabaseHelper.colSupplierPaymentCreatedAt: payment.createdAt.toIso8601String(),
        DatabaseHelper.colSupplierPaymentUpdatedAt: payment.updatedAt.toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<SupplierPaymentModel?> getPaymentById(String id) async {
    final db = await _dbHelper.database;
    final paymentList = await db.query(
      DatabaseHelper.tableSupplierPayments,
      where: '${DatabaseHelper.colSupplierPaymentId} = ?',
      whereArgs: [id],
    );

    if (paymentList.isEmpty) return null;

    return SupplierPaymentModel.fromJson(
      paymentList.first.map((k, v) => MapEntry(k, v)),
    );
  }

  Future<List<SupplierPaymentModel>> getAllPayments() async {
    final db = await _dbHelper.database;
    final paymentList = await db.query(
      DatabaseHelper.tableSupplierPayments,
      orderBy: '${DatabaseHelper.colSupplierPaymentDate} DESC',
    );

    return paymentList
        .map((e) => SupplierPaymentModel.fromJson(e.map((k, v) => MapEntry(k, v))))
        .toList();
  }

  Future<List<SupplierPaymentModel>> getPaymentsBySupplier(
      String supplierId) async {
    final db = await _dbHelper.database;
    final paymentList = await db.query(
      DatabaseHelper.tableSupplierPayments,
      where: '${DatabaseHelper.colSupplierPaymentSupplierId} = ?',
      whereArgs: [supplierId],
      orderBy: '${DatabaseHelper.colSupplierPaymentDate} DESC',
    );

    return paymentList
        .map((e) => SupplierPaymentModel.fromJson(e.map((k, v) => MapEntry(k, v))))
        .toList();
  }

  Future<List<SupplierPaymentModel>> getPaymentsByPurchase(
      String purchaseId) async {
    final db = await _dbHelper.database;
    final paymentList = await db.query(
      DatabaseHelper.tableSupplierPayments,
      where: '${DatabaseHelper.colSupplierPaymentPurchaseId} = ?',
      whereArgs: [purchaseId],
      orderBy: '${DatabaseHelper.colSupplierPaymentDate} DESC',
    );

    return paymentList
        .map((e) => SupplierPaymentModel.fromJson(e.map((k, v) => MapEntry(k, v))))
        .toList();
  }

  Future<void> updatePayment(SupplierPaymentModel payment) async {
    final db = await _dbHelper.database;
    await db.update(
      DatabaseHelper.tableSupplierPayments,
      {
        DatabaseHelper.colSupplierPaymentAmount: payment.amount,
        DatabaseHelper.colSupplierPaymentMethod: payment.paymentMethod,
        DatabaseHelper.colSupplierPaymentDate: payment.paymentDate.toIso8601String(),
        DatabaseHelper.colSupplierPaymentReference: payment.referenceNumber,
        DatabaseHelper.colSupplierPaymentNotes: payment.notes,
        DatabaseHelper.colSupplierPaymentUpdatedAt: payment.updatedAt.toIso8601String(),
      },
      where: '${DatabaseHelper.colSupplierPaymentId} = ?',
      whereArgs: [payment.id],
    );
  }

  Future<void> deletePayment(String id) async {
    final db = await _dbHelper.database;
    await db.delete(
      DatabaseHelper.tableSupplierPayments,
      where: '${DatabaseHelper.colSupplierPaymentId} = ?',
      whereArgs: [id],
    );
  }
}
