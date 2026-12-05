import 'package:eldersafe_app/core/models/activity_info.dart';
import 'package:eldersafe_app/core/models/timeline_entry.dart';
import 'package:eldersafe_app/core/utils/time_format.dart';
import 'package:eldersafe_app/core/widgets/event_tile.dart';
import 'package:flutter/material.dart';

class TimelineEntryTile extends StatelessWidget {
  final TimelineEntry entry;

  const TimelineEntryTile({super.key, required this.entry});

  @override
  Widget build(BuildContext context) {
    if (entry.isFall) {
      return EventTile(
        title: 'سقوط',
        subtitle: entry.fallStatus ?? '',
        time: formatHm(entry.time),
        icon: Icons.personal_injury,
        isAlert: true,
      );
    }

    final activity = entry.activity!;
    final info = ActivityInfo.of(activity.type);
    final end = activity.endedAt;
    final subtitle = end == null
        ? 'مستمر الآن'
        : 'استمر ${formatSpan(end.difference(activity.startedAt))}';

    return EventTile(
      title: info.label,
      subtitle: subtitle,
      time: formatHm(activity.startedAt),
      icon: info.icon,
    );
  }
}