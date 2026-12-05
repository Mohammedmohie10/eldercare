import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../utils/app_styles.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final String actionLabel;
  final IconData? actionIcon;
  final VoidCallback? onTap;

  const SectionHeader({
    super.key,
    required this.title,
    required this.actionLabel,
    this.actionIcon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: AppStyles.sectionTitle),
        TextButton(
          onPressed: onTap ?? () {},
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (actionIcon != null) ...[
                Icon(actionIcon, size: 18, color: AppColors.primaryColor),
                const SizedBox(width: 4),
              ],
              Text(actionLabel, style: AppStyles.link),
            ],
          ),
        ),
      ],
    );
  }
}