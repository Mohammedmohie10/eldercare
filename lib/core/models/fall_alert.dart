import 'package:eldersafe_app/core/utils/parse_utils.dart';

// إنذار سقوط مسجّل: عنصر من GET /api/elderly/:id/alerts
class FallAlert {
  final String id;
  final DateTime time; // وقت السقوط
  final String? fallEventId; // بنطابقه مع الحادثة
  final String status; // مثلًا ACTIVE

  const FallAlert({
    required this.id,
    required this.time,
    this.fallEventId,
    required this.status,
  });

  static FallAlert? tryParse(dynamic data) {
    if (data is! Map) return null;

    final id = parseString(data['_id']);
    if (id == null) return null;

    // fallEvent هنا كائن فيه _id و detectedAt (وبنقبل كمان لو جه نص)
    final fallEvent = data['fallEvent'];
    String? fallEventId;
    DateTime? detectedAt;
    if (fallEvent is Map) {
      fallEventId = parseString(fallEvent['_id']);
      detectedAt = parseDate(fallEvent['detectedAt']);
    } else {
      fallEventId = parseString(fallEvent);
    }

    final time = detectedAt ?? parseDate(data['createdAt']);
    if (time == null) return null;

    return FallAlert(
      id: id,
      time: time,
      fallEventId: fallEventId,
      status: parseString(data['status']) ?? '',
    );
  }
}