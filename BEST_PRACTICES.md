# 🏆 Development Best Practices - Shop Manager

এই ডকুমেন্ট আপনাকে Clean Code, Best Practices এবং Common Patterns সম্পর্কে শিক্ষা দেবে।

## 📚 Table of Contents

1. [Code Organization](#code-organization)
2. [Naming Conventions](#naming-conventions)
3. [Error Handling](#error-handling)
4. [State Management](#state-management)
5. [Database Operations](#database-operations)
6. [UI Development](#ui-development)
7. [Testing](#testing)
8. [Common Patterns](#common-patterns)
9. [Performance](#performance)
10. [Security](#security)

---

## 🗂️ Code Organization

### ✅ করুন: Logical Folder Structure

```
lib/
├── core/                 # Common utilities
│   ├── constants/       # App-wide constants
│   ├── theme/           # Theme configuration
│   └── utils/           # Helper functions
├── data/                # Data layer
│   ├── datasources/     # Data access
│   ├── models/          # Data models
│   └── repositories/    # Business logic
├── domain/              # Business rules
│   ├── entities/        # Pure models
│   └── repositories/    # Interfaces
└── presentation/        # UI layer
    ├── screens/         # Page screens
    ├── widgets/         # Reusable widgets
    └── providers/       # State management
```

### ❌ করবেন না: Scattered Files

```
lib/
├── store_screen.dart
├── category_screen.dart
├── StoreModel.dart
├── CatModel.dart
├── utils.dart
└── ... (Chaos!)
```

---

## 📛 Naming Conventions

### ✅ করুন: Clear, Descriptive Names

```dart
// ✅ GOOD
class StoreSetupScreen extends ConsumerStatefulWidget {}
Future<void> addCategory(Category category) async {}
final categoriesProvider = StateNotifierProvider<...>();
String validatePhoneNumber(String value) {}

// ❌ BAD
class SetupScreen extends ConsumerStatefulWidget {}
Future<void> add(cat) async {}
final provider = StateNotifierProvider<...>();
String validate(String value) {}
```

### ✅ করুন: Consistent Naming

```dart
// Variables
final storeNameController = TextEditingController();
final isLoading = false;
final categories = <Category>[];

// Functions
Future<void> saveStore() async {}
void updateUI() {}
String formatCurrency(double amount) {}

// Classes
class StoreModel {}
class CategorySetupScreen {}
class StoreRepository {}
```

### ✅ করুন: Meaningful Prefixes/Suffixes

```dart
// Prefixes
is* (boolean): isLoading, isValid
has* (boolean): hasError, hasData
can* (boolean): canSubmit, canDelete
_* (private): _buildForm(), _validateInput()

// Suffixes
*Provider (state): storeProvider, categoriesProvider
*Screen (page): StoreSetupScreen, CategorySetupScreen
*Model (data): CategoryModel, StoreModel
*Repository (data access): CategoryRepository, StoreRepository
```

---

## ⚠️ Error Handling

### ✅ করুন: Comprehensive Error Handling

```dart
Future<void> addCategory() async {
  try {
    // Validate input
    if (_categoryNameController.text.isEmpty) {
      throw Exception('ক্যাটেগরি নাম প্রয়োজন');
    }

    // Create entity
    final category = Category(
      id: const Uuid().v4(),
      name: _categoryNameController.text.trim(),
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );

    // Execute operation
    await ref.read(categoriesProvider.notifier).addCategory(category);

    // Show success
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('ক্যাটেগরি যুক্ত হয়েছে!'),
          backgroundColor: AppColors.success,
        ),
      );
    }

    // Clear form
    _categoryNameController.clear();

  } catch (e) {
    // Handle error
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('ত্রুটি: ${e.toString()}'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  } finally {
    // Cleanup
    if (mounted) {
      setState(() => _isLoading = false);
    }
  }
}
```

### ❌ করবেন না: Ignored Errors

```dart
// ❌ BAD - No error handling
Future<void> addCategory() async {
  final category = Category(...);
  await ref.read(categoriesProvider.notifier).addCategory(category);
  _categoryNameController.clear();
}

// ❌ BAD - Generic catch
try {
  // ...
} catch (e) {
  print(e);
}
```

---

## 🎯 State Management with Riverpod

### ✅ করুন: Proper Provider Usage

```dart
// Read once (one-time operation)
await ref.read(categoriesProvider.notifier).addCategory(category);

// Watch (rebuild on change)
final categories = ref.watch(categoriesProvider);

// Listen (side effects)
ref.listen(categoriesProvider, (previous, next) {
  print('Categories changed: $next');
});
```

### ✅ করুন: Proper StateNotifier

```dart
class CategoriesNotifier extends StateNotifier<List<Category>> {
  final Ref ref;
  final categoryRepository;

  CategoriesNotifier(this.ref, this.categoryRepository) : super([]) {
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    final categories = await categoryRepository.getAllCategories();
    state = categories;
  }

  Future<void> addCategory(Category category) async {
    await categoryRepository.addCategory(category);
    await _loadCategories();
  }
}
```

### ❌ করবেন না: Improper State Updates

```dart
// ❌ BAD - Mutating state
Future<void> addCategory(Category category) async {
  await categoryRepository.addCategory(category);
  state.add(category); // ❌ Direct mutation
}

// ❌ BAD - Not reloading
Future<void> deleteCategory(String id) async {
  await categoryRepository.deleteCategory(id);
  // ❌ Forgot to reload state
}
```

---

## 💾 Database Operations

### ✅ করুন: Prepared Statements

```dart
// ✅ GOOD - Using parameterized queries
final result = await db.query(
  DatabaseHelper.tableCategories,
  where: '${DatabaseHelper.colCategoryId} = ?',
  whereArgs: [id],
);

// ✅ GOOD - Parameterized insert
await db.insert(
  DatabaseHelper.tableCategories,
  category.toJson(),
  conflictAlgorithm: ConflictAlgorithm.replace,
);
```

### ❌ করবেন না: String Concatenation

```dart
// ❌ BAD - SQL Injection vulnerability!
final result = await db.rawQuery(
  'SELECT * FROM categories WHERE id = "$id"'
);
```

### ✅ করুন: Async Database Calls

```dart
// ✅ GOOD
Future<List<Category>> getAllCategories() async {
  final db = await databaseHelper.database;
  final result = await db.query(
    DatabaseHelper.tableCategories,
    orderBy: '${DatabaseHelper.colCategoryCreatedAt} DESC',
  );
  return result.map((json) => CategoryModel.fromJson(json)).toList();
}
```

### ✅ করুন: Proper Error Handling in DB

```dart
Future<void> saveStore(Store store) async {
  try {
    final db = await databaseHelper.database;
    await db.insert(
      DatabaseHelper.tableStore,
      store.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  } catch (e) {
    throw Exception('Failed to save store: $e');
  }
}
```

---

## 🎨 UI Development

### ✅ করুন: Reusable Widgets

```dart
// ✅ GOOD - Reusable button
class CustomElevatedButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool isLoading;

  const CustomElevatedButton({
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      child: isLoading 
        ? CircularProgressIndicator()
        : Text(label),
    );
  }
}

// ✅ Use it everywhere
CustomElevatedButton(
  label: 'সেভ করুন',
  onPressed: () => _handleSave(),
  isLoading: _isSaving,
);
```

### ❌ করবেন না: Inline Complex Widgets

```dart
// ❌ BAD - Repeated code
Widget build(BuildContext context) {
  return ElevatedButton(
    onPressed: () => _addCategory(),
    child: _isAdding 
      ? CircularProgressIndicator()
      : Text('ক্যাটেগরি যোগ করুন'),
  );
}

// ... repeat same button 5 times in different screens
```

### ✅ করুন: Consistent Spacing

```dart
// ✅ GOOD - Using Gap for spacing
Column(
  children: [
    Text('শিরোনাম'),
    const Gap(16),    // Consistent spacing
    TextField(),
    const Gap(20),
    CustomElevatedButton(...),
  ],
)
```

### ✅ করুন: Responsive Design

```dart
// ✅ GOOD - Responsive padding
Padding(
  padding: const EdgeInsets.symmetric(
    horizontal: 20,
    vertical: 24,
  ),
  child: child,
)

// ✅ GOOD - Flexible widgets
Row(
  children: [
    Container(width: 100),
    Expanded(child: widget),  // Takes remaining space
  ],
)
```

---

## 🧪 Testing

### ✅ করুন: Unit Tests

```dart
import 'package:test/test.dart';

void main() {
  test('Category name validation', () {
    // Arrange
    String categoryName = 'ইলেকট্রনিক্স';
    
    // Act
    String? error = validateCategoryName(categoryName);
    
    // Assert
    expect(error, isNull);
  });

  test('Empty category name should fail', () {
    // Arrange
    String categoryName = '';
    
    // Act
    String? error = validateCategoryName(categoryName);
    
    // Assert
    expect(error, 'ক্যাটেগরি নাম প্রয়োজন');
  });
}
```

### ✅ করুন: Widget Tests

```dart
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Store setup form displays all fields', 
    (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    
    expect(find.text('স্টোরের নাম'), findsOneWidget);
    expect(find.text('মালিকের নাম'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);
  });
}
```

---

## 🔄 Common Patterns

### Pattern 1: Validation Function

```dart
String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'ইমেইল প্রয়োজন';
  }
  if (!value.contains('@')) {
    return 'বৈধ ইমেইল প্রবেশ করুন';
  }
  return null; // No error
}
```

### Pattern 2: Form Submission

```dart
Future<void> _handleSubmit() async {
  // Validate
  if (!_formKey.currentState!.validate()) return;
  
  setState(() => _isLoading = true);
  
  try {
    // Create entity
    final store = Store(...);
    
    // Save
    await ref.read(storeProvider.notifier).createStore(store);
    
    // Show success
    _showSuccessMessage();
    
    // Navigate
    _navigateNext();
  } catch (e) {
    _showErrorMessage(e);
  } finally {
    setState(() => _isLoading = false);
  }
}
```

### Pattern 3: List CRUD

```dart
// Create
Future<void> addItem(Item item) async {
  await repository.add(item);
  await _loadItems();
}

// Read
Future<void> _loadItems() async {
  final items = await repository.getAll();
  state = items;
}

// Update
Future<void> updateItem(Item item) async {
  await repository.update(item);
  await _loadItems();
}

// Delete
Future<void> deleteItem(String id) async {
  await repository.delete(id);
  await _loadItems();
}
```

---

## ⚡ Performance

### ✅ করুন: Efficient Queries

```dart
// ✅ GOOD - Only get what you need
final result = await db.query(
  DatabaseHelper.tableCategories,
  columns: ['id', 'name'],  // Only needed columns
  orderBy: '${DatabaseHelper.colCategoryCreatedAt} DESC',
  limit: 10,  // Pagination
);
```

### ✅ করুন: Lazy Loading

```dart
// ✅ GOOD - Load data on demand
class CategoryListScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(categoriesProvider);
    // Only load when screen is visible
  }
}
```

### ❌ করবেন না: Excessive Rebuilds

```dart
// ❌ BAD - Rebuild on every state change
ref.watch(storeProvider);
ref.watch(categoriesProvider);
ref.watch(unitsProvider);
// All rebuild together!
```

---

## 🔒 Security

### ✅ করুন: Validate All Input

```dart
// ✅ GOOD - Validate before using
String? validatePhoneNumber(String? value) {
  if (value == null || value.isEmpty) {
    return 'ফোন নম্বর প্রয়োজন';
  }
  if (value.length < 10) {
    return 'বৈধ ফোন নম্বর প্রবেশ করুন';
  }
  return null;
}
```

### ✅ করুন: Secure Sensitive Data

```dart
// ✅ GOOD - Don't log sensitive data
// ❌ DON'T: print('User password: $password');
print('User authenticated successfully');
```

### ✅ করুন: Handle Exceptions Gracefully

```dart
// ✅ GOOD - Generic error message to user
try {
  await repository.saveStore(store);
} catch (e) {
  showError('ত্রুটি হয়েছে। দয়া করে পুনরায় চেষ্টা করুন।');
}
```

---

## 📝 Comments & Documentation

### ✅ করুন: Meaningful Comments

```dart
/// Adds a new category to the database
/// 
/// Throws [Exception] if category name is empty
/// Returns [Future<void>] that completes when saved
Future<void> addCategory(Category category) async {
  // Validate category
  if (category.name.isEmpty) {
    throw Exception('ক্যাটেগরি নাম খালি থাকতে পারে না');
  }
  
  // Save to database
  await database.add(category);
  
  // Update state
  await _loadCategories();
}
```

### ❌ করবেন না: Useless Comments

```dart
// ❌ BAD - Obvious comment
final name = 'Store'; // Set name to 'Store'

// ❌ BAD - Outdated comment
// Save to Firebase  (কিন্তু ব্যবহার করছি SQLite)
await database.save(store);
```

---

## 🎯 Summary Checklist

```
Code Quality
☐ Clean Architecture followed
☐ Single Responsibility Principle
☐ DRY (Don't Repeat Yourself)
☐ Meaningful names
☐ Proper error handling
☐ No dead code

Performance
☐ Efficient database queries
☐ Proper state management
☐ No unnecessary rebuilds
☐ Image optimization

Security
☐ Input validation
☐ No sensitive data logging
☐ Proper error messages

UI/UX
☐ Consistent design
☐ Responsive layout
☐ Accessibility
☐ Loading states

Testing
☐ Unit tests
☐ Widget tests
☐ Integration tests
```

---

**আপনার কোড পরিচ্ছন্ন এবং সুন্দর রাখুন! ✨**
