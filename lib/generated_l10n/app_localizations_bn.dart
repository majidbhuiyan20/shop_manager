// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get appTitle => 'শপ ম্যানেজার';

  @override
  String get appDescription => 'পিওএস + ইনভেন্টরি + ইনভয়েস সিস্টেম';

  @override
  String get storeSetupTitle => 'স্টোর সেটআপ';

  @override
  String get storeSetupSubtitle => 'আপনার স্টোর তৈরি করুন';

  @override
  String get storeSetupDescription =>
      'আপনার দোকানের বিস্তারিত তথ্য প্রবেশ করুন';

  @override
  String get storeSetupInfo =>
      'এই তথ্য আপনার প্রতিটি invoice-এ স্বয়ংক্রিয়ভাবে দেখা যাবে।';

  @override
  String get storeName => 'স্টোরের নাম';

  @override
  String get storeNameHint => 'আপনার দোকানের নাম লিখুন';

  @override
  String get ownerName => 'মালিকের নাম';

  @override
  String get ownerNameHint => 'মালিকের নাম লিখুন';

  @override
  String get phoneNumber => 'ফোন নম্বর';

  @override
  String get phoneNumberHint => '০১X XXXX XXXX';

  @override
  String get address => 'ঠিকানা';

  @override
  String get addressHint => 'আপনার দোকানের সম্পূর্ণ ঠিকানা লিখুন';

  @override
  String get currency => 'মুদ্রা নির্বাচন করুন';

  @override
  String get taxRate => 'ট্যাক্স রেট (%) (ঐচ্ছিক)';

  @override
  String get taxRateHint => '০-১০০';

  @override
  String get currencyBDT => 'বাংলাদেশী টাকা (৳)';

  @override
  String get currencyUSD => 'আমেরিকান ডলার (\$)';

  @override
  String get currencyINR => 'ভারতীয় রুপি (₹)';

  @override
  String get currencyEUR => 'ইউরো (€)';

  @override
  String get currencyGBP => 'ব্রিটিশ পাউন্ড (£)';

  @override
  String get createStore => 'স্টোর তৈরি করুন';

  @override
  String get storeCreatedSuccess => 'স্টোর সফলভাবে সেটআপ হয়েছে!';

  @override
  String get error => 'ত্রুটি';

  @override
  String get categorySetup => 'ক্যাটাগরি সেটআপ';

  @override
  String get addCategory => 'ক্যাটাগরি যোগ করুন';

  @override
  String get categoryName => 'ক্যাটাগরির নাম';

  @override
  String get categoryNameHint => 'ক্যাটাগরির নাম লিখুন';

  @override
  String get description => 'বিবরণ';

  @override
  String get descriptionHint => 'বিবরণ লিখুন (ঐচ্ছিক)';

  @override
  String get defaultCategories => 'ডিফল্ট ক্যাটাগরি';

  @override
  String get unitSetup => 'ইউনিট সেটআপ';

  @override
  String get addUnit => 'ইউনিট যোগ করুন';

  @override
  String get addUnitDescription => 'আপনার পণ্যের জন্য পরিমাপ ইউনিট যুক্ত করুন';

  @override
  String get unitName => 'ইউনিটের নাম';

  @override
  String get unitNameHint => 'ইউনিটের নাম লিখুন';

  @override
  String get shortName => 'সংক্ষিপ্ত নাম';

  @override
  String get shortNameHint => 'উদাহরণ: কেজি, লিটার, মিটার';

  @override
  String get shortNameValidation => 'সংক্ষিপ্ত নাম ১-১০ অক্ষরের মধ্যে হতে হবে';

  @override
  String get defaultUnits => 'ডিফল্ট ইউনিট';

  @override
  String get noUnits => 'কোনো ইউনিট নেই';

  @override
  String get supplierSetup => 'সরবরাহকারী সেটআপ';

  @override
  String get addSupplier => 'সরবরাহকারী যোগ করুন';

  @override
  String get supplierName => 'সরবরাহকারীর নাম';

  @override
  String get supplierNameHint => 'সরবরাহকারীর নাম লিখুন';

  @override
  String get companyName => 'কোম্পানির নাম';

  @override
  String get companyNameHint => 'কোম্পানির নাম লিখুন';

  @override
  String get email => 'ইমেইল (ঐচ্ছিক)';

  @override
  String get emailHint => 'supplier@example.com';

  @override
  String get productCategories => 'পণ্য ক্যাটাগরি';

  @override
  String get setupComplete => 'সেটআপ সম্পন্ন';

  @override
  String get startUsing => 'ব্যবহার শুরু করুন';

  @override
  String get getStarted => 'শুরু করুন';

  @override
  String get delete => 'মুছুন';

  @override
  String get edit => 'সম্পাদনা করুন';

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get submit => 'জমা দিন';

  @override
  String get save => 'সংরক্ষণ করুন';

  @override
  String get close => 'বন্ধ করুন';

  @override
  String get yes => 'হ্যাঁ';

  @override
  String get no => 'না';

  @override
  String get confirm => 'নিশ্চিত করুন';

  @override
  String get confirmDelete => 'আপনি কি এই আইটেমটি মুছতে চান?';

  @override
  String get validationRequired => 'এই ফিল্ডটি প্রয়োজনীয়';

  @override
  String validationMinLength(int count) {
    return 'সর্বনিম্ন $count অক্ষর প্রয়োজন';
  }

  @override
  String get validationInvalidPhone =>
      'অনুগ্রহ করে একটি বৈধ ফোন নম্বর প্রবেশ করুন';

  @override
  String get validationInvalidEmail =>
      'অনুগ্রহ করে একটি বৈধ ইমেইল ঠিকানা প্রবেশ করুন';

  @override
  String get validationInvalidNumber =>
      'অনুগ্রহ করে একটি বৈধ সংখ্যা প্রবেশ করুন';

  @override
  String get validationTaxRange => 'ট্যাক্স রেট ০-১০০ এর মধ্যে হতে হবে';

  @override
  String get productSetup => 'পণ্য ব্যবস্থাপনা';

  @override
  String get addProduct => 'পণ্য যোগ করুন';

  @override
  String get productName => 'পণ্যের নাম';

  @override
  String get productNameHint => 'পণ্যের নাম লিখুন';

  @override
  String get barcode => 'বারকোড';

  @override
  String get barcodeHint => 'বারকোড স্ক্যান করুন বা লিখুন';

  @override
  String get scanBarcode => 'বারকোড স্ক্যান করুন';

  @override
  String get purchasePrice => 'ক্রয় মূল্য';

  @override
  String get purchasePriceHint => 'প্রতি ইউনিট খরচ';

  @override
  String get sellingPrice => 'বিক্রয় মূল্য';

  @override
  String get sellingPriceHint => 'প্রতি ইউনিট খুচরা মূল্য';

  @override
  String get minimumSellingPrice => 'সর্বনিম্ন বিক্রয় মূল্য';

  @override
  String get minimumSellingPriceHint => 'এর চেয়ে কম দামে বেচা যাবে না';

  @override
  String get openingStock => 'প্রাথমিক মজুদ';

  @override
  String get openingStockHint => 'বর্তমান পরিমাণ';

  @override
  String get minimumStockAlert => 'সর্বনিম্ন মজুদ সতর্কতা';

  @override
  String get minimumStockAlertHint => 'মজুদ এই পরিমাণে পৌঁছলে সতর্ক করবে';

  @override
  String get selectSupplier => 'সরবরাহকারী বেছে নিন';

  @override
  String get selectCategory => 'ক্যাটাগরি বেছে নিন';

  @override
  String get selectUnit => 'ইউনিট বেছে নিন';

  @override
  String get productImage => 'পণ্যের ছবি';

  @override
  String get uploadImage => 'ছবি আপলোড করুন';

  @override
  String get noImageSelected => 'কোন ছবি নির্বাচিত নেই';

  @override
  String get profitPerUnit => 'প্রতি ইউনিট লাভ';

  @override
  String get profitMargin => 'লাভের মার্জিন';

  @override
  String get stockStatus => 'মজুদের অবস্থা';

  @override
  String get lowStock => 'কম মজুদ';

  @override
  String get outOfStock => 'মজুদে নেই';

  @override
  String get stockOk => 'মজুদে আছে';

  @override
  String get searchProduct => 'পণ্য খুঁজুন';

  @override
  String get filterByCategory => 'ক্যাটাগরি দিয়ে ফিল্টার করুন';

  @override
  String get filterLowStock => 'কম মজুদের পণ্য';

  @override
  String get filterOutOfStock => 'মজুদে নেই এমন পণ্য';

  @override
  String get totalProducts => 'মোট পণ্য';

  @override
  String get activeProducts => 'সক্রিয় পণ্য';

  @override
  String get allProducts => 'সকল পণ্য';

  @override
  String get stockAdjustment => 'মজুদ সমন্বয়';

  @override
  String get adjustStock => 'মজুদ সমন্বয় করুন';

  @override
  String get currentStock => 'বর্তমান মজুদ';

  @override
  String get actualStock => 'প্রকৃত মজুদ';

  @override
  String get adjustmentReason => 'সমন্বয়ের কারণ';

  @override
  String get reasonDamage => 'ক্ষতিগ্রস্ত';

  @override
  String get reasonTheft => 'চুরি/ক্ষতি';

  @override
  String get reasonCountingError => 'গণনার ত্রুটি';

  @override
  String get reasonReturned => 'গ্রাহক দ্বারা ফেরত';

  @override
  String get reasonOther => 'অন্যান্য';

  @override
  String get adjustmentNotes => 'নোট (ঐচ্ছিক)';

  @override
  String get stockHistory => 'মজুদ ইতিহাস';

  @override
  String get adjustedBy => 'দ্বারা সমন্বয়';

  @override
  String get noHistory => 'কোন সমন্বয় ইতিহাস নেই';

  @override
  String get adjustmentApplied => 'মজুদ সমন্বয় প্রয়োগ করা হয়েছে';

  @override
  String get profitCalculator => 'লাভ ক্যালকুলেটর';

  @override
  String get totalValue => 'মোট মজুদ মূল্য';

  @override
  String get totalProfit => 'মোট সম্ভাব্য লাভ';

  @override
  String get noProducts => 'এখনও কোনো পণ্য নেই';

  @override
  String get productCreatedSuccess => 'পণ্য সফলভাবে তৈরি করা হয়েছে';

  @override
  String get productUpdatedSuccess => 'পণ্য সফলভাবে আপডেট করা হয়েছে';

  @override
  String get productDeletedSuccess => 'পণ্য সফলভাবে মুছে ফেলা হয়েছে';

  @override
  String get stockAdjustedSuccess => 'স্টক সফলভাবে সামঞ্জস্য করা হয়েছে';

  @override
  String get purchaseManagement => 'মাল ক্রয় ব্যবস্থাপনা';

  @override
  String get purchaseEntry => 'মাল ক্রয় এন্ট্রি';

  @override
  String get supplierPayment => 'সরবরাহকারী পেমেন্ট';

  @override
  String get invoiceNumber => 'ইনভয়েস নম্বর';

  @override
  String get purchaseDate => 'ক্রয়ের তারিখ';

  @override
  String get addPurchaseItem => 'আইটেম যুক্ত করুন';

  @override
  String get purchaseItems => 'ক্রয় আইটেম';

  @override
  String get quantity => 'পরিমাণ';

  @override
  String get unitPrice => 'প্রতি ইউনিট দাম';

  @override
  String get totalPrice => 'মোট দাম';

  @override
  String get discountAmount => 'ছাড়';

  @override
  String get taxAmount => 'ট্যাক্স';

  @override
  String get transportCost => 'পরিবহন খরচ';

  @override
  String get subtotal => 'মোট';

  @override
  String get netAmount => 'নেট পরিমাণ';

  @override
  String get amountPaid => 'প্রদত্ত পরিমাণ';

  @override
  String get pendingAmount => 'বাকি পরিমাণ';

  @override
  String get paymentMethod => 'পেমেন্ট পদ্ধতি';

  @override
  String get paymentMethodCash => 'নগদ';

  @override
  String get paymentMethodBank => 'ব্যাংক ট্রান্সফার';

  @override
  String get paymentMethodMobile => 'মোবাইল ব্যাংকিং';

  @override
  String get paymentMethodCheck => 'চেক';

  @override
  String get referenceNumber => 'রেফারেন্স নম্বর';

  @override
  String get purchaseHistory => 'ক্রয়ের ইতিহাস';

  @override
  String get paymentStatus => 'পেমেন্ট স্থিতি';

  @override
  String get paymentStatusFull => 'সম্পূর্ণ পেমেন্ট';

  @override
  String get paymentStatusPartial => 'আংশিক পেমেন্ট';

  @override
  String get paymentStatusPending => 'অপেক্ষমাণ';

  @override
  String get remainingBalance => 'বাকি ব্যালেন্স';

  @override
  String get recordPayment => 'পেমেন্ট রেকর্ড করুন';

  @override
  String get paymentRecorded => 'পেমেন্ট সফলভাবে রেকর্ড করা হয়েছে';

  @override
  String get purchaseCreatedSuccess => 'ক্রয় সফলভাবে তৈরি করা হয়েছে';

  @override
  String get purchaseUpdatedSuccess => 'ক্রয় সফলভাবে আপডেট করা হয়েছে';

  @override
  String get purchaseDeletedSuccess => 'ক্রয় সফলভাবে মুছে ফেলা হয়েছে';

  @override
  String get noPurchases => 'এখনও কোনো ক্রয় নেই';

  @override
  String get noPayments => 'কোনো পেমেন্ট রেকর্ড করা হয়নি';

  @override
  String get selectProduct => 'পণ্য নির্বাচন করুন';

  @override
  String get add => 'যোগ করুন';
}
