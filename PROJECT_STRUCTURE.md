# 🏪 Shop Manager - POS + Inventory + Invoice System

একটি সম্পূর্ণ পয়েন্ট অফ সেল (POS), ইনভেন্টরি ম্যানেজমেন্ট এবং ইনভয়েস সিস্টেম।

## 🎯 Features

### Phase 1 - Store Setup (এই ফেজ চলছে)
- ✅ Store Profile সেটআপ
- ✅ Category ম্যানেজমেন্ট
- ✅ Unit সেটআপ
- ✅ Supplier ম্যানেজমেন্ট

### Phase 2 - POS System (আসছে শীঘ্রই)
- Product Management
- Shopping Cart
- Payment Processing
- Invoice Generation

### Phase 3 - Statistics & Reports (আসছে পরে)
- Sales Analytics
- Inventory Reports
- Revenue Statistics

## 🏗️ Project Architecture

এই প্রজেক্ট **Clean Architecture** ফলো করে:

```
lib/
├── core/                          # Core utilities & constants
│   ├── constants/
│   │   └── app_colors.dart       # Theme colors (Bangladesh Green)
│   ├── theme/
│   │   └── app_theme.dart        # Material Theme
│   └── utils/
├── data/                          # Data layer
│   ├── datasources/
│   │   ├── database_helper.dart          # SQLite helper
│   │   ├── store_local_datasource.dart
│   │   ├── category_local_datasource.dart
│   │   ├── unit_local_datasource.dart
│   │   └── supplier_local_datasource.dart
│   ├── models/                    # Data models (with JSON conversion)
│   │   ├── store_model.dart
│   │   ├── category_model.dart
│   │   ├── unit_model.dart
│   │   └── supplier_model.dart
│   └── repositories/              # Repository implementations
│       ├── store_repository_impl.dart
│       ├── category_repository_impl.dart
│       ├── unit_repository_impl.dart
│       └── supplier_repository_impl.dart
├── domain/                        # Domain layer (Business logic)
│   ├── entities/                  # Pure Dart models
│   │   ├── store.dart
│   │   ├── category.dart
│   │   ├── unit.dart
│   │   └── supplier.dart
│   └── repositories/              # Abstract repositories
│       ├── store_repository.dart
│       ├── category_repository.dart
│       ├── unit_repository.dart
│       └── supplier_repository.dart
├── presentation/                  # UI layer
│   ├── screens/
│   │   └── setup/
│   │       ├── store_setup_screen.dart      # প্রথম স্ক্রিন
│   │       ├── category_setup_screen.dart   # ক্যাটেগরি সেটআপ
│   │       ├── unit_setup_screen.dart       # একক সেটআপ
│   │       └── supplier_setup_screen.dart   # সরবরাহকারী সেটআপ
│   ├── widgets/
│   │   ├── custom_text_field.dart          # কাস্টম ইনপুট ফিল্ড
│   │   └── custom_elevated_button.dart     # কাস্টম বাটন
│   └── providers/                 # Riverpod state management
│       ├── repository_providers.dart       # Repository injection
│       └── setup_providers.dart             # Setup screen state
└── main.dart                      # App entry point
```

## 🛠️ Technology Stack

- **Flutter 3.x** - UI Framework
- **Riverpod 2.x** - State Management
- **SQLite** - Local Database
- **Clean Architecture** - Code organization
- **Dart** - Language

## 📦 Dependencies

```yaml
riverpod: ^2.4.10              # State Management
flutter_riverpod: ^2.4.10      
sqflite: ^2.3.0                # SQLite Database
path: ^1.8.3                   # Path handling
image_picker: ^1.0.4           # Image selection
intl: ^0.19.0                  # Internationalization
uuid: ^4.0.0                   # ID generation
gap: ^3.0.0                    # Spacing widget
shimmer: ^3.0.0                # Loading animation
cached_network_image: ^3.3.0   # Image caching
```

## 🎨 Design System

### Colors (Bangladesh Flag Theme)
- **Primary**: `#1DB854` - সবুজ (Green)
- **Secondary**: `#CE1126` - লাল (Red)
- **Neutral**: Gray palette (50-800)

### Typography
- **Display**: Bold, large headings
- **Headline**: Section headings
- **Body**: Regular content
- **Label**: Small, emphasized text

## 🗄️ Database Schema

### Store Table
```sql
CREATE TABLE store (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  ownerName TEXT NOT NULL,
  phoneNumber TEXT NOT NULL,
  address TEXT NOT NULL,
  logoPath TEXT,
  currency TEXT NOT NULL,
  taxRate REAL NOT NULL,
  createdAt TEXT NOT NULL,
  updatedAt TEXT NOT NULL
)
```

### Categories Table
```sql
CREATE TABLE categories (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  description TEXT,
  createdAt TEXT NOT NULL,
  updatedAt TEXT NOT NULL
)
```

### Units Table
```sql
CREATE TABLE units (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  shortName TEXT NOT NULL,
  description TEXT,
  createdAt TEXT NOT NULL,
  updatedAt TEXT NOT NULL
)
```

### Suppliers Table
```sql
CREATE TABLE suppliers (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  companyName TEXT NOT NULL,
  phoneNumber TEXT NOT NULL,
  email TEXT,
  address TEXT NOT NULL,
  productCategories TEXT NOT NULL,
  createdAt TEXT NOT NULL,
  updatedAt TEXT NOT NULL
)
```

## 🚀 Getting Started

### Prerequisites
- Flutter 3.11.0 or higher
- Dart 3.11.0 or higher

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd shop_manager
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

## 📱 Screen Navigation

```
Main App
├── Store Setup (First Run)
│   └── Navigate to Categories
├── Category Setup
│   ├── Add/Edit/Delete Categories
│   └── Default categories available
├── Unit Setup
│   ├── Add/Edit/Delete Units
│   └── Default units pre-configured
└── Supplier Setup
    ├── Add/Edit/Delete Suppliers
    └── Track supplier information
```

## 🔄 State Management (Riverpod)

### Providers

```dart
// Repository Providers
storeRepositoryProvider        # Store repository
categoryRepositoryProvider     # Category repository
unitRepositoryProvider         # Unit repository
supplierRepositoryProvider     # Supplier repository

// State Providers
storeProvider                  # Current store state
categoriesProvider             # All categories
unitsProvider                  # All units
suppliersProvider              # All suppliers
```

### State Notifiers

- **StoreNotifier**: Manages store creation and updates
- **CategoriesNotifier**: CRUD operations for categories
- **UnitsNotifier**: CRUD operations for units
- **SuppliersNotifier**: CRUD operations for suppliers

## 📝 Code Examples

### Adding a Category

```dart
final category = Category(
  id: const Uuid().v4(),
  name: 'ইলেকট্রনিক্স',
  description: 'সব ধরনের ইলেকট্রনিক্স পণ্য',
  createdAt: DateTime.now(),
  updatedAt: DateTime.now(),
);

await ref.read(categoriesProvider.notifier).addCategory(category);
```

### Watching Categories

```dart
@override
Widget build(BuildContext context, WidgetRef ref) {
  final categories = ref.watch(categoriesProvider);
  
  return ListView.builder(
    itemCount: categories.length,
    itemBuilder: (context, index) {
      return Text(categories[index].name);
    },
  );
}
```

## 🎓 Learning Resources

### Clean Architecture
- বাজার থেকে পণ্য নির্বাচনের মতো, আর্কিটেকচারও স্পষ্ট স্তরে বিভক্ত
- **Domain**: ব্যবসায়িক নিয়ম (Entity)
- **Data**: ডেটা উৎস (DataSource, Repository)
- **Presentation**: ইউজার ইন্টারফেস (UI)

### Riverpod State Management
- একটি আধুনিক, reactive state management সমাধান
- Provider-based architecture
- Type-safe এবং compile-time safe

### SQLite Database
- Local storage সমাধান
- Device-এ offline ডেটা সংরক্ষণ
- High performance এবং lightweight

## 🔐 Best Practices

✅ **Clean Code**
- Meaningful variable names
- Clear method signatures
- Single responsibility principle

✅ **Error Handling**
- Try-catch blocks
- User-friendly error messages
- Validation before operations

✅ **Performance**
- Efficient database queries
- Minimal widget rebuilds
- Lazy loading where applicable

✅ **UI/UX**
- Consistent design system
- Responsive layouts
- Intuitive navigation

## 🐛 Troubleshooting

### Database errors?
```bash
flutter clean
flutter pub get
flutter run
```

### Build errors?
```bash
flutter clean
rm -rf build
flutter pub get
flutter run
```

### State not updating?
- চেক করুন `ref.watch()` ঠিকভাবে ব্যবহার হচ্ছে কিনা
- StateNotifier properly আপডেট করছে কিনা তা যাচাই করুন

## 📄 License

This project is licensed under the MIT License.

## 👨‍💻 Developer

**Majid**

---

**Happy Coding! 🚀**

এই প্রজেক্টে অবদান রাখতে স্বাগতম। যেকোনো প্রশ্ন বা সাজেশনের জন্য ইস্যু খুলুন।
