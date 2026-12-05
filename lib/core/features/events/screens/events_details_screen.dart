import 'package:eldersafe_app/core/features/events/widgets/score_ring.dart';
import 'package:eldersafe_app/core/features/events/widgets/timeline_tile.dart';
import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/providers/fall_provider.dart';
import 'package:provider/provider.dart';
import 'package:eldersafe_app/core/widgets/app_card.dart';
import 'package:eldersafe_app/core/widgets/custom_elevated_button.dart';
import 'package:eldersafe_app/core/widgets/info_row.dart';
import 'package:eldersafe_app/core/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class EventDetailsScreen extends StatelessWidget {
  const EventDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: const Text('تفاصيل الحدث', style: AppStyles.sectionTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // الملخص
          const AppCard(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                ScoreRing(percent: 91),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      StatusBadge(
                        label: 'احتمال سقوط',
                        icon: Icons.warning_amber_rounded,
                        color: AppColors.redColor,
                        backgroundColor: AppColors.redSoftColor,
                      ),
                      SizedBox(height: 8),
                      Text('غرفة المعيشة', style: AppStyles.sectionTitle),
                      SizedBox(height: 2),
                      Text('النهارده 10:43 ص', style: AppStyles.small),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // اللي حصل
          const Text('اللي حصل', style: AppStyles.sectionTitle),
          const SizedBox(height: 12),
          const AppCard(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                TimelineTile(
                  title: 'مشي عادي',
                  subtitle: 'قبل السقوط بـ 6 ثواني',
                  icon: Icons.directions_walk,
                ),
                TimelineTile(
                  title: 'تغيّر مفاجئ في الإشارة',
                  subtitle: 'لحظة السقوط',
                  icon: Icons.warning_amber_rounded,
                  isAlert: true,
                ),
                TimelineTile(
                  title: 'استلقاء بدون حركة',
                  subtitle: 'بعد السقوط',
                  icon: Icons.hotel,
                  isAlert: true,
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // ليه اتأكدنا
          const Text('ليه اتأكدنا؟', style: AppStyles.sectionTitle),
          const SizedBox(height: 12),
          const AppCard(
            child: InfoRow(
              title: 'إشارة الواي فاي',
              subtitle: 'نمط حركة يشبه السقوط',
              trailing: Icon(Icons.check_circle, color: AppColors.greenColor),
            ),
          ),
          const SizedBox(height: 24),

          // الرد
          const Text('الرد', style: AppStyles.sectionTitle),
          const SizedBox(height: 12),
          const AppCard(
            padding: EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.primaryDarkColor,
                  child: Text('أ', style: AppStyles.button),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('أحمد · في الطريق', style: AppStyles.cardTitle),
                      SizedBox(height: 2),
                      Text('10:44', style: AppStyles.small),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // الأزرار
          CustomElevatedButton(
            text: 'اتصل بوالدك',
            icon: const Icon(Icons.phone, color: AppColors.whiteColor),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('جاري الاتصال بوالدك…')),
              );
            },
          ),
          const SizedBox(height: 10),
          CustomElevatedButton(
            text: 'مش سقوط (إنذار غلط)',
            backgroundColor: AppColors.whiteColor,
            borderColor: AppColors.lineColor,
            textStyle:
                AppStyles.button.copyWith(color: AppColors.primaryColor),
                         onPressed: () {
              final messenger = ScaffoldMessenger.of(context);
              context.read<FallProvider>().markFalseAlarm();
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRoutes.homeRoutename,
                (route) => false,
              );
              messenger.showSnackBar(
                const SnackBar(
                  content: Text('تم تسجيل إنذار غلط.'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}