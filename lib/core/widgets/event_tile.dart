import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class EventTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final IconData icon;
  final String? routeName; // لو اتبعت، الصف بيفتح الشاشة دي
  final bool isAlert; // لو true الشكل أحمر لافت
  final String? badgeText; // الشارة الحمرا (زي 87%) للتنبيه

  const EventTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.icon,
    this.routeName,
    this.isAlert = false,
    this.badgeText,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.whiteColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: routeName == null
            ? null
            : () => Navigator.pushNamed(context, routeName!),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: isAlert ? AppColors.redSoftColor : AppColors.lineColor,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: isAlert
                      ? AppColors.redColor
                      : AppColors.primarySoftColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: isAlert
                      ? AppColors.whiteColor
                      : AppColors.primaryColor,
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
              const SizedBox(width: 8),
              // التنبيه بيعرض الشارة بدل الوقت
              if (isAlert && badgeText != null)
                StatusBadge(
                  label: badgeText!,
                  color: AppColors.whiteColor,
                  backgroundColor: AppColors.redColor,
                )
              else
                Text(time, style: AppStyles.small),
              // السهم بيظهر بس لو الصف بيتفتح
              if (routeName != null)
                const Icon(Icons.chevron_right, color: AppColors.greyColor),
            ],
          ),
        ),
      ),
    );
  }
}