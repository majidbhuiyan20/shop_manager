# 🌍 LOCALIZATION GUIDE

এই গাইডটি আপনাকে App এ localization setup এবং ব্যবহার করতে সাহায্য করবে।

## ✨ সমর্থিত ভাষা

| ভাষা | কোড | রাষ্ট্র |
|------|------|--------|
| English | `en` | International |
| বাংলা (Bengali) | `bn` | Bangladesh |
| العربية (Arabic) | `ar` | Middle East |
| اردو (Urdu) | `ur` | Pakistan |

## 🔧 Language স্বিচ করার উপায়

### Method 1: main.dart এ Locale পরিবর্তন করুন

**File:** `lib/main.dart` (Line ~32)

```dart
return MaterialApp(
  title: 'Shop Manager - POS & Inventory',
  theme: AppTheme.lightTheme,
  locale: const Locale('en'), // ← এটি পরিবর্তন করুন
  // locale: const Locale('bn'), // Bengali এর জন্য
  // locale: const Locale('ar'), // Arabic এর জন্য
  // locale: const Locale('ur'), // Urdu এর জন্য
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: store == null ? const StoreSetupScreen() : const SplashScreen(),
  debugShowCheckedModeBanner: false,
);
```

### Method 2: Runtime এ Language স্বিচ করুন (Advanced)

Language switcher provider তৈরি করুন:

```dart
// lib/presentation/providers/locale_providers.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final currentLocaleProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier(const Locale('en'));
});

class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier(super.state);

  void setLocale(String languageCode) {
    state = Locale(languageCode);
  }
}
```

## 📝 ARB ফাইল (Translation Files)

সমস্ত translation ARB format এ সংরক্ষিত:

```
lib/l10n/
├── app_en.arb    (English)
├── app_bn.arb    (Bengali)
├── app_ar.arb    (Arabic)
└── app_ur.arb    (Urdu)
```

### ARB ফাইল Structure

```json
{
  "@@locale": "en",
  "appTitle": "Shop Manager",
  "storeName": "Store Name",
  "phoneNumber": "Phone Number",
  "validationMinLength": "Minimum {count} characters required",
  "@validationMinLength": {
    "placeholders": {
      "count": {
        "type": "int"
      }
    }
  }
}
```

## 🔄 Localization Generate করুন

যখন ARB ফাইল পরিবর্তন করেন, তখন localization files regenerate করুন:

```bash
flutter pub get
```

এটি `lib/generated_l10n/` এ নতুন files তৈরি করবে।

## 💻 Code এ Localization ব্যবহার করুন

### Simple String

```dart
import 'package:shop_manager/generated_l10n/app_localizations.dart';

final l10n = AppLocalizations.of(context);

Text(l10n.appTitle)  // "Shop Manager"
Text(l10n.storeName) // "Store Name"
```

### Plural/Parameters সহ

```dart
final l10n = AppLocalizations.of(context);

// Parameter সহ message
Text(l10n.validationMinLength(5)) // "Minimum 5 characters required"
```

### সমস্ত Available Strings

```dart
final l10n = AppLocalizations.of(context);

// UI Labels
l10n.appTitle              // App নাম
l10n.storeName             // স্টোর নাম field
l10n.ownerName             // মালিক নাম field
l10n.phoneNumber           // ফোন নম্বর field
l10n.address               // ঠিকানা field
l10n.currency              // মুদ্রা selection
l10n.taxRate               // ট্যাক্স রেট field

// Currency Labels
l10n.currencyBDT           // "Bangladeshi Taka (৳)"
l10n.currencyUSD           // "US Dollar ($)"
l10n.currencyINR           // "Indian Rupee (₹)"
l10n.currencyEUR           // "Euro (€)"
l10n.currencyGBP           // "British Pound (£)"

// Actions
l10n.createStore           // "Create Store" button
l10n.addCategory           // "Add Category" button
l10n.addUnit               // "Add Unit" button
l10n.addSupplier           // "Add Supplier" button

// Messages
l10n.storeCreatedSuccess   // Success message
l10n.storeSetupInfo        // Info card text

// Validation
l10n.validationRequired            // "This field is required"
l10n.validationMinLength(count)    // "Minimum {count} characters required"
l10n.validationInvalidPhone        // "Please enter a valid phone"
l10n.validationInvalidEmail        // "Please enter a valid email"
l10n.validationInvalidNumber       // "Please enter a valid number"
l10n.validationTaxRange            // "Tax rate must be 0-100"
```

## 🎯 Currency Localization

Currency dropdown এ localized labels দেখান:

```dart
String _getCurrencyLabel(String code) {
  final l10n = AppLocalizations.of(context);
  switch (code) {
    case 'BDT':
      return l10n.currencyBDT;
    case 'USD':
      return l10n.currencyUSD;
    case 'INR':
      return l10n.currencyINR;
    case 'EUR':
      return l10n.currencyEUR;
    case 'GBP':
      return l10n.currencyGBP;
    default:
      return code;
  }
}
```

## 📱 Device Locale এর উপর ভিত্তি করে

Device এর system language যদি supported হয়, তাহলে automatically ব্যবহার করবে:

```dart
locale: null, // Device locale automatically use করবে
supportedLocales: AppLocalizations.supportedLocales,
```

## 🆕 নতুন Language যোগ করুন

### Step 1: নতুন ARB ফাইল তৈরি করুন

`lib/l10n/app_fr.arb` (French example):

```json
{
  "@@locale": "fr",
  "appTitle": "Gestionnaire de Magasin",
  "storeName": "Nom du Magasin",
  ...
}
```

### Step 2: Regenerate করুন

```bash
flutter pub get
```

### Step 3: main.dart এ যোগ করুন

```dart
supportedLocales: [
  const Locale('en'),
  const Locale('bn'),
  const Locale('ar'),
  const Locale('ur'),
  const Locale('fr'), // নতুন language
],
```

## ✅ Testing

### Test করার উপায়

1. **Visual Testing:**
   ```bash
   flutter run
   ```
   main.dart এ locale পরিবর্তন করে run করুন

2. **Multiple Locales:**
   ```bash
   flutter run --locale=bn  # Bengali
   flutter run --locale=ar  # Arabic
   ```

3. **RTL (Right-to-Left) এর জন্য:**
   - Arabic এবং Urdu RTL languages
   - Flutter automatically handle করে

## 🐛 Troubleshooting

### Generated files না থাকলে

```bash
flutter pub get
flutter clean
flutter pub get
flutter run
```

### "AppLocalizations.of(context) returns null"

Context access করার সময় ensure করুন:
- BuildContext pass করা আছে
- Material app যাতে localizationsDelegates আছে

### Language switch হচ্ছে না

- main.dart এ Locale value check করুন
- Hot reload/restart করুন
- App completely restart করুন

## 📚 References

- [Flutter Internationalization](https://flutter.dev/docs/development/accessibility-and-localization/internationalization)
- [ARB Format](https://github.com/google/app-resource-bundle/wiki/ApplicationResourceBundleSpecification)
- [Riverpod Localization](https://riverpod.dev/)

## 🚀 Next Steps

- ✅ Phase 2 এ সব screens localize করুন
- ✅ User preference save করুন (SharedPreferences)
- ✅ Language switcher UI তৈরি করুন
- ✅ Date/Time localization add করুন (intl package দিয়ে)

---

**Happy Translating! 🌐**
