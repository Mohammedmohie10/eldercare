import 'package:eldersafe_app/core/features/home/tabs/history_tab/widgets/activity_card.dart';
import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/widgets/choice_chips.dart';
import 'package:eldersafe_app/core/widgets/event_tile.dart';
import 'package:eldersafe_app/core/widgets/status_badge.dart';
import 'package:flutter/material.dart';

class HistoryTab extends StatefulWidget {
  const HistoryTab({super.key});

  @override
  State<HistoryTab> createState() => _HistoryTabState();
}

class _HistoryTabState extends State<HistoryTab> {
  int selectedDay = 0; // 0 = النهارده، 1 = إمبارح

  // بيانات تجريبية: هتتبدّل ببيانات Firebase بعدين
  final List<List<int>> percents = const [
    [18, 38, 14, 30], // النهارده
    [16, 44, 10, 30], // إمبارح
  ];

  final List<List<EventTile>> events = const [
    [
      EventTile(
        title: 'جلوس مستمر',
        subtitle: 'غرفة المعيشة · تأكد 96%',
        time: '10:42',
        icon: Icons.event_seat_outlined,
      ),
      EventTile(
        title: 'دخلت الغرفة',
        subtitle: 'غرفة المعيشة · تأكد 94%',
        time: '10:31',
        icon: Icons.directions_walk,
      ),
      EventTile(
        title: 'وقوف قصير',
        subtitle: 'غرفة النوم · تأكد 92%',
        time: '09:48',
        icon: Icons.accessibility_new,
      ),
      EventTile(
        title: 'استيقظت',
        subtitle: 'غرفة النوم · تأكد 97%',
        time: '09:15',
        icon: Icons.bedtime_outlined,
      ),
    ],
    [
      EventTile(
        title: 'ذهبت للنوم',
        subtitle: 'غرفة النوم · تأكد 97%',
        time: '22:10',
        icon: Icons.bedtime_outlined,
      ),
        EventTile(
        title: 'سقوط',
        subtitle: 'غرفة النوم · تم الإنذار · منى أكدت',
        time: '03:12',
        icon: Icons.personal_injury,
        isAlert: true,
        badgeText: '91%',
        routeName: AppRoutes.eventDetailsRoutename,
      ),
      EventTile(
        title: 'مشي في الغرفة',
        subtitle: 'غرفة المعيشة · تأكد 93%',
        time: '21:30',
        icon: Icons.directions_walk,
      ),
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final todayEvents = events[selectedDay];

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text('السجل', style: AppStyles.title),
        const SizedBox(height: 16),
        ChoiceChips(
          labels: const ['النهارده', 'إمبارح'],
          selectedIndex: selectedDay,
          onChanged: (index) {
            setState(() {
              selectedDay = index;
            });
          },
        ),
        const SizedBox(height: 16),
        ActivityCard(percents: percents[selectedDay]),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('الأحداث', style: AppStyles.sectionTitle),
            selectedDay == 0
                ? const StatusBadge(label: 'بدون سقوط')
                : const StatusBadge(
                    label: 'سقوط واحد',
                    color: AppColors.yellowColor,
                    backgroundColor: AppColors.yellowSoftColor,
                  ),
          ],
        ),
        const SizedBox(height: 12),
        for (final event in todayEvents) ...[
          event,
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}