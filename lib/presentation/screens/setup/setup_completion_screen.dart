import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import '../../../generated_l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../widgets/custom_elevated_button.dart';

class SetupCompletionScreen extends StatelessWidget {
  const SetupCompletionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Success Icon
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: const Icon(
                    Icons.check_circle,
                    size: 60,
                    color: AppColors.success,
                  ),
                ),
              ),
              const Gap(32),

              // Success Message
              Text(
                l10n.setupComplete,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: AppColors.black,
                ),
              ),
              const Gap(16),

              Text(
                'আপনার দোকান এখন সম্পূর্ণভাবে সেটআপ হয়েছে। আপনি এখন বিক্রয় শুরু করতে প্রস্তুত।',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.gray600,
                  height: 1.5,
                ),
              ),
              const Gap(40),

              // Info Cards
              _InfoCard(
                icon: Icons.store,
                title: l10n.storeName,
                description: 'আপনার স্টোর প্রোফাইল সেটআপ হয়েছে',
              ),
              const Gap(12),
              _InfoCard(
                icon: Icons.category,
                title: l10n.categorySetup,
                description: 'পণ্যের ক্যাটেগরি যুক্ত হয়েছে',
              ),
              const Gap(12),
              _InfoCard(
                icon: Icons.straighten,
                title: l10n.unitSetup,
                description: 'পরিমাপের একক সেটআপ হয়েছে',
              ),
              const Gap(12),
              _InfoCard(
                icon: Icons.local_shipping,
                title: l10n.supplierSetup,
                description: 'সরবরাহকারী তথ্য যুক্ত হয়েছে',
              ),

              const Spacer(),

              // Action Buttons
              CustomElevatedButton(
                label: l10n.getStarted,
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    '/home',
                    (route) => false,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _InfoCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.gray50,
        border: Border.all(color: AppColors.borderLight),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: AppColors.primary,
              size: 24,
            ),
          ),
          const Gap(16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.black,
                  ),
                ),
                const Gap(4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.gray600,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.check_circle,
            color: AppColors.success,
            size: 20,
          ),
        ],
      ),
    );
  }
}
