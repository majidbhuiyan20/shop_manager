// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get appTitle => 'شاپ مینیجر';

  @override
  String get appDescription => 'پی او ایس + انوینٹری + انوائس سسٹم';

  @override
  String get storeSetupTitle => 'دکان کی ترتیب';

  @override
  String get storeSetupSubtitle => 'اپنی دکان بنائیں';

  @override
  String get storeSetupDescription => 'اپنی دکان کی تفصیلات درج کریں';

  @override
  String get storeSetupInfo =>
      'یہ معلومات خودکار طور پر ہر انوائس پر ظاہر ہوگی۔';

  @override
  String get storeName => 'دکان کا نام';

  @override
  String get storeNameHint => 'اپنی دکان کا نام درج کریں';

  @override
  String get ownerName => 'مالک کا نام';

  @override
  String get ownerNameHint => 'مالک کا نام درج کریں';

  @override
  String get phoneNumber => 'فون نمبر';

  @override
  String get phoneNumberHint => '03XX XXX XXXX';

  @override
  String get address => 'پتہ';

  @override
  String get addressHint => 'اپنی دکان کا مکمل پتہ درج کریں';

  @override
  String get currency => 'کرنسی منتخب کریں';

  @override
  String get taxRate => 'ٹیکس کی شرح (%) (اختیاری)';

  @override
  String get taxRateHint => '0-100';

  @override
  String get currencyBDT => 'بنگلہ دیشی ٹاکہ (৳)';

  @override
  String get currencyUSD => 'امریکی ڈالر (\$)';

  @override
  String get currencyINR => 'بھارتی روپیہ (₹)';

  @override
  String get currencyEUR => 'یورو (€)';

  @override
  String get currencyGBP => 'برطانوی پاؤنڈ (£)';

  @override
  String get createStore => 'دکان بنائیں';

  @override
  String get storeCreatedSuccess => 'دکان کامیابی سے بن گئی!';

  @override
  String get error => 'خرابی';

  @override
  String get categorySetup => 'زمرہ کی ترتیب';

  @override
  String get addCategory => 'زمرہ شامل کریں';

  @override
  String get categoryName => 'زمرہ کا نام';

  @override
  String get categoryNameHint => 'زمرہ کا نام درج کریں';

  @override
  String get description => 'تفصیل';

  @override
  String get descriptionHint => 'تفصیل درج کریں (اختیاری)';

  @override
  String get defaultCategories => 'ڈیفالٹ زمرہ';

  @override
  String get unitSetup => 'یونٹ کی ترتیب';

  @override
  String get addUnit => 'یونٹ شامل کریں';

  @override
  String get addUnitDescription =>
      'اپنی مصنوعات کے لیے پیمائش کی اکائیاں شامل کریں';

  @override
  String get unitName => 'یونٹ کا نام';

  @override
  String get unitNameHint => 'یونٹ کا نام درج کریں';

  @override
  String get shortName => 'مختصر نام';

  @override
  String get shortNameHint => 'مثال: کلوگرام، لیٹر، میٹر';

  @override
  String get shortNameValidation => 'مختصر نام 1-10 حروف کے درمیان ہونا چاہیے';

  @override
  String get defaultUnits => 'ڈیفالٹ یونٹ';

  @override
  String get noUnits => 'کوئی یونٹ نہیں';

  @override
  String get supplierSetup => 'سپلائی کار کی ترتیب';

  @override
  String get addSupplier => 'سپلائی کار شامل کریں';

  @override
  String get supplierName => 'سپلائی کار کا نام';

  @override
  String get supplierNameHint => 'سپلائی کار کا نام درج کریں';

  @override
  String get companyName => 'کمپنی کا نام';

  @override
  String get companyNameHint => 'کمپنی کا نام درج کریں';

  @override
  String get email => 'ای میل (اختیاری)';

  @override
  String get emailHint => 'supplier@example.com';

  @override
  String get productCategories => 'پروڈکٹ زمرہ';

  @override
  String get setupComplete => 'ترتیب مکمل';

  @override
  String get startUsing => 'استعمال شروع کریں';

  @override
  String get getStarted => 'شروع کریں';

  @override
  String get delete => 'حذف کریں';

  @override
  String get edit => 'ترمیم کریں';

  @override
  String get cancel => 'منسوخ کریں';

  @override
  String get submit => 'جمع کریں';

  @override
  String get save => 'محفوظ کریں';

  @override
  String get close => 'بند کریں';

  @override
  String get yes => 'ہاں';

  @override
  String get no => 'نہیں';

  @override
  String get confirm => 'تصدیق کریں';

  @override
  String get confirmDelete => 'کیا آپ یقیناً اس چیز کو حذف کرنا چاہتے ہیں؟';

  @override
  String get validationRequired => 'یہ فیلڈ ضروری ہے';

  @override
  String validationMinLength(int count) {
    return 'کم از کم $count حروف درکار ہیں';
  }

  @override
  String get validationInvalidPhone => 'براہ کرم ایک درست فون نمبر درج کریں';

  @override
  String get validationInvalidEmail =>
      'براہ کرم ایک درست ای میل ایڈریس درج کریں';

  @override
  String get validationInvalidNumber => 'براہ کرم ایک درست نمبر درج کریں';

  @override
  String get validationTaxRange => 'ٹیکس کی شرح 0-100 کے درمیان ہونی چاہیے';

  @override
  String get productSetup => 'مصنوعات کا نظام';

  @override
  String get addProduct => 'مصنوع شامل کریں';

  @override
  String get productName => 'مصنوع کا نام';

  @override
  String get productNameHint => 'مصنوع کا نام درج کریں';

  @override
  String get barcode => 'بارکوڈ';

  @override
  String get barcodeHint => 'بارکوڈ اسکین کریں یا درج کریں';

  @override
  String get scanBarcode => 'بارکوڈ اسکین کریں';

  @override
  String get purchasePrice => 'خریداری کی قیمت';

  @override
  String get purchasePriceHint => 'فی یونٹ لاگت';

  @override
  String get sellingPrice => 'فروخت کی قیمت';

  @override
  String get sellingPriceHint => 'فی یونٹ پھٹکری قیمت';

  @override
  String get minimumSellingPrice => 'کم از کم فروخت کی قیمت';

  @override
  String get minimumSellingPriceHint => 'اس سے کم قیمت پر نہ بیچیں';

  @override
  String get openingStock => 'ابتدائی اسٹاک';

  @override
  String get openingStockHint => 'موجودہ مقدار';

  @override
  String get minimumStockAlert => 'کم از کم اسٹاک انتباہ';

  @override
  String get minimumStockAlertHint => 'اسٹاک اس تک پہنچ جائے تو انتباہ دیں';

  @override
  String get selectSupplier => 'سپلائی کار منتخب کریں';

  @override
  String get selectCategory => 'زمرہ منتخب کریں';

  @override
  String get selectUnit => 'یونٹ منتخب کریں';

  @override
  String get productImage => 'مصنوع کی تصویر';

  @override
  String get uploadImage => 'تصویر اپ لوڈ کریں';

  @override
  String get noImageSelected => 'کوئی تصویر منتخب نہیں';

  @override
  String get profitPerUnit => 'فی یونٹ منافع';

  @override
  String get profitMargin => 'منافع کا مارجن';

  @override
  String get stockStatus => 'اسٹاک کی حالت';

  @override
  String get lowStock => 'کم اسٹاک';

  @override
  String get outOfStock => 'اسٹاک میں نہیں';

  @override
  String get stockOk => 'اسٹاک میں ہے';

  @override
  String get searchProduct => 'مصنوع تلاش کریں';

  @override
  String get filterByCategory => 'زمرہ کے لحاظ سے فلٹر کریں';

  @override
  String get filterLowStock => 'کم اسٹاک کی مصنوعات';

  @override
  String get filterOutOfStock => 'اسٹاک میں نہ ہونے والی مصنوعات';

  @override
  String get totalProducts => 'کل مصنوعات';

  @override
  String get activeProducts => 'فعال مصنوعات';

  @override
  String get allProducts => 'تمام مصنوعات';

  @override
  String get stockAdjustment => 'اسٹاک میں ترمیم';

  @override
  String get adjustStock => 'اسٹاک میں ترمیم کریں';

  @override
  String get currentStock => 'موجودہ اسٹاک';

  @override
  String get actualStock => 'حقیقی اسٹاک';

  @override
  String get adjustmentReason => 'ترمیم کی وجہ';

  @override
  String get reasonDamage => 'خراب';

  @override
  String get reasonTheft => 'چوری/نقصان';

  @override
  String get reasonCountingError => 'گنتی میں غلطی';

  @override
  String get reasonReturned => 'صارف کی طرف سے واپسی';

  @override
  String get reasonOther => 'دوسری';

  @override
  String get adjustmentNotes => 'نوٹس (اختیاری)';

  @override
  String get stockHistory => 'اسٹاک کی تاریخ';

  @override
  String get adjustedBy => 'کے ذریعے ترمیم';

  @override
  String get noHistory => 'کوئی ترمیم کی تاریخ نہیں';

  @override
  String get adjustmentApplied => 'اسٹاک میں ترمیم لاگو کی گئی';

  @override
  String get profitCalculator => 'منافع کا کیلکولیٹر';

  @override
  String get totalValue => 'کل اسٹاک کی قیمت';

  @override
  String get totalProfit => 'کل ممکنہ منافع';

  @override
  String get noProducts => 'ابھی کوئی مصنوعات نہیں';

  @override
  String get productCreatedSuccess => 'مصنوع کامیابی سے شامل کی گئی';

  @override
  String get productUpdatedSuccess => 'مصنوع کامیابی سے اپڈیٹ ہوئی';

  @override
  String get productDeletedSuccess => 'مصنوع کامیابی سے حذف ہوگئی';

  @override
  String get stockAdjustedSuccess => 'اسٹاک کامیابی سے ترمیم ہوگیا';

  @override
  String get purchaseManagement => 'خریداری کی تدوین';

  @override
  String get purchaseEntry => 'خریداری کی اندراج';

  @override
  String get supplierPayment => 'سپلائی کار کی ادائیگی';

  @override
  String get invoiceNumber => 'انوائس نمبر';

  @override
  String get purchaseDate => 'خریداری کی تاریخ';

  @override
  String get addPurchaseItem => 'شے شامل کریں';

  @override
  String get purchaseItems => 'خریداری کی اشیاء';

  @override
  String get quantity => 'مقدار';

  @override
  String get unitPrice => 'ایک کی قیمت';

  @override
  String get totalPrice => 'کل قیمت';

  @override
  String get discountAmount => 'رعایت';

  @override
  String get taxAmount => 'ٹیکس';

  @override
  String get transportCost => 'ڈھونے کی لاگت';

  @override
  String get subtotal => 'کل';

  @override
  String get netAmount => 'خالص رقم';

  @override
  String get amountPaid => 'ادا کی گئی رقم';

  @override
  String get pendingAmount => 'زیر التوا رقم';

  @override
  String get paymentMethod => 'ادائیگی کا طریقہ';

  @override
  String get paymentMethodCash => 'نقد';

  @override
  String get paymentMethodBank => 'بینک ٹرانسفر';

  @override
  String get paymentMethodMobile => 'موبائل بینکنگ';

  @override
  String get paymentMethodCheck => 'چیک';

  @override
  String get referenceNumber => 'حوالہ نمبر';

  @override
  String get purchaseHistory => 'خریداری کی تاریخ';

  @override
  String get paymentStatus => 'ادائیگی کی حالت';

  @override
  String get paymentStatusFull => 'مکمل ادائیگی';

  @override
  String get paymentStatusPartial => 'جزوی ادائیگی';

  @override
  String get paymentStatusPending => 'زیر التوا';

  @override
  String get remainingBalance => 'باقی بقایا';

  @override
  String get recordPayment => 'ادائیگی ریکارڈ کریں';

  @override
  String get paymentRecorded => 'ادائیگی کامیابی سے ریکارڈ کی گئی';

  @override
  String get purchaseCreatedSuccess => 'خریداری کامیابی سے بنائی گئی';

  @override
  String get purchaseUpdatedSuccess => 'خریداری کامیابی سے اپ ڈیٹ کی گئی';

  @override
  String get purchaseDeletedSuccess => 'خریداری کامیابی سے حذف ہوگئی';

  @override
  String get noPurchases => 'ابھی کوئی خریداری نہیں';

  @override
  String get noPayments => 'کوئی ادائیگی ریکارڈ نہیں کی گئی';

  @override
  String get selectProduct => 'پروڈکٹ منتخب کریں';

  @override
  String get add => 'شامل کریں';
}
