import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:uuid/uuid.dart';
import '../../../generated_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../domain/entities/unit.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_elevated_button.dart';
import '../../providers/setup_providers.dart';

class UnitSetupScreen extends ConsumerStatefulWidget {
  const UnitSetupScreen({Key? key}) : super(key: key);

  @override
  ConsumerState<UnitSetupScreen> createState() => _UnitSetupScreenState();
}

class _UnitSetupScreenState extends ConsumerState<UnitSetupScreen> {
  late TextEditingController _unitNameController;
  late TextEditingController _shortNameController;
  late TextEditingController _descriptionController;
  bool _isAddingUnit = false;
  final _formKey = GlobalKey<FormState>();

  final List<Map<String, String>> _defaultUnits = [
    {'name': 'Piece', 'shortName': 'pcs'},
    {'name': 'Kilogram', 'shortName': 'kg'},
    {'name': 'Liter', 'shortName': 'l'},
    {'name': 'Meter', 'shortName': 'm'},
    {'name': 'Dozen', 'shortName': 'dz'},
    {'name': 'Box', 'shortName': 'box'},
  ];

  @override
  void initState() {
    super.initState();
    _unitNameController = TextEditingController();
    _shortNameController = TextEditingController();
    _descriptionController = TextEditingController();
  }

  @override
  void dispose() {
    _unitNameController.dispose();
    _shortNameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _addUnit() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() => _isAddingUnit = true);

    try {
      final unit = Unit(
        id: const Uuid().v4(),
        name: _unitNameController.text.trim(),
        shortName: _shortNameController.text.trim(),
        description: _descriptionController.text.trim().isNotEmpty
            ? _descriptionController.text.trim()
            : null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      await ref.read(unitsProvider.notifier).addUnit(unit);

      _unitNameController.clear();
      _shortNameController.clear();
      _descriptionController.clear();

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.addUnit} - সফল!'),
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
        setState(() => _isAddingUnit = false);
      }
    }
  }

  Future<void> _addDefaultUnits() async {
    try {
      for (var unitData in _defaultUnits) {
        final unit = Unit(
          id: const Uuid().v4(),
          name: unitData['name']!,
          shortName: unitData['shortName']!,
          description: null,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await ref.read(unitsProvider.notifier).addUnit(unit);
      }

      if (mounted) {
        final l10n = AppLocalizations.of(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('${l10n.defaultUnits} - সফল!'),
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
    }
  }

  void _deleteUnit(String id) {
    final l10n = AppLocalizations.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.unitSetup),
        content: Text(l10n.confirmDelete),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              ref.read(unitsProvider.notifier).deleteUnit(id);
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

  String? _validateUnitName(String? value) {
    final l10n = AppLocalizations.of(context);
    if (value == null || value.isEmpty) {
      return l10n.validationRequired;
    }
    if (value.length < 2) {
      return l10n.validationMinLength(2);
    }
    return null;
  }

  String? _validateShortName(String? value) {
    final l10n = AppLocalizations.of(context);
    if (value == null || value.isEmpty) {
      return l10n.validationRequired;
    }
    if (value.length < 1 || value.length > 10) {
      return l10n.shortNameValidation;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final units = ref.watch(unitsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.unitSetup),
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
                      Icons.straighten,
                      color: AppColors.primary,
                      size: 24,
                    ),
                    const Gap(12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.addUnit,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.black,
                            ),
                          ),
                          const Gap(4),
                          Text(
                            l10n.addUnitDescription,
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

              // Add Unit Form
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    CustomTextField(
                      label: l10n.unitName,
                      hint: l10n.unitNameHint,
                      controller: _unitNameController,
                      validator: _validateUnitName,
                      prefixIcon: const Icon(
                        Icons.straighten,
                        color: AppColors.primary,
                      ),
                    ),
                    const Gap(16),
                    CustomTextField(
                      label: l10n.shortName,
                      hint: l10n.shortNameHint,
                      controller: _shortNameController,
                      validator: _validateShortName,
                      prefixIcon: const Icon(
                        Icons.text_fields,
                        color: AppColors.primary,
                      ),
                    ),
                    const Gap(16),
                    CustomTextField(
                      label: l10n.description,
                      hint: l10n.descriptionHint,
                      controller: _descriptionController,
                      maxLines: 2,
                      prefixIcon: const Icon(
                        Icons.description,
                        color: AppColors.primary,
                      ),
                    ),
                    const Gap(20),
                    Row(
                      children: [
                        Expanded(
                          child: CustomElevatedButton(
                            label: l10n.addUnit,
                            onPressed: _addUnit,
                            isLoading: _isAddingUnit,
                          ),
                        ),
                        const Gap(12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _addDefaultUnits,
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(
                                color: AppColors.primary,
                                width: 1.5,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                            ),
                            child: Text(
                              l10n.defaultUnits,
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Gap(32),

              // Units List
              if (units.isNotEmpty) ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${l10n.unitSetup} (${units.length})',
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
                  itemCount: units.length,
                  separatorBuilder: (_, __) => const Gap(8),
                  itemBuilder: (context, index) {
                    final unit = units[index];
                    return Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        border: Border.all(color: AppColors.borderLight),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Icon(
                              Icons.straighten,
                              color: AppColors.primary,
                              size: 20,
                            ),
                          ),
                          const Gap(12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      unit.name,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.black,
                                      ),
                                    ),
                                    const Gap(8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            AppColors.secondary.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text(
                                        unit.shortName,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                if (unit.description != null) ...[
                                  const Gap(4),
                                  Text(
                                    unit.description!,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 12,
                                      color: AppColors.gray500,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => _deleteUnit(unit.id),
                            icon: const Icon(
                              Icons.delete_outline,
                              color: AppColors.error,
                              size: 20,
                            ),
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
                        Icons.straighten,
                        size: 48,
                        color: AppColors.gray300,
                      ),
                      const Gap(16),
                      Text(
                        l10n.noUnits,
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
