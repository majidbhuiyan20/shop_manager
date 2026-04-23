// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'مدير المتجر';

  @override
  String get appDescription => 'نظام نقاط البيع + المخزون + الفاتورة';

  @override
  String get storeSetupTitle => 'إعداد المتجر';

  @override
  String get storeSetupSubtitle => 'إنشاء متجرك';

  @override
  String get storeSetupDescription => 'أدخل تفاصيل متجرك';

  @override
  String get storeSetupInfo => 'ستظهر هذه المعلومات تلقائياً على كل فاتورة.';

  @override
  String get storeName => 'اسم المتجر';

  @override
  String get storeNameHint => 'أدخل اسم متجرك';

  @override
  String get ownerName => 'اسم المالك';

  @override
  String get ownerNameHint => 'أدخل اسم المالك';

  @override
  String get phoneNumber => 'رقم الهاتف';

  @override
  String get phoneNumberHint => '+966 XX XXX XXXX';

  @override
  String get address => 'العنوان';

  @override
  String get addressHint => 'أدخل عنوان المتجر الكامل';

  @override
  String get currency => 'اختر العملة';

  @override
  String get taxRate => 'معدل الضريبة (%) (اختياري)';

  @override
  String get taxRateHint => '0-100';

  @override
  String get currencyBDT => 'تاكا بنغلاديشي (৳)';

  @override
  String get currencyUSD => 'دولار أمريكي (\$)';

  @override
  String get currencyINR => 'روبية هندية (₹)';

  @override
  String get currencyEUR => 'يورو (€)';

  @override
  String get currencyGBP => 'جنيه إسترليني (£)';

  @override
  String get createStore => 'إنشاء المتجر';

  @override
  String get storeCreatedSuccess => 'تم إنشاء المتجر بنجاح!';

  @override
  String get error => 'خطأ';

  @override
  String get categorySetup => 'إعداد الفئة';

  @override
  String get addCategory => 'إضافة فئة';

  @override
  String get categoryName => 'اسم الفئة';

  @override
  String get categoryNameHint => 'أدخل اسم الفئة';

  @override
  String get description => 'الوصف';

  @override
  String get descriptionHint => 'أدخل الوصف (اختياري)';

  @override
  String get defaultCategories => 'الفئات الافتراضية';

  @override
  String get unitSetup => 'إعداد الوحدة';

  @override
  String get addUnit => 'إضافة وحدة';

  @override
  String get addUnitDescription => 'أضف وحدات القياس لمنتجاتك';

  @override
  String get unitName => 'اسم الوحدة';

  @override
  String get unitNameHint => 'أدخل اسم الوحدة';

  @override
  String get shortName => 'الاسم المختصر';

  @override
  String get shortNameHint => 'مثال: كغ، لتر، متر';

  @override
  String get shortNameValidation =>
      'يجب أن يكون الاسم المختصر من 1 إلى 10 أحرف';

  @override
  String get defaultUnits => 'الوحدات الافتراضية';

  @override
  String get noUnits => 'لا توجد وحدات';

  @override
  String get supplierSetup => 'إعداد المورد';

  @override
  String get addSupplier => 'إضافة مورد';

  @override
  String get supplierName => 'اسم المورد';

  @override
  String get supplierNameHint => 'أدخل اسم المورد';

  @override
  String get companyName => 'اسم الشركة';

  @override
  String get companyNameHint => 'أدخل اسم الشركة';

  @override
  String get email => 'البريد الإلكتروني (اختياري)';

  @override
  String get emailHint => 'supplier@example.com';

  @override
  String get productCategories => 'فئات المنتجات';

  @override
  String get setupComplete => 'انتهى الإعداد';

  @override
  String get startUsing => 'ابدأ الاستخدام';

  @override
  String get getStarted => 'ابدأ';

  @override
  String get delete => 'حذف';

  @override
  String get edit => 'تحرير';

  @override
  String get cancel => 'إلغاء';

  @override
  String get submit => 'إرسال';

  @override
  String get save => 'حفظ';

  @override
  String get close => 'إغلاق';

  @override
  String get yes => 'نعم';

  @override
  String get no => 'لا';

  @override
  String get confirm => 'تأكيد';

  @override
  String get confirmDelete => 'هل تريد بالتأكيد حذف هذا العنصر؟';

  @override
  String get validationRequired => 'هذا الحقل مطلوب';

  @override
  String validationMinLength(int count) {
    return 'المتطلب الحد الأدنى $count أحرف';
  }

  @override
  String get validationInvalidPhone => 'يرجى إدخال رقم هاتف صحيح';

  @override
  String get validationInvalidEmail => 'يرجى إدخال عنوان بريد إلكتروني صحيح';

  @override
  String get validationInvalidNumber => 'يرجى إدخال رقم صحيح';

  @override
  String get validationTaxRange => 'يجب أن يكون معدل الضريبة بين 0-100';

  @override
  String get productSetup => 'إدارة المنتجات';

  @override
  String get addProduct => 'إضافة منتج';

  @override
  String get productName => 'اسم المنتج';

  @override
  String get productNameHint => 'أدخل اسم المنتج';

  @override
  String get barcode => 'الرمز الشريطي';

  @override
  String get barcodeHint => 'امسح ضوئياً أو أدخل الرمز الشريطي';

  @override
  String get scanBarcode => 'امسح الرمز الشريطي';

  @override
  String get purchasePrice => 'سعر الشراء';

  @override
  String get purchasePriceHint => 'تكلفة الوحدة';

  @override
  String get sellingPrice => 'سعر البيع';

  @override
  String get sellingPriceHint => 'سعر البيع بالتجزئة';

  @override
  String get minimumSellingPrice => 'الحد الأدنى لسعر البيع';

  @override
  String get minimumSellingPriceHint => 'لن يتم بيع أقل من هذا السعر';

  @override
  String get openingStock => 'المخزون الأولي';

  @override
  String get openingStockHint => 'الكمية الحالية';

  @override
  String get minimumStockAlert => 'تنبيه المخزون الأدنى';

  @override
  String get minimumStockAlertHint => 'تنبيه عند الوصول إلى المخزون';

  @override
  String get selectSupplier => 'اختر المورد';

  @override
  String get selectCategory => 'اختر الفئة';

  @override
  String get selectUnit => 'اختر الوحدة';

  @override
  String get productImage => 'صورة المنتج';

  @override
  String get uploadImage => 'تحميل الصورة';

  @override
  String get noImageSelected => 'لم تتم تحديد صورة';

  @override
  String get profitPerUnit => 'الربح لكل وحدة';

  @override
  String get profitMargin => 'هامش الربح';

  @override
  String get stockStatus => 'حالة المخزون';

  @override
  String get lowStock => 'مخزون منخفض';

  @override
  String get outOfStock => 'غير متوفر';

  @override
  String get stockOk => 'متوفر';

  @override
  String get searchProduct => 'البحث عن منتج';

  @override
  String get filterByCategory => 'تصفية حسب الفئة';

  @override
  String get filterLowStock => 'منتجات المخزون المنخفض';

  @override
  String get filterOutOfStock => 'المنتجات غير المتوفرة';

  @override
  String get totalProducts => 'إجمالي المنتجات';

  @override
  String get activeProducts => 'المنتجات النشطة';

  @override
  String get allProducts => 'جميع المنتجات';

  @override
  String get stockAdjustment => 'تعديل المخزون';

  @override
  String get adjustStock => 'تعديل المخزون';

  @override
  String get currentStock => 'المخزون الحالي';

  @override
  String get actualStock => 'المخزون الفعلي';

  @override
  String get adjustmentReason => 'سبب التعديل';

  @override
  String get reasonDamage => 'تالف';

  @override
  String get reasonTheft => 'سرقة/خسارة';

  @override
  String get reasonCountingError => 'خطأ في العد';

  @override
  String get reasonReturned => 'مرتجع من العميل';

  @override
  String get reasonOther => 'آخر';

  @override
  String get adjustmentNotes => 'ملاحظات (اختياري)';

  @override
  String get stockHistory => 'سجل المخزون';

  @override
  String get adjustedBy => 'عدله';

  @override
  String get noHistory => 'لا يوجد سجل تعديل';

  @override
  String get adjustmentApplied => 'تم تطبيق تعديل المخزون';

  @override
  String get profitCalculator => 'حاسبة الأرباح';

  @override
  String get totalValue => 'إجمالي قيمة المخزون';

  @override
  String get totalProfit => 'إجمالي الربح المحتمل';

  @override
  String get noProducts => 'لا توجد منتجات بعد';

  @override
  String get productCreatedSuccess => 'تم إنشاء المنتج بنجاح';

  @override
  String get productUpdatedSuccess => 'تم تحديث المنتج بنجاح';

  @override
  String get productDeletedSuccess => 'تم حذف المنتج بنجاح';

  @override
  String get stockAdjustedSuccess => 'تم تعديل المخزون بنجاح';

  @override
  String get purchaseManagement => 'إدارة المشتريات';

  @override
  String get purchaseEntry => 'إدخال المشترية';

  @override
  String get supplierPayment => 'دفع الموردين';

  @override
  String get invoiceNumber => 'رقم الفاتورة';

  @override
  String get purchaseDate => 'تاريخ الشراء';

  @override
  String get addPurchaseItem => 'إضافة عنصر';

  @override
  String get purchaseItems => 'عناصر الشراء';

  @override
  String get quantity => 'الكمية';

  @override
  String get unitPrice => 'سعر الوحدة';

  @override
  String get totalPrice => 'السعر الإجمالي';

  @override
  String get discountAmount => 'الخصم';

  @override
  String get taxAmount => 'الضريبة';

  @override
  String get transportCost => 'تكلفة النقل';

  @override
  String get subtotal => 'المجموع الفرعي';

  @override
  String get netAmount => 'المبلغ الصافي';

  @override
  String get amountPaid => 'المبلغ المدفوع';

  @override
  String get pendingAmount => 'المبلغ المعلق';

  @override
  String get paymentMethod => 'طريقة الدفع';

  @override
  String get paymentMethodCash => 'نقد';

  @override
  String get paymentMethodBank => 'تحويل بنكي';

  @override
  String get paymentMethodMobile => 'الخدمات المصرفية عبر الهاتف المحمول';

  @override
  String get paymentMethodCheck => 'الشيك';

  @override
  String get referenceNumber => 'رقم المرجع';

  @override
  String get purchaseHistory => 'سجل المشتريات';

  @override
  String get paymentStatus => 'حالة الدفع';

  @override
  String get paymentStatusFull => 'مدفوع بالكامل';

  @override
  String get paymentStatusPartial => 'مدفوع جزئيًا';

  @override
  String get paymentStatusPending => 'قيد الانتظار';

  @override
  String get remainingBalance => 'الرصيد المتبقي';

  @override
  String get recordPayment => 'تسجيل الدفع';

  @override
  String get paymentRecorded => 'تم تسجيل الدفع بنجاح';

  @override
  String get purchaseCreatedSuccess => 'تم إنشاء المشترية بنجاح';

  @override
  String get purchaseUpdatedSuccess => 'تم تحديث المشترية بنجاح';

  @override
  String get purchaseDeletedSuccess => 'تم حذف المشترية بنجاح';

  @override
  String get noPurchases => 'لا توجد مشتريات بعد';

  @override
  String get noPayments => 'لم يتم تسجيل أي دفعات';

  @override
  String get selectProduct => 'اختر منتج';

  @override
  String get add => 'إضافة';
}
