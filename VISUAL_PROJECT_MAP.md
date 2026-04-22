# 🗺️ VISUAL PROJECT MAP

এই ফাইলটি আপনাকে সম্পূর্ণ প্রজেক্টের ভিজ্যুয়াল ম্যাপ দেয়।

## 📱 App Flow Diagram

```
┌─────────────────┐
│   App Start     │
│   (main.dart)   │
└────────┬────────┘
         │
         ▼
    ┌────────────┐
    │Store Null? │
    └┬───────┬───┘
     │       │
  No │       │ Yes
     ▼       ▼
  Home    Store Setup
  Screen  Screen
           │
           ├─► Category
           │   Setup
           │
           ├─► Unit
           │   Setup
           │
           └─► Supplier
               Setup
```

## 🏗️ Architecture Layers

```
┌────────────────────────────────────────────────────┐
│         PRESENTATION LAYER                         │
│  • Screens (UI Pages)                             │
│  • Widgets (Reusable Components)                  │
│  • Providers (State Management)                   │
├────────────────────────────────────────────────────┤
│         DOMAIN LAYER                              │
│  • Entities (Business Models)                     │
│  • Repository Interfaces (Contracts)              │
├────────────────────────────────────────────────────┤
│         DATA LAYER                                │
│  • Models (Data Transfer Objects)                 │
│  • DataSources (Database Access)                  │
│  • Repository Implementation                      │
├────────────────────────────────────────────────────┤
│         EXTERNAL                                  │
│  • SQLite Database                                │
│  • File System                                    │
└────────────────────────────────────────────────────┘
```

## 🗄️ Database Schema

```
┌─────────────────┐
│     STORE       │
├─────────────────┤
│ • id (PK)       │
│ • name          │
│ • ownerName     │
│ • phoneNumber   │
│ • address       │
│ • currency      │
│ • taxRate       │
│ • createdAt     │
│ • updatedAt     │
└─────────────────┘

┌─────────────────┐
│   CATEGORIES    │
├─────────────────┤
│ • id (PK)       │
│ • name          │
│ • description   │
│ • createdAt     │
│ • updatedAt     │
└─────────────────┘

┌─────────────────┐
│     UNITS       │
├─────────────────┤
│ • id (PK)       │
│ • name          │
│ • shortName     │
│ • description   │
│ • createdAt     │
│ • updatedAt     │
└─────────────────┘

┌──────────────────┐
│    SUPPLIERS     │
├──────────────────┤
│ • id (PK)        │
│ • name           │
│ • companyName    │
│ • phoneNumber    │
│ • email          │
│ • address        │
│ • categories     │
│ • createdAt      │
│ • updatedAt      │
└──────────────────┘
```

## 🔄 Data Flow Diagram

```
┌──────────────────────────────────┐
│     User Interaction             │
│   (Form Input, Button Click)     │
└────────────┬─────────────────────┘
             │
             ▼
┌──────────────────────────────────┐
│    Presentation Layer            │
│   • Collect Input                │
│   • Validate                     │
│   • Call Provider                │
└────────────┬─────────────────────┘
             │
             ▼
┌──────────────────────────────────┐
│    State Management (Riverpod)   │
│   • StateNotifier                │
│   • Business Logic               │
└────────────┬─────────────────────┘
             │
             ▼
┌──────────────────────────────────┐
│    Repository Layer              │
│   • Entity Conversion            │
│   • Orchestration                │
└────────────┬─────────────────────┘
             │
             ▼
┌──────────────────────────────────┐
│    Data Source Layer             │
│   • Database Query               │
│   • Model Conversion             │
└────────────┬─────────────────────┘
             │
             ▼
┌──────────────────────────────────┐
│       SQLite Database            │
│   • Insert/Update/Delete         │
│   • Query                        │
└────────────┬─────────────────────┘
             │
             ▼
┌──────────────────────────────────┐
│    Back to Presentation          │
│   • Update UI                    │
│   • Show Result                  │
└──────────────────────────────────┘
```

## 📁 File Organization

```
lib/
│
├── core/
│   ├── constants/
│   │   └── app_colors.dart
│   │       (Bangladesh Colors)
│   │
│   └── theme/
│       └── app_theme.dart
│           (Material Theme)
│
├── data/
│   ├── datasources/
│   │   ├── database_helper.dart
│   │   ├── store_local_datasource.dart
│   │   ├── category_local_datasource.dart
│   │   ├── unit_local_datasource.dart
│   │   └── supplier_local_datasource.dart
│   │
│   ├── models/
│   │   ├── store_model.dart
│   │   ├── category_model.dart
│   │   ├── unit_model.dart
│   │   └── supplier_model.dart
│   │
│   └── repositories/
│       ├── store_repository_impl.dart
│       ├── category_repository_impl.dart
│       ├── unit_repository_impl.dart
│       └── supplier_repository_impl.dart
│
├── domain/
│   ├── entities/
│   │   ├── store.dart
│   │   ├── category.dart
│   │   ├── unit.dart
│   │   └── supplier.dart
│   │
│   └── repositories/
│       ├── store_repository.dart
│       ├── category_repository.dart
│       ├── unit_repository.dart
│       └── supplier_repository.dart
│
├── presentation/
│   ├── screens/
│   │   └── setup/
│   │       ├── store_setup_screen.dart
│   │       ├── category_setup_screen.dart
│   │       ├── unit_setup_screen.dart
│   │       ├── supplier_setup_screen.dart
│   │       └── setup_completion_screen.dart
│   │
│   ├── widgets/
│   │   ├── custom_text_field.dart
│   │   └── custom_elevated_button.dart
│   │
│   └── providers/
│       ├── repository_providers.dart
│       └── setup_providers.dart
│
└── main.dart
```

## 🎯 User Journey Map

```
START
  │
  ▼
┌──────────────────┐
│ App Launch       │
│ (First Time?)    │
└─────┬────────────┘
      │
      ▼
┌──────────────────┐     ┌─────────────┐
│ Store Setup      │────▶│ Store Created│
│ Screen           │     │ ✓           │
└─────┬────────────┘     └─────────────┘
      │
      ▼
┌──────────────────┐     ┌─────────────┐
│ Category Setup   │────▶│ Categories  │
│ Screen           │     │ ✓           │
└─────┬────────────┘     └─────────────┘
      │
      ▼
┌──────────────────┐     ┌─────────────┐
│ Unit Setup       │────▶│ Units       │
│ Screen           │     │ ✓           │
└─────┬────────────┘     └─────────────┘
      │
      ▼
┌──────────────────┐     ┌─────────────┐
│ Supplier Setup   │────▶│ Suppliers   │
│ Screen           │     │ ✓           │
└─────┬────────────┘     └─────────────┘
      │
      ▼
┌──────────────────┐
│ Setup Complete   │
│ Ready for POS!   │
└──────────────────┘
```

## 🎨 Color Scheme

```
Primary Color (Bangladesh Green)
├─ #1DB854 (Main)
├─ #0F6B33 (Dark)
└─ #50D98C (Light)

Secondary Color (Bangladesh Red)
└─ #CE1126 (Red)

Neutral Colors (Gray Palette)
├─ #FFFFFF (White)
├─ #FAFAFA (Gray 50)
├─ #808080 (Gray 500)
├─ #424242 (Gray 700)
└─ #000000 (Black)

Semantic Colors
├─ #10B981 (Success - Green)
├─ #EF4444 (Error - Red)
├─ #F59E0B (Warning - Amber)
└─ #3B82F6 (Info - Blue)
```

## 📊 Component Hierarchy

```
MyApp (Consumer Widget)
│
├── MaterialApp
│   └── theme: AppTheme.lightTheme
│
└── home: conditional
    ├── If No Store → StoreSetupScreen
    └── If Store Exists → SplashScreen
    
StoreSetupScreen
├── Form (validation)
│   ├── CustomTextField (Store Name)
│   ├── CustomTextField (Owner Name)
│   ├── CustomTextField (Phone)
│   ├── CustomTextField (Address)
│   ├── Dropdown (Currency)
│   ├── CustomTextField (Tax Rate)
│   └── CustomElevatedButton (Submit)
└── Info Card

CategorySetupScreen
├── Form
│   ├── CustomTextField (Category Name)
│   ├── CustomTextField (Description)
│   └── Row
│       ├── CustomElevatedButton (Add)
│       └── OutlinedButton (Default)
└── ListView (Categories)

UnitSetupScreen
├── Form
│   ├── CustomTextField (Unit Name)
│   ├── CustomTextField (Short Name)
│   ├── CustomTextField (Description)
│   └── Row
│       ├── CustomElevatedButton (Add)
│       └── OutlinedButton (Default)
└── ListView (Units)

SupplierSetupScreen
├── Form
│   ├── CustomTextField (Name)
│   ├── CustomTextField (Company)
│   ├── CustomTextField (Phone)
│   ├── CustomTextField (Email)
│   ├── CustomTextField (Address)
│   └── CustomElevatedButton (Add)
└── ListView (Suppliers)
```

## 🔗 Provider Dependency Chain

```
storeProvider
  └─ Depends on: StoreNotifier
     └─ Uses: storeRepository
        └─ Uses: StoreRepositoryImpl
           └─ Uses: storeLocalDataSource
              └─ Uses: database

categoriesProvider
  └─ Depends on: CategoriesNotifier
     └─ Uses: categoryRepository
        └─ Uses: CategoryRepositoryImpl
           └─ Uses: categoryLocalDataSource
              └─ Uses: database

unitsProvider
  └─ Depends on: UnitsNotifier
     └─ Uses: unitRepository
        └─ Uses: UnitRepositoryImpl
           └─ Uses: unitLocalDataSource
              └─ Uses: database

suppliersProvider
  └─ Depends on: SuppliersNotifier
     └─ Uses: supplierRepository
        └─ Uses: SupplierRepositoryImpl
           └─ Uses: supplierLocalDataSource
              └─ Uses: database
```

## 📚 Documentation Map

```
START HERE
  │
  ▼
QUICK_START.md (5 min)
  │ Run app, basic setup
  ▼
PROJECT_STRUCTURE.md (30 min)
  │ Understand architecture
  ▼
IMPLEMENTATION_GUIDE.md (1-2 hours)
  │ Learn patterns & best practices
  ▼
BEST_PRACTICES.md (1-2 hours)
  │ Code quality guidelines
  ▼
FEATURE_CHECKLIST.md (15 min)
  │ Track progress
  ▼
BUILD FEATURES!
```

## 🚀 Deployment Roadmap

```
Current State: Phase 1 (90% Complete)
│
├─ Store Setup ✅
├─ Categories ✅
├─ Units ✅
├─ Suppliers ✅
│
▼
Phase 2: POS System (0% - Planning)
│
├─ Product Management
├─ Shopping Cart
├─ Payment Processing
├─ Invoice Generation
│
▼
Phase 3: Analytics (0% - Planned)
│
├─ Dashboard
├─ Sales Reports
├─ Inventory Reports
├─ Financial Reports
│
▼
Phase 4: Enhancement (Future)
│
├─ Multi-user Support
├─ Cloud Sync
├─ Mobile Payment
├─ Barcode Support
```

## 🎯 Navigation Flow

```
App.dart
  │
  ├─ No Store? → StoreSetupScreen
  │             └─ Route: /
  │
  ├─ Store Setup Complete → CategorySetupScreen
  │                         └─ Route: /setup/categories
  │
  ├─ Category Setup Complete → UnitSetupScreen
  │                            └─ Route: /setup/units
  │
  ├─ Unit Setup Complete → SupplierSetupScreen
  │                        └─ Route: /setup/suppliers
  │
  └─ All Setup Complete → SetupCompletionScreen
                          └─ Route: /setup/complete
                             └─ Then: /home (HomeScreen)
```

---

এই ভিজ্যুয়াল ম্যাপ আপনাকে সম্পূর্ণ প্রজেক্ট স্ট্রাকচার বুঝতে সাহায্য করবে।

**Happy Coding! 🎉**
