import 'package:eldersafe_app/core/features/rooms/models/room.dart';
import 'package:eldersafe_app/core/features/rooms/widgets/activity_strip.dart';
import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/app_card.dart';
import 'package:eldersafe_app/core/widgets/custom_elevated_button.dart';
import 'package:eldersafe_app/core/widgets/info_row.dart';
import 'package:eldersafe_app/core/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class RoomDetailsScreen extends StatelessWidget {
  const RoomDetailsScreen({super.key});

  // بيانات تجريبية لنشاط 24 ساعة
  static const _strip = [
    3, 2, 2, 2, 3, 5, 12, 22, 30, 26, 18, 24,
    28, 20, 16, 14, 18, 22, 26, 20, 12, 8, 5, 3,
  ];

  static const _offlineBadge = StatusBadge(
    label: 'منقطع',
    color: AppColors.yellowColor,
    backgroundColor: AppColors.yellowSoftColor,
  );

  @override
  Widget build(BuildContext context) {
    // الغرفة اللي اتبعتت من الشاشة اللي قبلها
    final room = ModalRoute.of(context)!.settings.arguments as Room;
    final online = room.isOnline;

    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(room.name, style: AppStyles.sectionTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          // كارت الحالة
          AppCard(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                online
                    ? const StatusBadge(label: 'متصل', icon: Icons.wifi)
                    : const StatusBadge(
                        label: 'غير متصل',
                        color: AppColors.yellowColor,
                        backgroundColor: AppColors.yellowSoftColor,
                      ),
                const SizedBox(height: 10),
                Text(
                  online ? room.status : 'مفيش بيانات',
                  style: AppStyles.title,
                ),
                const SizedBox(height: 2),
                Text(
                  online
                      ? (room.since ?? 'آخر تحديث من ثانيتين')
                      : 'آخر اتصال ${room.since ?? ''}',
                  style: AppStyles.subtitle,
                ),
                if (online) ...[
                  const SizedBox(height: 16),
                  const ActivityStrip(values: _strip),
                  const SizedBox(height: 6),
                  const Text(
                    'النشاط على مدار 24 ساعة',
                    style: AppStyles.small,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),

          // الأجهزة
          const Text('الأجهزة في الغرفة', style: AppStyles.sectionTitle),
          const SizedBox(height: 12),
          AppCard(
            child: Column(
              children: [
                InfoRow(
                  title: 'زوج ESP32 (شمال–جنوب)',
                  subtitle: online ? 'إشارة قوية' : '—',
                  trailing: online
                      ? const StatusBadge(label: 'يعمل')
                      : _offlineBadge,
                ),
                const Divider(height: 1, color: AppColors.lineColor),
                InfoRow(
                  title: 'زوج ESP32 (شرق–غرب)',
                  subtitle: online ? 'إشارة قوية' : '—',
                  trailing: online
                      ? const StatusBadge(label: 'يعمل')
                      : _offlineBadge,
                ),
              ],
            ),
          ),

          // زرار الغرفة الغير متصلة
          if (!online) ...[
            const SizedBox(height: 14),
            CustomElevatedButton(
              text: 'إعادة المحاولة',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('جاري إعادة الاتصال…')),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}