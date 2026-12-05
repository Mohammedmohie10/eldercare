import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class FamilyMemberTile extends StatelessWidget {
  final String name;
  final String subtitle;
  final Color avatarColor;
  final bool isActive;

  const FamilyMemberTile({
    super.key,
    required this.name,
    required this.subtitle,
    this.avatarColor = AppColors.primaryDarkColor,
    this.isActive = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: avatarColor,
            child: Text(
              name.characters.first,
              style: AppStyles.button,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: AppStyles.cardTitle),
                const SizedBox(height: 2),
                Text(subtitle, style: AppStyles.small),
              ],
            ),
          ),
          isActive
              ? const StatusBadge(label: 'نشط')
              : const StatusBadge(
                  label: 'معلّق',
                  color: AppColors.yellowColor,
                  backgroundColor: AppColors.yellowSoftColor,
                ),
        ],
      ),
    );
  }
}