// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Shop Manager';

  @override
  String get appDescription => 'POS + Inventory + Invoice System';

  @override
  String get storeSetupTitle => 'Store Setup';

  @override
  String get storeSetupSubtitle => 'Create Your Store';

  @override
  String get storeSetupDescription => 'Enter your store details';

  @override
  String get storeSetupInfo =>
      'This information will automatically appear on every invoice.';

  @override
  String get storeName => 'Store Name';

  @override
  String get storeNameHint => 'Enter your store name';

  @override
  String get ownerName => 'Owner Name';

  @override
  String get ownerNameHint => 'Enter owner name';

  @override
  String get phoneNumber => 'Phone Number';

  @override
  String get phoneNumberHint => '01X XXXX XXXX';

  @override
  String get address => 'Address';

  @override
  String get addressHint => 'Enter complete store address';

  @override
  String get currency => 'Select Currency';

  @override
  String get taxRate => 'Tax Rate (%) (Optional)';

  @override
  String get taxRateHint => '0-100';

  @override
  String get currencyBDT => 'Bangladeshi Taka (৳)';

  @override
  String get currencyUSD => 'US Dollar (\$)';

  @override
  String get currencyINR => 'Indian Rupee (₹)';

  @override
  String get currencyEUR => 'Euro (€)';

  @override
  String get currencyGBP => 'British Pound (£)';

  @override
  String get createStore => 'Create Store';

  @override
  String get storeCreatedSuccess => 'Store created successfully!';

  @override
  String get error => 'Error';

  @override
  String get categorySetup => 'Category Setup';

  @override
  String get addCategory => 'Add Category';

  @override
  String get categoryName => 'Category Name';

  @override
  String get categoryNameHint => 'Enter category name';

  @override
  String get description => 'Description';

  @override
  String get descriptionHint => 'Enter description (optional)';

  @override
  String get defaultCategories => 'Default Categories';

  @override
  String get unitSetup => 'Unit Setup';

  @override
  String get addUnit => 'Add Unit';

  @override
  String get addUnitDescription => 'Add measurement units for your products';

  @override
  String get unitName => 'Unit Name';

  @override
  String get unitNameHint => 'Enter unit name';

  @override
  String get shortName => 'Short Name';

  @override
  String get shortNameHint => 'e.g., kg, l, m';

  @override
  String get shortNameValidation => 'Short name should be 1-10 characters';

  @override
  String get defaultUnits => 'Default Units';

  @override
  String get noUnits => 'No units available';

  @override
  String get supplierSetup => 'Supplier Setup';

  @override
  String get addSupplier => 'Add Supplier';

  @override
  String get supplierName => 'Supplier Name';

  @override
  String get supplierNameHint => 'Enter supplier name';

  @override
  String get companyName => 'Company Name';

  @override
  String get companyNameHint => 'Enter company name';

  @override
  String get email => 'Email (Optional)';

  @override
  String get emailHint => 'supplier@example.com';

  @override
  String get productCategories => 'Product Categories';

  @override
  String get setupComplete => 'Setup Complete';

  @override
  String get startUsing => 'Start Using';

  @override
  String get getStarted => 'Get Started';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get cancel => 'Cancel';

  @override
  String get submit => 'Submit';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get confirm => 'Confirm';

  @override
  String get confirmDelete => 'Are you sure you want to delete this item?';

  @override
  String get validationRequired => 'This field is required';

  @override
  String validationMinLength(int count) {
    return 'Minimum $count characters required';
  }

  @override
  String get validationInvalidPhone => 'Please enter a valid phone number';

  @override
  String get validationInvalidEmail => 'Please enter a valid email address';

  @override
  String get validationInvalidNumber => 'Please enter a valid number';

  @override
  String get validationTaxRange => 'Tax rate must be between 0-100';

  @override
  String get productSetup => 'Product Management';

  @override
  String get addProduct => 'Add Product';

  @override
  String get productName => 'Product Name';

  @override
  String get productNameHint => 'Enter product name';

  @override
  String get barcode => 'Barcode';

  @override
  String get barcodeHint => 'Scan or enter barcode';

  @override
  String get scanBarcode => 'Scan Barcode';

  @override
  String get purchasePrice => 'Purchase Price';

  @override
  String get purchasePriceHint => 'Cost price per unit';

  @override
  String get sellingPrice => 'Selling Price';

  @override
  String get sellingPriceHint => 'Retail price per unit';

  @override
  String get minimumSellingPrice => 'Minimum Selling Price';

  @override
  String get minimumSellingPriceHint => 'Floor price - won\'t sell below';

  @override
  String get openingStock => 'Opening Stock';

  @override
  String get openingStockHint => 'Current quantity';

  @override
  String get minimumStockAlert => 'Minimum Stock Alert';

  @override
  String get minimumStockAlertHint => 'Alert when stock reaches';

  @override
  String get selectSupplier => 'Select Supplier';

  @override
  String get selectCategory => 'Select Category';

  @override
  String get selectUnit => 'Select Unit';

  @override
  String get productImage => 'Product Image';

  @override
  String get uploadImage => 'Upload Image';

  @override
  String get noImageSelected => 'No image selected';

  @override
  String get profitPerUnit => 'Profit per Unit';

  @override
  String get profitMargin => 'Profit Margin';

  @override
  String get stockStatus => 'Stock Status';

  @override
  String get lowStock => 'Low Stock';

  @override
  String get outOfStock => 'Out of Stock';

  @override
  String get stockOk => 'In Stock';

  @override
  String get searchProduct => 'Search product';

  @override
  String get filterByCategory => 'Filter by Category';

  @override
  String get filterLowStock => 'Low Stock Items';

  @override
  String get filterOutOfStock => 'Out of Stock Items';

  @override
  String get totalProducts => 'Total Products';

  @override
  String get activeProducts => 'Active Products';

  @override
  String get allProducts => 'All Products';

  @override
  String get stockAdjustment => 'Stock Adjustment';

  @override
  String get adjustStock => 'Adjust Stock';

  @override
  String get currentStock => 'Current Stock';

  @override
  String get actualStock => 'Actual Stock';

  @override
  String get adjustmentReason => 'Reason for Adjustment';

  @override
  String get reasonDamage => 'Damaged';

  @override
  String get reasonTheft => 'Theft/Loss';

  @override
  String get reasonCountingError => 'Counting Error';

  @override
  String get reasonReturned => 'Returned by Customer';

  @override
  String get reasonOther => 'Other';

  @override
  String get adjustmentNotes => 'Notes (Optional)';

  @override
  String get stockHistory => 'Stock History';

  @override
  String get adjustedBy => 'Adjusted By';

  @override
  String get noHistory => 'No adjustment history';

  @override
  String get adjustmentApplied => 'Stock adjustment applied';

  @override
  String get profitCalculator => 'Profit Calculator';

  @override
  String get totalValue => 'Total Stock Value';

  @override
  String get totalProfit => 'Total Profit Potential';

  @override
  String get noProducts => 'No products yet';

  @override
  String get productCreatedSuccess => 'Product created successfully';

  @override
  String get productUpdatedSuccess => 'Product updated successfully';

  @override
  String get productDeletedSuccess => 'Product deleted successfully';

  @override
  String get stockAdjustedSuccess => 'Stock adjusted successfully';

  @override
  String get purchaseManagement => 'Purchase Management';

  @override
  String get purchaseEntry => 'Purchase Entry';

  @override
  String get supplierPayment => 'Supplier Payment';

  @override
  String get invoiceNumber => 'Invoice Number';

  @override
  String get purchaseDate => 'Purchase Date';

  @override
  String get addPurchaseItem => 'Add Item';

  @override
  String get purchaseItems => 'Purchase Items';

  @override
  String get quantity => 'Quantity';

  @override
  String get unitPrice => 'Unit Price';

  @override
  String get totalPrice => 'Total Price';

  @override
  String get discountAmount => 'Discount';

  @override
  String get taxAmount => 'Tax';

  @override
  String get transportCost => 'Transport Cost';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get netAmount => 'Net Amount';

  @override
  String get amountPaid => 'Amount Paid';

  @override
  String get pendingAmount => 'Pending Amount';

  @override
  String get paymentMethod => 'Payment Method';

  @override
  String get paymentMethodCash => 'Cash';

  @override
  String get paymentMethodBank => 'Bank Transfer';

  @override
  String get paymentMethodMobile => 'Mobile Banking';

  @override
  String get paymentMethodCheck => 'Check';

  @override
  String get referenceNumber => 'Reference Number';

  @override
  String get purchaseHistory => 'Purchase History';

  @override
  String get paymentStatus => 'Payment Status';

  @override
  String get paymentStatusFull => 'Fully Paid';

  @override
  String get paymentStatusPartial => 'Partially Paid';

  @override
  String get paymentStatusPending => 'Pending';

  @override
  String get remainingBalance => 'Remaining Balance';

  @override
  String get recordPayment => 'Record Payment';

  @override
  String get paymentRecorded => 'Payment recorded successfully';

  @override
  String get purchaseCreatedSuccess => 'Purchase created successfully';

  @override
  String get purchaseUpdatedSuccess => 'Purchase updated successfully';

  @override
  String get purchaseDeletedSuccess => 'Purchase deleted successfully';

  @override
  String get noPurchases => 'No purchases yet';

  @override
  String get noPayments => 'No payments recorded';

  @override
  String get selectProduct => 'Select Product';

  @override
  String get add => 'Add';
}
