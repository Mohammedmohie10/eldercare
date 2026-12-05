import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class AlertStepTile extends StatelessWidget {
  final int number;
  final String title;
  final String subtitle;

  const AlertStepTile({
    super.key,
    required this.number,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 14,
            backgroundColor: AppColors.primaryDarkColor,
            child: Text(
              '$number',
              style: AppStyles.badgeText,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppStyles.cardTitle),
                const SizedBox(height: 2),
                Text(subtitle, style: AppStyles.small),
              ],
            ),
          ),
        ],
      ),
    );
  }
}