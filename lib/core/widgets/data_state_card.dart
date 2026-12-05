import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/app_card.dart';
import 'package:eldersafe_app/core/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';

// بيظهر أثناء التحميل. السيرفر ممكن يكون نايم فبنقول كده.
class LoadingCard extends StatelessWidget {
  final String message;
  final String? hint;

  const LoadingCard({
    super.key,
    this.message = 'جاري تحميل البيانات…',
    this.hint = 'لو السيرفر كان نايم ممكن ياخد لحظات',
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(strokeWidth: 3),
          ),
          const SizedBox(height: 14),
          Text(message, style: AppStyles.cardTitle),
          if (hint != null) ...[
            const SizedBox(height: 4),
            Text(hint!, style: AppStyles.small, textAlign: TextAlign.center),
          ],
        ],
      ),
    );
  }
}

// بيظهر لو التحميل فشل بعد كل المحاولات
class ErrorCard extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const ErrorCard({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const Icon(Icons.cloud_off, size: 36, color: AppColors.greyColor),
          const SizedBox(height: 12),
          Text(
            message,
            style: AppStyles.cardTitle,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          CustomElevatedButton(text: 'إعادة المحاولة', onPressed: onRetry),
        ],
      ),
    );
  }
}