import 'package:eldersafe_app/core/models/activity.dart';
import 'package:eldersafe_app/core/models/fall_alert.dart';
import 'package:eldersafe_app/core/models/incident.dart';

// عنصر في سجل الأحداث: نشاط أو سقوط
class TimelineEntry {
  final DateTime time;
  final Activity? activity;
  final FallAlert? fall;
  final String? fallStatus; // حالة الحادثة المرتبطة بالسقوط

  const TimelineEntry._({
    required this.time,
    this.activity,
    this.fall,
    this.fallStatus,
  });

  bool get isFall => fall != null;

  static List<TimelineEntry> build({
    required List<Activity> activities,
    required List<FallAlert> alerts,
    required List<Incident> incidents,
    int limit = 30,
  }) {
    final entries = <TimelineEntry>[
      for (final a in activities) TimelineEntry._(time: a.startedAt, activity: a),
      for (final f in alerts)
        TimelineEntry._(
          time: f.time,
          fall: f,
          fallStatus: _statusOf(f, incidents),
        ),
    ]..sort((a, b) => b.time.compareTo(a.time));

    return entries.take(limit).toList();
  }

  // بنربط الإنذار بالحادثة بمقارنة fallEvent id كنصوص (زي الداشبورد)
  static String _statusOf(FallAlert alert, List<Incident> incidents) {
    final id = alert.fallEventId;
    Incident? incident;
    if (id != null) {
      for (final i in incidents) {
        if (i.fallEventId == id) {
          incident = i;
          break;
        }
      }
    }
    if (incident == null) {
      return alert.status == 'ACKNOWLEDGED' ? 'تم الاستلام' : 'سقوط مسجّل';
    }
    return incident.isOpen ? 'الحادثة مفتوحة' : 'تم إغلاق الحادثة';
  }
}