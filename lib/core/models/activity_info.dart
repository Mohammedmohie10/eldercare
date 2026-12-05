import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class ActivityInfo {
  final String label;
  final IconData icon;
  final Color color;

  const ActivityInfo({
    required this.label,
    required this.icon,
    required this.color,
  });

  // الترتيب اللي بيتعرض بيه توزيع النشاط في السجل
  static const List<String> order = ['WALK', 'JUMP', 'IDLE', 'SIT', 'STAND'];

  // أي نوع مش معروف بيتعرض بنفسه بدل ما التطبيق يقع
  static ActivityInfo of(String type) {
    switch (type) {
      case 'WALK':
        return const ActivityInfo(
          label: 'مشي',
          icon: Icons.directions_walk,
          color: AppColors.walkColor,
        );
      case 'SIT':
        return const ActivityInfo(
          label: 'جلوس',
          icon: Icons.event_seat_outlined,
          color: AppColors.sitColor,
        );
      case 'STAND':
        return const ActivityInfo(
          label: 'وقوف',
          icon: Icons.accessibility_new,
          color: AppColors.standColor,
        );
      case 'IDLE':
        return const ActivityInfo(
          label: 'خمول',
          icon: Icons.pause_circle_outline,
          color: AppColors.idleColor,
        );
      case 'JUMP':
        return const ActivityInfo(
          label: 'قفز',
          icon: Icons.sports_gymnastics,
          color: AppColors.jumpColor,
        );
      default:
        return ActivityInfo(
          label: type,
          icon: Icons.help_outline,
          color: AppColors.greyColor,
        );
    }
  }
}