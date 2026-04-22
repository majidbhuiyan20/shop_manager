import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:uuid/uuid.dart';
import '../../../generated_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/supplier.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_elevated_button.dart';
import '../../providers/setup_providers.dart';

class SupplierSetupScreen extends ConsumerStatefulWidget {
  const SupplierSetupScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<SupplierSetupScreen> createState() =>
      _SupplierSetupScreenState();
}

class _SupplierSetupScreenState extends ConsumerState<SupplierSetupScreen> {
  late TextEditingController _supplierNameController;
  late TextEditingController _companyNameController;
  late TextEditingController _phoneNumberController;
  late TextEditingController _emailController;
  late TextEditingController _addressController;
  late TextEditingController _categoriesController;
  bool _isAddingSupplier = false;
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _supplierNameController = TextEditingController();
    _companyNameController = TextEditingController();
    _phoneNumberController = TextEditingController();
    _emailController = TextEditingController();
    _addressController = TextEditingController();
    _categoriesController = TextEditingController();
  }

  @override
  void dispose() {
    _supplierNameController.dispose();
    _companyNameController.dispose();
    _phoneNumberController.dispose();
    _emailController.dispose();
    _addressController.dispose();
    _categoriesController.dispose();
    super.dispose();
  }

  Future<void> _addSupplier() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isAddingSupplier = true);

    try {
      final supplier = Supplier(
        id: const Uuid().v4(),
        name: _supplierNameController.text.trim(),
        companyName: _companyNameController.text.trim(),
        phoneNumber: _phoneNumberController.text.trim(),
        email: _emailController.text.trim().isNotEmpty
            ? _emailController.text.trim()
            : null,
        address: _addressController.text.trim(),
        productCategories: _categoriesController.text.trim().split(','),
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await ref.read(suppliersProvider.notifier).addSupplier(supplier);

      _supplierNameController.clear();
      _companyNameController.clear();
      _phoneNumberController.clear();
      _emailController.clear();
      _addressController.clear();
      _categoriesController.clear();

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.addSupplier} - সফল!'),
            backgroundColor: AppColors.success,
            duration: const Duration(seconds: 1),
          ),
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
        setState(() => _isAddingSupplier = false);
      }
    }
  }

  void _deleteSupplier(String id) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.supplierSetup),
        content: Text(l10n.confirmDelete),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              ref.read(suppliersProvider.notifier).deleteSupplier(id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(l10n.delete),
                  backgroundColor: AppColors.success,
                  duration: const Duration(seconds: 1),
                ),
              );
            },
            child: Text(
              l10n.delete,
              style: const TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  String? _validateSupplierName(String? value) {
    final l10n = AppLocalizations.of(context);
    if (value == null || value.isEmpty) {
      return l10n.validationRequired;
    }
    if (value.length < 2) {
      return l10n.validationMinLength(2);
    }
    return null;
  }

  String? _validateCompanyName(String? value) {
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

  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    final l10n = AppLocalizations.of(context);
    const emailRegex = r'^[^@]+@[^@]+\.[^@]+$';
    if (!RegExp(emailRegex).hasMatch(value)) {
      return l10n.validationInvalidEmail;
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final suppliers = ref.watch(suppliersProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.supplierSetup),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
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
                    Icon(
                      Icons.local_shipping,
                      color: AppColors.primary,
                      size: 24,
                    ),
                    const Gap(12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.addSupplier,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black,
                            ),
                          ),
                          const Gap(4),
                          Text(
                            'আপনার সরবরাহকারী যোগ করুন',
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.gray600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Gap(20),

              // Add Supplier Form
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      label: l10n.supplierName,
                      hint: l10n.supplierNameHint,
                      controller: _supplierNameController,
                      validator: _validateSupplierName,
                      prefixIcon: const Icon(
                        Icons.person,
                        color: AppColors.primary,
                      ),
                    ),
                    const Gap(16),
                    CustomTextField(
                      label: l10n.companyName,
                      hint: l10n.companyNameHint,
                      controller: _companyNameController,
                      validator: _validateCompanyName,
                      prefixIcon: const Icon(
                        Icons.business,
                        color: AppColors.primary,
                      ),
                    ),
                    const Gap(16),
                    CustomTextField(
                      label: l10n.phoneNumber,
                      hint: l10n.phoneNumberHint,
                      controller: _phoneNumberController,
                      keyboardType: TextInputType.phone,
                      validator: _validatePhoneNumber,
                      prefixIcon: const Icon(
                        Icons.phone,
                        color: AppColors.primary,
                      ),
                    ),
                    const Gap(16),
                    CustomTextField(
                      label: l10n.email,
                      hint: l10n.emailHint,
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      validator: _validateEmail,
                      prefixIcon: const Icon(
                        Icons.email,
                        color: AppColors.primary,
                      ),
                    ),
                    const Gap(16),
                    CustomTextField(
                      label: 'ঠিকানা',
                      hint: 'সরবরাহকারীর সম্পূর্ণ ঠিকানা',
                      controller: _addressController,
                      maxLines: 2,
                      validator: _validateAddress,
                      prefixIcon: const Icon(
                        Icons.location_on,
                        color: AppColors.primary,
                      ),
                    ),
                    const Gap(16),
                    CustomTextField(
                      label: l10n.productCategories,
                      hint: 'ক্যাটাগরি (comma দ্বারা আলাদা করুন)',
                      controller: _categoriesController,
                      maxLines: 2,
                      prefixIcon: const Icon(
                        Icons.category,
                        color: AppColors.primary,
                      ),
                    ),
                    const Gap(20),
                    CustomElevatedButton(
                      label: l10n.addSupplier,
                      onPressed: _addSupplier,
                      isLoading: _isAddingSupplier,
                    ),
                  ],
                ),
              ),
              const Gap(32),

              // Suppliers List
              if (suppliers.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${l10n.supplierSetup} (${suppliers.length})',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppColors.black,
                      ),
                    ),
                  ],
                ),
                const Gap(12),
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: suppliers.length,
                  separatorBuilder: (_, __) => const Gap(8),
                  itemBuilder: (context, index) {
                    final supplier = suppliers[index];
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(color: AppColors.borderLight),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: AppColors.primary.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(
                                  Icons.local_shipping,
                                  color: AppColors.primary,
                                  size: 20,
                                ),
                              ),
                              const Gap(12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      supplier.name,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.black,
                                      ),
                                    ),
                                    Text(
                                      supplier.companyName,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: AppColors.gray500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () =>
                                    _deleteSupplier(supplier.id),
                                icon: const Icon(
                                  Icons.delete_outline,
                                  color: AppColors.error,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                          const Gap(8),
                          Row(
                            children: [
                              Icon(Icons.phone, size: 14, color: AppColors.gray500),
                              const Gap(4),
                              Text(
                                supplier.phoneNumber,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.gray600,
                                ),
                              ),
                              const Gap(16),
                              if (supplier.email != null) ...[
                                Icon(Icons.email, size: 14, color: AppColors.gray500),
                                const Gap(4),
                                Text(
                                  supplier.email!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.gray600,
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const Gap(8),
                          Row(
                            children: [
                              Icon(Icons.location_on,
                                  size: 14, color: AppColors.gray500),
                              const Gap(4),
                              Expanded(
                                child: Text(
                                  supplier.address,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AppColors.gray600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ] else ...[
                Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.local_shipping,
                        size: 48,
                        color: AppColors.gray300,
                      ),
                      const Gap(16),
                      Text(
                        'কোনো সরবরাহকারী নেই',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.gray500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
