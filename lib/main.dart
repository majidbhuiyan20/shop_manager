import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'generated_l10n/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'presentation/screens/setup/store_setup_screen.dart';
import 'presentation/screens/product/product_setup_screen.dart';
import 'presentation/screens/product/add_product_screen.dart';
import 'presentation/screens/product/stock_adjustment_screen.dart';
import 'presentation/screens/purchase/purchase_entry_screen.dart';
import 'presentation/screens/purchase/supplier_payment_screen.dart';
import 'presentation/providers/setup_providers.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final store = ref.watch(storeProvider);

    return MaterialApp(
      title: 'Shop Manager - POS & Inventory',
      theme: AppTheme.lightTheme,
      locale: const Locale('en'), // Change to 'bn', 'ar', or 'ur'
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: store == null ? const StoreSetupScreen() : const SplashScreen(),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/products':
            return MaterialPageRoute(
              builder: (_) => const ProductSetupScreen(),
            );
          case '/products/add':
            return MaterialPageRoute(
              builder: (_) => const AddProductScreen(),
            );
          case '/products/edit':
            final productId = settings.arguments as String?;
            return MaterialPageRoute(
              builder: (_) => AddProductScreen(productId: productId),
            );
          case '/products/adjust':
            final productId = settings.arguments as String;
            return MaterialPageRoute(
              builder: (_) => StockAdjustmentScreen(productId: productId),
            );
          case '/purchases/entry':
            return MaterialPageRoute(
              builder: (_) => const PurchaseEntryScreen(),
            );
          case '/purchases/payment':
            final supplierId = settings.arguments as String?;
            return MaterialPageRoute(
              builder: (_) => SupplierPaymentScreen(supplierId: supplierId),
            );
          default:
            return null;
        }
      },
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.store, size: 80, color: Colors.green),
            const SizedBox(height: 20),
            Text(
              AppLocalizations.of(context).appTitle,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              AppLocalizations.of(context).appDescription,
              style: const TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
