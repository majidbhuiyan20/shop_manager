# 🏪 Shop Manager - Implementation Guide

এই গাইড আপনাকে স্টোর সেটআপ থেকে শুরু করে পূর্ণ অ্যাপ্লিকেশন তৈরি করতে সাহায্য করবে।

## 📋 কন্টেন্ট টেবিল

1. [প্রোজেক্ট ওভারভিউ](#প্রোজেক্ট-ওভারভিউ)
2. [আর্কিটেকচার](#আর্কিটেকচার)
3. [বৈশিষ্ট্য](#বৈশিষ্ট্য)
4. [ইনস্টলেশন](#ইনস্টলেশন)
5. [ব্যবহার গাইড](#ব্যবহার-গাইড)
6. [ডেভেলপমেন্ট টিপস](#ডেভেলপমেন্ট-টিপস)

---

## 🎯 প্রোজেক্ট ওভারভিউ

**Shop Manager** একটি সম্পূর্ণ POS (Point of Sale) সিস্টেম যা অনলাইন স্টোর, খুচরা দোকান বা ছোট ব্যবসার জন্য ডিজাইন করা হয়েছে।

### মূল উদ্দেশ্য:
- ✅ স্টোর ইনভেন্টরি ম্যানেজ করা
- ✅ পণ্য বিক্রয় ট্র্যাক করা
- ✅ ইনভয়েস জেনারেট করা
- ✅ সেলস রিপোর্ট তৈরি করা

---

## 🏗️ আর্কিটেকচার

### Clean Architecture তিনটি স্তরে বিভক্ত:

#### 1️⃣ **Domain Layer (ব্যবসায়িক যুক্তি)**
```
domain/
├── entities/           # Pure Dart models
│   ├── store.dart
│   ├── category.dart
│   ├── unit.dart
│   └── supplier.dart
└── repositories/       # Abstract interfaces
    ├── store_repository.dart
    ├── category_repository.dart
    ├── unit_repository.dart
    └── supplier_repository.dart
```

**Why?** ব্যবসায়িক নিয়ম এবং ডেটা উৎস থেকে আলাদা থাকে।

#### 2️⃣ **Data Layer (ডেটা ম্যানেজমেন্ট)**
```
data/
├── datasources/        # ডেটা উৎস (SQLite)
│   ├── database_helper.dart
│   ├── store_local_datasource.dart
│   ├── category_local_datasource.dart
│   ├── unit_local_datasource.dart
│   └── supplier_local_datasource.dart
├── models/             # ডেটা মডেল (JSON conversion)
│   ├── store_model.dart
│   ├── category_model.dart
│   ├── unit_model.dart
│   └── supplier_model.dart
└── repositories/       # Repository implementation
    ├── store_repository_impl.dart
    ├── category_repository_impl.dart
    ├── unit_repository_impl.dart
    └── supplier_repository_impl.dart
```

**Why?** ডেটা পরিবর্তন সহজ করে (SQLite → Firebase → API)

#### 3️⃣ **Presentation Layer (UI)**
```
presentation/
├── screens/           # স্ক্রিন কম্পোনেন্ট
│   └── setup/
│       ├── store_setup_screen.dart
│       ├── category_setup_screen.dart
│       ├── unit_setup_screen.dart
│       └── supplier_setup_screen.dart
├── widgets/           # Reusable widgets
│   ├── custom_text_field.dart
│   └── custom_elevated_button.dart
└── providers/         # Riverpod state
    ├── repository_providers.dart
    └── setup_providers.dart
```

**Why?** UI আলাদা থাকে, পরিবর্তন সহজ হয়।

---

## ✨ বৈশিষ্ট্য

### Phase 1: Store Setup (বর্তমান)

#### 🏪 Store Profile
```dart
Store(
  id: '123',
  name: 'আমার স্টোর',
  ownerName: 'মাজিদ',
  phoneNumber: '01712345678',
  address: 'ঢাকা',
  currency: 'BDT',
  taxRate: 15.0,
  createdAt: DateTime.now(),
  updatedAt: DateTime.now(),
);
```

#### 📂 Categories
```dart
Category(
  id: '1',
  name: 'ইলেকট্রনিক্স',
  description: 'সব ধরনের ইলেকট্রনিক্স পণ্য',
  createdAt: DateTime.now(),
  updatedAt: DateTime.now(),
);
```

#### 📏 Units
```dart
Unit(
  id: '1',
  name: 'কেজি',
  shortName: 'kg',
  description: 'ওজনের একক',
  createdAt: DateTime.now(),
  updatedAt: DateTime.now(),
);
```

#### 🚚 Suppliers
```dart
Supplier(
  id: '1',
  name: 'আহমেদ',
  companyName: 'ইমপোর্ট কোম্পানি',
  phoneNumber: '01912345678',
  email: 'ahmed@example.com',
  address: 'ঢাকা',
  productCategories: ['ইলেকট্রনিক্স'],
  createdAt: DateTime.now(),
  updatedAt: DateTime.now(),
);
```

---

## 💻 ইনস্টলেশন

### Prerequisites
```bash
flutter --version  # >= 3.11.0
dart --version     # >= 3.11.0
```

### Step 1: Clone করুন
```bash
git clone https://github.com/yourusername/shop_manager.git
cd shop_manager
```

### Step 2: Dependencies ইনস্টল করুন
```bash
flutter pub get
```

### Step 3: অ্যাপ চালান
```bash
flutter run
```

### iOS এর জন্য (Optional)
```bash
cd ios
pod install
cd ..
flutter run
```

---

## 📖 ব্যবহার গাইড

### 1️⃣ প্রথম চালু

অ্যাপ খুলুন → **Store Setup স্ক্রিন** দেখবেন

```
┌─────────────────────────────┐
│       স্টোর সেটআপ          │
│                             │
│  [স্টোর নাম ইনপুট]        │
│  [মালিকের নাম ইনপুট]     │
│  [ফোন নম্বর ইনপুট]       │
│  [ঠিকানা ইনপুট]           │
│  [মুদ্রা নির্বাচন]          │
│  [ট্যাক্স রেট ইনপুট]       │
│                             │
│  [স্টোর তৈরি করুন]        │
└─────────────────────────────┘
```

### 2️⃣ ক্যাটেগরি যোগ করুন

```dart
// ম্যানুয়ালি যোগ করুন
Category(
  name: 'খাদ্য ও পানীয়',
  description: 'সব খাবার',
)

// অথবা Default যোগ করুন
- ইলেকট্রনিক্স
- পোশাক
- খাদ্য ও পানীয়
- স্টেশনারি
- ওষুধ
```

### 3️⃣ একক নির্ধারণ করুন

```
Default Units:
✓ পিস (pc)
✓ কেজি (kg)
✓ লিটার (l)
✓ মিটার (m)
✓ ডজন (dz)
✓ বাক্স (box)
```

### 4️⃣ সরবরাহকারী যোগ করুন

```
তথ্য প্রয়োজন:
- নাম (ব্যক্তির)
- কোম্পানির নাম
- ফোন নম্বর
- ইমেইল (ঐচ্ছিক)
- ঠিকানা
```

---

## 🔧 ডেভেলপমেন্ট টিপস

### Riverpod State Management

#### Provider Watch করুন (UI আপডেট)
```dart
final categories = ref.watch(categoriesProvider);
// যখন categoriesProvider পরিবর্তন হয়, UI রিবিল্ড হয়
```

#### Provider Read করুন (একবার)
```dart
await ref.read(categoriesProvider.notifier).addCategory(category);
// ডেটা পরিবর্তন করতে, কিন্তু UI রিবিল্ড নয়
```

### SQLite ডেটাবেস কোয়েরি

#### Insert
```dart
await db.insert(
  DatabaseHelper.tableCategories,
  category.toJson(),
  conflictAlgorithm: ConflictAlgorithm.replace,
);
```

#### Select
```dart
final result = await db.query(
  DatabaseHelper.tableCategories,
  orderBy: '${DatabaseHelper.colCategoryCreatedAt} DESC',
);
```

#### Update
```dart
await db.update(
  DatabaseHelper.tableCategories,
  category.toJson(),
  where: '${DatabaseHelper.colCategoryId} = ?',
  whereArgs: [category.id],
);
```

#### Delete
```dart
await db.delete(
  DatabaseHelper.tableCategories,
  where: '${DatabaseHelper.colCategoryId} = ?',
  whereArgs: [id],
);
```

### Custom Widgets তৈরি করুন

```dart
// Widget তৈরি
class MyCustomWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const MyCustomWidget({
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16),
        child: Text(title),
      ),
    );
  }
}

// ব্যবহার করুন
MyCustomWidget(
  title: 'আমার বাটন',
  onTap: () => print('ক্লিক করা হয়েছে'),
);
```

### Validation তৈরি করুন

```dart
String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'ইমেইল প্রয়োজন';
  }
  if (!value.contains('@')) {
    return 'বৈধ ইমেইল প্রবেশ করুন';
  }
  return null; // কোন ত্রুটি নেই
}

// Form এ ব্যবহার করুন
TextFormField(
  validator: validateEmail,
);
```

---

## 🎨 Design System

### Colors (Bangladesh Theme)
```dart
// Primary - Green
const Color primary = Color(0xFF1DB854);

// Secondary - Red  
const Color secondary = Color(0xFFCE1126);

// Neutral - Gray
const Color gray50 = Color(0xFFFAFAFA);
const Color gray500 = Color(0xFF808080);
```

### Spacing (Gap Widget)
```dart
Gap(8),    // ছোট স্পেস
Gap(16),   // মাঝারি স্পেস
Gap(24),   // বড় স্পেস
Gap(32),   // অতি বড় স্পেস
```

### Typography
```dart
// Heading
Text(
  'বড় শিরোনাম',
  style: TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.bold,
  ),
);

// Body
Text(
  'সাধারণ টেক্সট',
  style: TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
  ),
);
```

---

## 🚀 পরবর্তী পদক্ষেপ

### Phase 2: POS System
- [ ] Product Management
- [ ] Shopping Cart
- [ ] Payment Processing
- [ ] Invoice Generation

### Phase 3: Analytics
- [ ] Sales Dashboard
- [ ] Revenue Reports
- [ ] Inventory Status

---

## 📞 সাপোর্ট

কোন সমস্যা হলে:
1. `flutter clean` করুন
2. `flutter pub get` চালান
3. আবার `flutter run` করুন

---

## 📝 License

MIT License - স্বাধীনভাবে ব্যবহার করুন!

---

**Happy Coding! 🎉**
