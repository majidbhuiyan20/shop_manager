# ⚡ LOCALIZATION QUICK REFERENCE GUIDE

দ্রুত রেফারেন্সের জন্য সব কিছু এক জায়গায়।

---

## 🔥 Most Common Tasks

### 1️⃣ নতুন Screen এ Localization যোগ করুন

```dart
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MyNewScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Step 1: Get localization instance
    final l10n = AppLocalizations.of(context);
    
    // Step 2: Use localized strings
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.storeName),  // ✅ Localized
      ),
      body: Column(
        children: [
          Text(l10n.categorySetup),  // ✅ Localized
          TextField(
            hint: l10n.enterCategoryName,  // ✅ Localized
          ),
        ],
      ),
    );
  }
}
```

### 2️⃣ নতুন String যোগ করুন (সব ভাষায়)

**File: `lib/l10n/app_en.arb`**
```json
{
  "@@locale": "en",
  "myNewString": "My New String",
  "myParameterizedString": "Hello {name}",
  "@myParameterizedString": {
    "description": "Greeting message",
    "placeholders": {
      "name": {
        "type": "String"
      }
    }
  }
}
```

**File: `lib/l10n/app_bn.arb`**
```json
{
  "@@locale": "bn",
  "myNewString": "আমার নতুন স্ট্রিং",
  "myParameterizedString": "আপনাকে স্বাগতম {name}"
}
```

**File: `lib/l10n/app_ar.arb`**
```json
{
  "@@locale": "ar",
  "myNewString": "سلسلة جديدة",
  "myParameterizedString": "مرحبا {name}"
}
```

**File: `lib/l10n/app_ur.arb`**
```json
{
  "@@locale": "ur",
  "myNewString": "میری نئی سٹرنگ",
  "myParameterizedString": "خوش آمدید {name}"
}
```

Then run:
```bash
flutter pub get  # Regenerates localization files
```

### 3️⃣ Parameterized String ব্যবহার করুন

```dart
final l10n = AppLocalizations.of(context);

// In ARB file:
// "validationMinLength": "Minimum {count} characters required"

// In code:
String errorMessage = l10n.validationMinLength(3);
// Output: "Minimum 3 characters required"

Text(l10n.validationMinLength(5))  // "Minimum 5 characters required"
```

### 4️⃣ Validation Messages

```dart
TextFormField(
  validator: (value) {
    if (value?.isEmpty ?? true) {
      return l10n.validationRequired;  // "This field is required"
    }
    if (value!.length < 3) {
      return l10n.validationMinLength(3);  // "Minimum 3 characters..."
    }
    return null;
  },
)
```

### 5️⃣ Language Locale নির্বাচন করুন

**File: `lib/main.dart` Line 32**

```dart
// English (default)
locale: const Locale('en'),

// Bengali
locale: const Locale('bn'),

// Arabic (RTL)
locale: const Locale('ar'),

// Urdu (RTL)
locale: const Locale('ur'),
```

---

## 📋 All Available Strings

### Screen Titles & Labels
```dart
l10n.appTitle              // "Shop Manager"
l10n.storeSetupTitle       // "Store Setup"
l10n.storeName             // "Store Name"
l10n.categorySetup         // "Categories Setup"
l10n.categoryName          // "Category Name"
l10n.unitSetup             // "Units Setup"
l10n.unitName              // "Unit Name"
l10n.unitSymbol            // "Unit Symbol"
l10n.supplierSetup         // "Suppliers Setup"
l10n.supplierName          // "Supplier Name"
l10n.companyName           // "Company Name"
l10n.phoneNumber           // "Phone Number"
l10n.email                 // "Email Address"
l10n.address               // "Address"
l10n.selectCategories      // "Select Categories"
```

### Button Labels
```dart
l10n.createStore           // "Create Store"
l10n.nextButton            // "Next"
l10n.addCategory           // "Add Category"
l10n.deleteCategory        // "Delete Category"
l10n.addUnit               // "Add Unit"
l10n.deleteUnit            // "Delete Unit"
l10n.addSupplier           // "Add Supplier"
l10n.deleteSupplier        // "Delete Supplier"
l10n.confirm               // "Confirm"
l10n.cancel                // "Cancel"
l10n.finish                // "Finish"
```

### Validation Messages
```dart
l10n.validationRequired             // "This field is required"
l10n.validationMinLength(int count)  // "Minimum X characters required"
l10n.validationInvalidPhone         // "Invalid phone number"
l10n.validationInvalidEmail         // "Invalid email address"
```

### Success & Error Messages
```dart
l10n.storeCreatedSuccess    // "Store created successfully"
l10n.categoryAddedSuccess   // "Category added successfully"
l10n.unitAddedSuccess       // "Unit added successfully"
l10n.supplierAddedSuccess   // "Supplier added successfully"
l10n.deletedSuccess         // "Deleted successfully"
l10n.deleteConfirmation     // "Are you sure?"
l10n.setupComplete          // "Setup Complete"
```

### Currency Names & Symbols
```dart
l10n.currencyBDT     // "Bangladeshi Taka"
l10n.currencySymbolBDT  // "৳"
l10n.currencyUSD     // "US Dollar"
l10n.currencySymbolUSD  // "$"
l10n.currencyINR     // "Indian Rupee"
l10n.currencySymbolINR  // "₹"
l10n.currencyEUR     // "Euro"
l10n.currencySymbolEUR  // "€"
l10n.currencyGBP     // "British Pound"
l10n.currencySymbolGBP  // "£"
```

### Dialog & Info Messages
```dart
l10n.selectCurrency         // "Select Currency"
l10n.enterStoreDetails      // "Enter Store Details"
l10n.defaultCategories      // "Default Categories Added"
l10n.defaultUnits           // "Default Units Added"
```

---

## 🎯 File Structure Reference

```
lib/
├── l10n/                           # ARB source files
│   ├── app_en.arb                 # English (SOURCE FILE)
│   ├── app_bn.arb                 # Bengali
│   ├── app_ar.arb                 # Arabic
│   └── app_ur.arb                 # Urdu
│
├── generated/
│   └── l10n/
│       ├── app_localizations.dart         # Main class (AUTO-GENERATED)
│       ├── app_localizations_en.dart      # English impl
│       ├── app_localizations_bn.dart      # Bengali impl
│       ├── app_localizations_ar.dart      # Arabic impl
│       └── app_localizations_ur.dart      # Urdu impl
│
└── main.dart                      # Configure locale here

l10n.yaml                          # Localization config (root)
```

---

## 🔧 Common Patterns

### Pattern 1: Simple String
```json
// In ARB file
"storeName": "Store Name"

// In code
Text(l10n.storeName)
```

### Pattern 2: String with Parameters
```json
// In ARB file
"validationMinLength": "Minimum {count} characters required",
"@validationMinLength": {
  "placeholders": {"count": {"type": "int"}}
}

// In code
Text(l10n.validationMinLength(3))
```

### Pattern 3: Boolean Pluralization
```json
// In ARB file
"itemsSelected": "{count, plural, =0{No items} one{1 item} other{{count} items}}",
"@itemsSelected": {
  "placeholders": {"count": {"type": "int"}}
}

// In code
Text(l10n.itemsSelected(5))  // "5 items"
```

### Pattern 4: Choice/Select
```json
// In ARB file
"genderDescription": "{gender, select, male{He} female{She} other{They}}",
"@genderDescription": {
  "placeholders": {"gender": {"type": "String"}}
}

// In code
Text(l10n.genderDescription('male'))  // "He"
```

---

## ⚡ Common Mistakes & Fixes

### ❌ WRONG: Hardcoded String
```dart
Text("Store Name")  // ❌ Not localized
```

### ✅ CORRECT: Use l10n
```dart
final l10n = AppLocalizations.of(context);
Text(l10n.storeName)  // ✅ Localized
```

---

### ❌ WRONG: Forgot to add to ARB
```dart
Text(l10n.unknownString)  // ❌ Doesn't exist in ARB files
```

### ✅ CORRECT: Add to all ARB files
1. Add to `app_en.arb`: `"unknownString": "Unknown String"`
2. Add to `app_bn.arb`: `"unknownString": "অজানা স্ট্রিং"`
3. Add to `app_ar.arb`: `"unknownString": "سلسلة غير معروفة"`
4. Add to `app_ur.arb`: `"unknownString": "نامعلوم سٹرنگ"`
5. Run: `flutter pub get`

---

### ❌ WRONG: Forgot l10n instance
```dart
@override
Widget build(BuildContext context) {
  return Text(storeName);  // ❌ storeName not defined
}
```

### ✅ CORRECT: Define l10n instance
```dart
@override
Widget build(BuildContext context) {
  final l10n = AppLocalizations.of(context);  // ✅ Get instance
  return Text(l10n.storeName);
}
```

---

### ❌ WRONG: Nested JSON in ARB
```json
{
  "currencies": {
    "BDT": "Bangladeshi Taka"  // ❌ Nested object not supported
  }
}
```

### ✅ CORRECT: Flatten keys
```json
{
  "currencyBDT": "Bangladeshi Taka",  // ✅ Flat structure
  "currencyUSD": "US Dollar"
}
```

---

## 🧪 Testing Each Language

### Test Bengali
```bash
flutter run --locale=bn
```

### Test Arabic (RTL)
```bash
flutter run --locale=ar
```

### Test Urdu (RTL)
```bash
flutter run --locale=ur
```

### Test English (default)
```bash
flutter run
```

---

## 📱 Language Codes

```
en  → English (LTR)
bn  → Bengali (LTR) - বাংলা
ar  → Arabic (RTL) - العربية
ur  → Urdu (RTL) - اردو
```

---

## 🔄 Update Localization Workflow

1. **Edit ARB files** in `lib/l10n/`
2. **Save files**
3. **Run**: `flutter pub get` (regenerates dart files)
4. **Run app**: `flutter run`
5. **Test all languages**: Use `--locale` flag

---

## 🆘 Troubleshooting

### Issue: "AppLocalizations.of(context) returns null"
```dart
// ❌ WRONG: Called outside context with localization
final l10n = AppLocalizations.of(context);

// ✅ CORRECT: Inside build method or pass context
@override
Widget build(BuildContext context) {
  final l10n = AppLocalizations.of(context);
  // Now it works!
}
```

### Issue: "New string not appearing after flutter pub get"
```bash
# Run:
flutter pub get
flutter pub get  # Run twice to ensure generation
flutter clean
flutter pub get
```

### Issue: "Generated files not updating"
```bash
# Delete and regenerate:
rm -rf .dart_tool/flutter_gen/
flutter pub get
```

### Issue: "Invalid characters in ARB file"
- Make sure all JSON is valid
- Use online JSON validator: jsonlint.com
- Check for missing quotes or commas

---

## 📊 Localization Statistics

```
Total Localized Strings:    70+
Languages Supported:        4 (en, bn, ar, ur)
ARB Files:                  4
Generated Dart Files:       5
Lines of Generated Code:    2,300+
Total L10n Size:            ~40KB

Strings by Category:
├─ Labels & Placeholders:   25
├─ Buttons & Actions:       15
├─ Messages:                12
├─ Validations:             8
├─ Titles:                  5
├─ Dialog:                  3
└─ Currencies:              10
```

---

## ✨ Advanced: Runtime Language Switching

```dart
// Create a StateNotifier for language
class LocaleNotifier extends StateNotifier<Locale> {
  LocaleNotifier() : super(const Locale('en'));
  
  void setLocale(String languageCode) {
    state = Locale(languageCode);
  }
}

// Use in main.dart
final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

// In app:
locale: ref.watch(localeProvider),

// To change language:
ref.read(localeProvider.notifier).setLocale('bn');  // Bengali
ref.read(localeProvider.notifier).setLocale('ar');  // Arabic
ref.read(localeProvider.notifier).setLocale('ur');  // Urdu
ref.read(localeProvider.notifier).setLocale('en');  // English
```

---

## 📚 ARB File Template

```json
{
  "@@locale": "en",
  
  "appTitle": "App Title",
  "storeName": "Store Name",
  "categoryName": "Category Name",
  
  "validationRequired": "This field is required",
  "validationMinLength": "Minimum {count} characters required",
  "@validationMinLength": {
    "description": "Validation message for minimum length",
    "placeholders": {
      "count": {
        "type": "int",
        "example": "3"
      }
    }
  },
  
  "successMessage": "Operation successful",
  "errorMessage": "An error occurred",
  
  "currencyBDT": "Bangladeshi Taka",
  "currencySymbolBDT": "৳",
  
  "deleteConfirmation": "Are you sure you want to delete?",
  "confirm": "Confirm",
  "cancel": "Cancel"
}
```

---

## 🚀 Next Steps

1. **Add more strings** using the Pattern Reference above
2. **Create new screens** using the Template example
3. **Translate to more languages** by adding new ARB files
4. **Implement runtime language switcher** (see Advanced section)
5. **Save language preference** to SharedPreferences

---

✨ **Happy Localizing! এখন আপনি সব কিছু জানেন!**
