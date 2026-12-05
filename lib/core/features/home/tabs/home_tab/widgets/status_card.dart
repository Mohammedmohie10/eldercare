import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/custom_elevated_button.dart';
import 'package:flutter/material.dart';

// الحالات التلاتة للكارت
enum StatusKind { normal, alert, acked }

class StatusCard extends StatelessWidget {
  final StatusKind kind;
  final String badge; // نص الشارة الصغيرة
  final String title;
  final String description;
  final String? buttonText; // لو اتبعت، بيظهر زرار
  final VoidCallback? onButtonTap;

  const StatusCard({
    super.key,
    this.kind = StatusKind.normal,
    required this.badge,
    required this.title,
    required this.description,
    this.buttonText,
    this.onButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    // ألوان كل حالة
    final List<Color> gradient;
    final Color buttonColor;
    final Color dotColor;

    switch (kind) {
      case StatusKind.alert:
        gradient = [AppColors.redColor, AppColors.redDarkColor];
        buttonColor = AppColors.redDarkColor;
        dotColor = AppColors.whiteColor;
      case StatusKind.acked:
        gradient = [AppColors.greenColor, AppColors.greenDarkColor];
        buttonColor = AppColors.greenColor;
        dotColor = AppColors.greenLightColor;
      case StatusKind.normal:
        gradient = [AppColors.primaryColor, AppColors.primaryDarkColor];
        buttonColor = AppColors.primaryColor;
        dotColor = AppColors.greenLightColor;
    }

    return Container(
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: gradient,
        ),
      ),
      child: Stack(
        children: [
          // الزخرفة: أيقونة واي فاي كبيرة وباهتة في الركن
          const PositionedDirectional(
            top: -30,
            end: -30,
            child: Icon(
              Icons.wifi,
              size: 170,
              color: AppColors.whiteGlassColor,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.whiteGlassColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: dotColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(badge, style: AppStyles.badgeText),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Text(title, style: AppStyles.statusTitle),
                const SizedBox(height: 8),
                Text(description, style: AppStyles.statusDescription),
                if (buttonText != null) ...[
                  const SizedBox(height: 18),
                  CustomElevatedButton(
                    text: buttonText!,
                    backgroundColor: AppColors.whiteColor,
                    textStyle:
                        AppStyles.button.copyWith(color: buttonColor),
                    onPressed: onButtonTap ?? () {},
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}