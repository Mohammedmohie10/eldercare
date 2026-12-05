import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:flutter/material.dart';

class TimelineTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isAlert; // لو true الدايرة حمرا
  final bool isLast; // لو true مفيش خط تحتها

  const TimelineTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.isAlert = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    final dotColor = isAlert ? AppColors.redColor : AppColors.primaryColor;
    final dotBackground =
        isAlert ? AppColors.redSoftColor : AppColors.primarySoftColor;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // الدايرة والخط اللي نازل منها
          Column(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: dotBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 16, color: dotColor),
              ),
              if (!isLast)
                Expanded(
                  child: Container(width: 2, color: AppColors.lineColor),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppStyles.cardTitle),
                  const SizedBox(height: 2),
                  Text(subtitle, style: AppStyles.small),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}