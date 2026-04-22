import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:uuid/uuid.dart';
import '../../../generated_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/store.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_elevated_button.dart';
import '../../providers/setup_providers.dart';

class StoreSetupScreen extends ConsumerStatefulWidget {
  const StoreSetupScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<StoreSetupScreen> createState() => _StoreSetupScreenState();
}

class _StoreSetupScreenState extends ConsumerState<StoreSetupScreen> {
  late TextEditingController _storeNameController;
  late TextEditingController _ownerNameController;
  late TextEditingController _phoneNumberController;
  late TextEditingController _addressController;
  late TextEditingController _taxRateController;
  
  String _selectedCurrency = 'BDT';
  bool _isLoading = false;
  final _formKey = GlobalKey<FormState>();

  final List<String> _currencies = ['BDT', 'USD', 'INR', 'EUR', 'GBP'];

  @override
  void initState() {
    super.initState();
    _storeNameController = TextEditingController();
    _ownerNameController = TextEditingController();
    _phoneNumberController = TextEditingController();
    _addressController = TextEditingController();
    _taxRateController = TextEditingController(text: '0');
  }

  @override
  void dispose() {
    _storeNameController.dispose();
    _ownerNameController.dispose();
    _phoneNumberController.dispose();
    _addressController.dispose();
    _taxRateController.dispose();
    super.dispose();
  }

  Future<void> _handleStoreSetup() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      final store = Store(
        id: const Uuid().v4(),
        name: _storeNameController.text.trim(),
        ownerName: _ownerNameController.text.trim(),
        phoneNumber: _phoneNumberController.text.trim(),
        address: _addressController.text.trim(),
        currency: _selectedCurrency,
        taxRate: double.tryParse(_taxRateController.text) ?? 0,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await ref.read(storeProvider.notifier).createStore(store);

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(l10n.storeCreatedSuccess),
            backgroundColor: AppColors.success,
            duration: const Duration(seconds: 2),
          ),
        );
        
        // Navigate to next screen
        Navigator.of(context).pushNamedAndRemoveUntil(
          '/setup/categories',
          (route) => false,
        );
      }
    } catch (e) {
      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.error}: ${e.toString()}'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  String? _validateStoreName(String? value) {
    final l10n = AppLocalizations.of(context);
    if (value == null || value.isEmpty) {
      return l10n.validationRequired;
    }
    if (value.length < 2) {
      return l10n.validationMinLength(2);
    }
    return null;
  }

  String? _validateOwnerName(String? value) {
    final l10n = AppLocalizations.of(context);
    if (value == null || value.isEmpty) {
      return l10n.validationRequired;
    }
    if (value.length < 2) {
      return l10n.validationMinLength(2);
    }
    return null;
  }

  String? _validatePhoneNumber(String? value) {
    final l10n = AppLocalizations.of(context);
    if (value == null || value.isEmpty) {
      return l10n.validationRequired;
    }
    if (value.length < 10) {
      return l10n.validationInvalidPhone;
    }
    return null;
  }

  String? _validateAddress(String? value) {
    final l10n = AppLocalizations.of(context);
    if (value == null || value.isEmpty) {
      return l10n.validationRequired;
    }
    if (value.length < 5) {
      return l10n.validationMinLength(5);
    }
    return null;
  }

  String? _validateTaxRate(String? value) {
    final l10n = AppLocalizations.of(context);
    if (value == null || value.isEmpty) {
      return null; // Optional
    }
    final taxRate = double.tryParse(value);
    if (taxRate == null) {
      return l10n.validationInvalidNumber;
    }
    if (taxRate < 0 || taxRate > 100) {
      return l10n.validationTaxRange;
    }
    return null;
  }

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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.storeSetupTitle),
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Center(
                child: Column(
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.store,
                        size: 40,
                        color: AppColors.primary,
                      ),
                    ),
                    const Gap(16),
                    Text(
                      l10n.storeSetupSubtitle,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: AppColors.black,
                      ),
                    ),
                    const Gap(8),
                    Text(
                      l10n.storeSetupDescription,
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.gray500,
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(32),

              // Store Name
              CustomTextField(
                label: l10n.storeName,
                hint: l10n.storeNameHint,
                controller: _storeNameController,
                validator: _validateStoreName,
                prefixIcon: const Icon(Icons.store, color: AppColors.primary),
              ),
              const Gap(20),

              // Owner Name
              CustomTextField(
                label: l10n.ownerName,
                hint: l10n.ownerNameHint,
                controller: _ownerNameController,
                validator: _validateOwnerName,
                prefixIcon: const Icon(Icons.person, color: AppColors.primary),
              ),
              const Gap(20),

              // Phone Number
              CustomTextField(
                label: l10n.phoneNumber,
                hint: l10n.phoneNumberHint,
                controller: _phoneNumberController,
                keyboardType: TextInputType.phone,
                validator: _validatePhoneNumber,
                prefixIcon: const Icon(Icons.phone, color: AppColors.primary),
              ),
              const Gap(20),

              // Address
              CustomTextField(
                label: l10n.address,
                hint: l10n.addressHint,
                controller: _addressController,
                maxLines: 3,
                validator: _validateAddress,
                prefixIcon: const Icon(Icons.location_on, color: AppColors.primary),
              ),
              const Gap(20),

              // Currency Selection
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.currency,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.gray700,
                    ),
                  ),
                  const Gap(8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.borderLight),
                      borderRadius: BorderRadius.circular(8),
                      color: AppColors.gray50,
                    ),
                    child: DropdownButton<String>(
                      value: _selectedCurrency,
                      isExpanded: true,
                      underline: const SizedBox(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          setState(() => _selectedCurrency = newValue);
                        }
                      },
                      items: _currencies
                          .map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            _getCurrencyLabel(value),
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
              const Gap(20),

              // Tax Rate
              CustomTextField(
                label: l10n.taxRate,
                hint: l10n.taxRateHint,
                controller: _taxRateController,
                keyboardType: TextInputType.number,
                validator: _validateTaxRate,
                prefixIcon: const Icon(Icons.percent, color: AppColors.primary),
                suffixIcon: const Padding(
                  padding: EdgeInsets.only(right: 12),
                  child: Icon(Icons.info_outline, color: AppColors.gray400, size: 18),
                ),
              ),
              const Gap(32),

              // Submit Button
              CustomElevatedButton(
                label: l10n.createStore,
                onPressed: _handleStoreSetup,
                isLoading: _isLoading,
              ),
              const Gap(16),

              // Info Card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.05),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.2),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.info,
                      color: AppColors.primary,
                      size: 20,
                    ),
                    const Gap(12),
                    Expanded(
                      child: Text(
                        l10n.storeSetupInfo,
                        style: TextStyle(
                          fontSize: 12,
                          color: AppColors.gray600,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
