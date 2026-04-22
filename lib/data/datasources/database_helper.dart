import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static const String _databaseName = 'shop_manager.db';
  // bumped to 2 to add purchases and supplier payments tables
  static const int _databaseVersion = 2;

  // Table names
  static const String tableStore = 'store';
  static const String tableCategories = 'categories';
  static const String tableUnits = 'units';
  static const String tableSuppliers = 'suppliers';
  static const String tableProducts = 'products';
  static const String tableStockAdjustments = 'stock_adjustments';

  // Store columns
  static const String colStoreId = 'id';
  static const String colStoreName = 'name';
  static const String colStoreOwnerName = 'ownerName';
  static const String colStorePhoneNumber = 'phoneNumber';
  static const String colStoreAddress = 'address';
  static const String colStoreLogoPath = 'logoPath';
  static const String colStoreCurrency = 'currency';
  static const String colStoreTaxRate = 'taxRate';
  static const String colStoreCreatedAt = 'createdAt';
  static const String colStoreUpdatedAt = 'updatedAt';

  // Category columns
  static const String colCategoryId = 'id';
  static const String colCategoryName = 'name';
  static const String colCategoryDescription = 'description';
  static const String colCategoryCreatedAt = 'createdAt';
  static const String colCategoryUpdatedAt = 'updatedAt';

  // Unit columns
  static const String colUnitId = 'id';
  static const String colUnitName = 'name';
  static const String colUnitShortName = 'shortName';
  static const String colUnitDescription = 'description';
  static const String colUnitCreatedAt = 'createdAt';
  static const String colUnitUpdatedAt = 'updatedAt';

  // Supplier columns
  static const String colSupplierId = 'id';
  static const String colSupplierName = 'name';
  static const String colSupplierCompanyName = 'companyName';
  static const String colSupplierPhoneNumber = 'phoneNumber';
  static const String colSupplierEmail = 'email';
  static const String colSupplierAddress = 'address';
  static const String colSupplierProductCategories = 'productCategories';
  static const String colSupplierCreatedAt = 'createdAt';
  static const String colSupplierUpdatedAt = 'updatedAt';

  // Product columns
  static const String colProductId = 'id';
  static const String colProductName = 'name';
  static const String colProductCategoryId = 'categoryId';
  static const String colProductUnitId = 'unitId';
  static const String colProductBarcode = 'barcode';
  static const String colProductPurchasePrice = 'purchasePrice';
  static const String colProductSellingPrice = 'sellingPrice';
  static const String colProductMinimumSellingPrice = 'minimumSellingPrice';
  static const String colProductCurrentStock = 'currentStock';
  static const String colProductMinimumStockAlert = 'minimumStockAlert';
  static const String colProductSupplierId = 'supplierId';
  static const String colProductImageUrl = 'imageUrl';
  static const String colProductIsActive = 'isActive';
  static const String colProductCreatedAt = 'createdAt';
  static const String colProductUpdatedAt = 'updatedAt';

  // Stock Adjustment columns
  static const String colStockAdjustmentId = 'id';
  static const String colStockAdjustmentProductId = 'productId';
  static const String colStockAdjustmentPreviousStock = 'previousStock';
  static const String colStockAdjustmentNewStock = 'newStock';
  static const String colStockAdjustmentReason = 'reason';
  static const String colStockAdjustmentNotes = 'notes';
  static const String colStockAdjustmentAdjustedBy = 'adjustedBy';
  static const String colStockAdjustmentAdjustedAt = 'adjustedAt';

  // Purchases & Supplier Payments tables
  static const String tablePurchases = 'purchases';
  static const String tablePurchaseItems = 'purchase_items';
  static const String tableSupplierPayments = 'supplier_payments';

  // Purchases columns
  static const String colPurchaseId = 'id';
  static const String colPurchaseSupplierId = 'supplierId';
  static const String colPurchaseInvoiceNumber = 'invoiceNumber';
  static const String colPurchaseDate = 'purchaseDate';
  static const String colPurchaseSubtotal = 'subtotal';
  static const String colPurchaseDiscount = 'discountAmount';
  static const String colPurchaseTax = 'taxAmount';
  static const String colPurchaseTransport = 'transportCost';
  static const String colPurchaseNetAmount = 'netAmount';
  static const String colPurchasePaidAmount = 'paidAmount';
  static const String colPurchaseRemaining = 'remainingBalance';
  static const String colPurchasePaymentStatus = 'paymentStatus';
  static const String colPurchaseNotes = 'notes';
  static const String colPurchaseIsActive = 'isActive';
  static const String colPurchaseCreatedAt = 'createdAt';
  static const String colPurchaseUpdatedAt = 'updatedAt';

  // Purchase Item columns
  static const String colPurchaseItemId = 'id';
  static const String colPurchaseItemPurchaseId = 'purchaseId';
  static const String colPurchaseItemProductId = 'productId';
  static const String colPurchaseItemQuantity = 'quantity';
  static const String colPurchaseItemUnitPrice = 'unitPrice';
  static const String colPurchaseItemTotalPrice = 'totalPrice';
  static const String colPurchaseItemNotes = 'notes';

  // Supplier Payment columns
  static const String colSupplierPaymentId = 'id';
  static const String colSupplierPaymentSupplierId = 'supplierId';
  static const String colSupplierPaymentPurchaseId = 'purchaseId';
  static const String colSupplierPaymentAmount = 'amount';
  static const String colSupplierPaymentMethod = 'paymentMethod';
  static const String colSupplierPaymentDate = 'paymentDate';
  static const String colSupplierPaymentReference = 'referenceNumber';
  static const String colSupplierPaymentNotes = 'notes';
  static const String colSupplierPaymentCreatedAt = 'createdAt';
  static const String colSupplierPaymentUpdatedAt = 'updatedAt';

  static final DatabaseHelper _instance = DatabaseHelper._internal();

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    _database ??= await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final String path = join(await getDatabasesPath(), _databaseName);
    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    // Handle migrations from previous versions
    if (oldVersion < 2 && newVersion >= 2) {
      await _createPurchaseTables(db);
    }
  }

  Future<void> _createPurchaseTables(Database db) async {
    // Purchases table
    await db.execute('''
      CREATE TABLE $tablePurchases (
        $colPurchaseId TEXT PRIMARY KEY,
        $colPurchaseSupplierId TEXT NOT NULL,
        $colPurchaseInvoiceNumber TEXT,
        $colPurchaseDate TEXT NOT NULL,
        $colPurchaseSubtotal REAL NOT NULL,
        $colPurchaseDiscount REAL NOT NULL,
        $colPurchaseTax REAL NOT NULL,
        $colPurchaseTransport REAL NOT NULL,
        $colPurchaseNetAmount REAL NOT NULL,
        $colPurchasePaidAmount REAL NOT NULL,
        $colPurchaseRemaining REAL NOT NULL,
        $colPurchasePaymentStatus TEXT NOT NULL,
        $colPurchaseNotes TEXT,
        $colPurchaseIsActive INTEGER NOT NULL,
        $colPurchaseCreatedAt TEXT NOT NULL,
        $colPurchaseUpdatedAt TEXT NOT NULL,
        FOREIGN KEY($colPurchaseSupplierId) REFERENCES $tableSuppliers($colSupplierId)
      )
    ''');

    // Purchase items table
    await db.execute('''
      CREATE TABLE $tablePurchaseItems (
        $colPurchaseItemId TEXT PRIMARY KEY,
        $colPurchaseItemPurchaseId TEXT NOT NULL,
        $colPurchaseItemProductId TEXT NOT NULL,
        $colPurchaseItemQuantity INTEGER NOT NULL,
        $colPurchaseItemUnitPrice REAL NOT NULL,
        $colPurchaseItemTotalPrice REAL NOT NULL,
        $colPurchaseItemNotes TEXT,
        FOREIGN KEY($colPurchaseItemPurchaseId) REFERENCES $tablePurchases($colPurchaseId),
        FOREIGN KEY($colPurchaseItemProductId) REFERENCES $tableProducts($colProductId)
      )
    ''');

    // Supplier payments table
    await db.execute('''
      CREATE TABLE $tableSupplierPayments (
        $colSupplierPaymentId TEXT PRIMARY KEY,
        $colSupplierPaymentSupplierId TEXT NOT NULL,
        $colSupplierPaymentPurchaseId TEXT,
        $colSupplierPaymentAmount REAL NOT NULL,
        $colSupplierPaymentMethod TEXT NOT NULL,
        $colSupplierPaymentDate TEXT NOT NULL,
        $colSupplierPaymentReference TEXT,
        $colSupplierPaymentNotes TEXT,
        $colSupplierPaymentCreatedAt TEXT NOT NULL,
        $colSupplierPaymentUpdatedAt TEXT NOT NULL,
        FOREIGN KEY($colSupplierPaymentSupplierId) REFERENCES $tableSuppliers($colSupplierId),
        FOREIGN KEY($colSupplierPaymentPurchaseId) REFERENCES $tablePurchases($colPurchaseId)
      )
    ''');
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create Store table
    await db.execute('''
      CREATE TABLE $tableStore (
        $colStoreId TEXT PRIMARY KEY,
        $colStoreName TEXT NOT NULL,
        $colStoreOwnerName TEXT NOT NULL,
        $colStorePhoneNumber TEXT NOT NULL,
        $colStoreAddress TEXT NOT NULL,
        $colStoreLogoPath TEXT,
        $colStoreCurrency TEXT NOT NULL,
        $colStoreTaxRate REAL NOT NULL,
        $colStoreCreatedAt TEXT NOT NULL,
        $colStoreUpdatedAt TEXT NOT NULL
      )
    ''');

    // Create Categories table
    await db.execute('''
      CREATE TABLE $tableCategories (
        $colCategoryId TEXT PRIMARY KEY,
        $colCategoryName TEXT NOT NULL,
        $colCategoryDescription TEXT,
        $colCategoryCreatedAt TEXT NOT NULL,
        $colCategoryUpdatedAt TEXT NOT NULL
      )
    ''');

    // Create Units table
    await db.execute('''
      CREATE TABLE $tableUnits (
        $colUnitId TEXT PRIMARY KEY,
        $colUnitName TEXT NOT NULL,
        $colUnitShortName TEXT NOT NULL,
        $colUnitDescription TEXT,
        $colUnitCreatedAt TEXT NOT NULL,
        $colUnitUpdatedAt TEXT NOT NULL
      )
    ''');

    // Create Suppliers table
    await db.execute('''
      CREATE TABLE $tableSuppliers (
        $colSupplierId TEXT PRIMARY KEY,
        $colSupplierName TEXT NOT NULL,
        $colSupplierCompanyName TEXT NOT NULL,
        $colSupplierPhoneNumber TEXT NOT NULL,
        $colSupplierEmail TEXT,
        $colSupplierAddress TEXT NOT NULL,
        $colSupplierProductCategories TEXT NOT NULL,
        $colSupplierCreatedAt TEXT NOT NULL,
        $colSupplierUpdatedAt TEXT NOT NULL
      )
    ''');

    // Create Products table
    await db.execute('''
      CREATE TABLE $tableProducts (
        $colProductId TEXT PRIMARY KEY,
        $colProductName TEXT NOT NULL,
        $colProductCategoryId TEXT NOT NULL,
        $colProductUnitId TEXT NOT NULL,
        $colProductBarcode TEXT UNIQUE,
        $colProductPurchasePrice REAL NOT NULL,
        $colProductSellingPrice REAL NOT NULL,
        $colProductMinimumSellingPrice REAL NOT NULL,
        $colProductCurrentStock INTEGER NOT NULL,
        $colProductMinimumStockAlert INTEGER NOT NULL,
        $colProductSupplierId TEXT,
        $colProductImageUrl TEXT,
        $colProductIsActive INTEGER NOT NULL,
        $colProductCreatedAt TEXT NOT NULL,
        $colProductUpdatedAt TEXT NOT NULL,
        FOREIGN KEY($colProductCategoryId) REFERENCES $tableCategories($colCategoryId),
        FOREIGN KEY($colProductUnitId) REFERENCES $tableUnits($colUnitId),
        FOREIGN KEY($colProductSupplierId) REFERENCES $tableSuppliers($colSupplierId)
      )
    ''');

    // Create Stock Adjustments table
    await db.execute('''
      CREATE TABLE $tableStockAdjustments (
        $colStockAdjustmentId TEXT PRIMARY KEY,
        $colStockAdjustmentProductId TEXT NOT NULL,
        $colStockAdjustmentPreviousStock INTEGER NOT NULL,
        $colStockAdjustmentNewStock INTEGER NOT NULL,
        $colStockAdjustmentReason TEXT NOT NULL,
        $colStockAdjustmentNotes TEXT,
        $colStockAdjustmentAdjustedBy TEXT NOT NULL,
        $colStockAdjustmentAdjustedAt TEXT NOT NULL,
        FOREIGN KEY($colStockAdjustmentProductId) REFERENCES $tableProducts($colProductId)
      )
    ''');
  }

  // Close database
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
    }
  }
}
