import 'package:eldersafe_app/core/features/home/tabs/home_tab/widgets/room_card.dart';
import 'package:eldersafe_app/core/features/home/tabs/home_tab/widgets/status_card.dart';
import 'package:eldersafe_app/core/features/rooms/models/room.dart';
import 'package:eldersafe_app/core/models/activity_info.dart';
import 'package:eldersafe_app/core/models/timeline_entry.dart';
import 'package:eldersafe_app/core/providers/monitor_provider.dart';
import 'package:eldersafe_app/core/utils/app_routes.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/utils/time_format.dart';
import 'package:eldersafe_app/core/widgets/data_state_card.dart';
import 'package:eldersafe_app/core/widgets/second_ticker.dart';
import 'package:eldersafe_app/core/widgets/section_header.dart';
import 'package:eldersafe_app/core/widgets/timeline_entry_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  // بيانات شكلية: مفيش غرف في الباك اند
  static const _rooms = [
    Room(
      name: 'غرفة المعيشة',
      status: 'جلوس',
      since: 'من 40 دقيقة',
      icon: Icons.event_seat_outlined,
    ),
    Room(
      name: 'غرفة النوم',
      status: 'لا يوجد أحد',
      icon: Icons.remove_circle_outline,
    ),
    Room(
      name: 'الحمّام',
      status: 'غير متصل',
      since: 'من 20 دقيقة',
      icon: Icons.wifi_off,
      isOnline: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final monitor = context.watch<MonitorProvider>();

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text('صباح الخير يا أحمد', style: AppStyles.subtitle),
        const Text('البيت دلوقتي', style: AppStyles.title),
        const SizedBox(height: 16),

        // اختيار المسن (بيظهر بس لو فيه أكتر من واحد)
        if (monitor.elderly.length > 1) ...[
          _elderSelector(context, monitor),
          const SizedBox(height: 12),
        ],

        // الكارت الرئيسي: تحميل / خطأ / الحالة
        _statusArea(context, monitor),
        const SizedBox(height: 24),

        // الغرف (شكلية)
        SectionHeader(
          title: 'الغرف',
          actionLabel: 'إضافة غرفة',
          actionIcon: Icons.add,
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.addRoomRoutename);
          },
        ),
        const SizedBox(height: 8),
        for (final room in _rooms) ...[
          RoomCard(
            room: room,
            onTap: () {
              Navigator.pushNamed(
                context,
                AppRoutes.roomDetailsRoutename,
                arguments: room,
              );
            },
          ),
          const SizedBox(height: 10),
        ],

        // آخر الأحداث (حقيقية)
        if (monitor.status == LoadStatus.ready) ..._events(monitor),
      ],
    );
  }

  Widget _elderSelector(BuildContext context, MonitorProvider monitor) {
    return DropdownButtonFormField<String>(
      value: monitor.selected?.id,
      items: [
        for (final e in monitor.elderly)
          DropdownMenuItem(value: e.id, child: Text(e.name)),
      ],
      onChanged: (id) {
        if (id != null) context.read<MonitorProvider>().selectElderly(id);
      },
    );
  }

  Widget _statusArea(BuildContext context, MonitorProvider monitor) {
    switch (monitor.status) {
      case LoadStatus.loading:
        return const LoadingCard();
      case LoadStatus.error:
        return ErrorCard(
          message: monitor.errorMessage ?? 'حصلت مشكلة في التحميل.',
          onRetry: () => context.read<MonitorProvider>().retry(),
        );
      case LoadStatus.ready:
        return _statusCard(context, monitor);
    }
  }

  Widget _statusCard(BuildContext context, MonitorProvider monitor) {
    final name = monitor.selected?.name ?? '';

    // فيه حادثة مفتوحة: كارت أحمر وزرار "إغلاق الحدث"
    final incident = monitor.openIncident;
    if (incident != null) {
      return StatusCard(
        kind: StatusKind.alert,
        badge: 'تنبيه',
        title: '$name في حالة سقوط',
        description:
            'وقت السقوط ${formatHm(incident.startedAt)} · الحادثة مفتوحة حتى يتم إغلاقها',
        buttonText: monitor.isClosing ? 'جاري الإغلاق…' : 'إغلاق الحدث',
        onButtonTap: () => _close(context),
      );
    }

    // الوضع العادي: اسم المسن والنشاط الحالي بعدّاد
    return SecondTicker(
      builder: (context) {
        final activity = monitor.currentActivity;
        final String activityLine;
        if (activity == null) {
          activityLine = 'بانتظار الجهاز';
        } else {
          final info = ActivityInfo.of(activity.type);
          final elapsed = monitor.serverNow.difference(activity.startedAt);
          activityLine =
              '${info.label} · ${formatClock(elapsed)} · منذ ${formatHm(activity.startedAt)}';
        }

        final falls = monitor.fallsToday;
        final fallsLine =
            falls == 0 ? 'مفيش أي سقوط النهارده' : 'سقوط النهارده: $falls';

        final last = monitor.lastUpdate;
        return StatusCard(
          badge: last == null
              ? 'لا توجد بيانات'
              : 'آخر تحديث: ${formatHm(last)}',
          title: name,
          description: '$activityLine\n$fallsLine',
        );
      },
    );
  }

  Future<void> _close(BuildContext context) async {
    final messenger = ScaffoldMessenger.of(context);
    final closed = await context.read<MonitorProvider>().closeIncident();
    if (!closed) {
      messenger.showSnackBar(
        const SnackBar(content: Text('تعذّر إغلاق الحدث. حاول مرة أخرى.')),
      );
    }
  }

  List<Widget> _events(MonitorProvider monitor) {
    final entries = TimelineEntry.build(
      activities: monitor.activities,
      alerts: monitor.alerts,
      incidents: monitor.incidents,
      limit: 3,
    );

    return [
      const SizedBox(height: 14),
      const SectionHeader(title: 'آخر الأحداث', actionLabel: 'عرض الكل'),
      const SizedBox(height: 8),
      if (entries.isEmpty)
        const Text('لا توجد أحداث بعد', style: AppStyles.small)
      else
        for (final entry in entries) ...[
          TimelineEntryTile(entry: entry),
          const SizedBox(height: 10),
        ],
    ];
  }
}