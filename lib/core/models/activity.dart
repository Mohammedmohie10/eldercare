import 'package:eldersafe_app/core/utils/parse_utils.dart';

// نشاط: عنصر من /activities، أو النشاط الجاري من /current-activity
class Activity {
  final String? id;
  final String type; // WALK / SIT / STAND / IDLE / JUMP (أو أي قيمة تانية)
  final DateTime startedAt;
  final DateTime? endedAt; // null = النشاط لسه جاري

  const Activity({
    this.id,
    required this.type,
    required this.startedAt,
    this.endedAt,
  });

  bool get isOngoing => endedAt == null;

  // بنقبل أي type حتى لو غير معروف، عشان نعرضه كما هو بدل ما التطبيق يقع
  static Activity? tryParse(dynamic data) {
    if (data is! Map) return null;

    final type = parseString(data['type']);
    final startedAt = parseDate(data['startedAt']);
    if (type == null || startedAt == null) return null;

    return Activity(
      id: parseString(data['_id']),
      type: type,
      startedAt: startedAt,
      endedAt: parseDate(data['endedAt']),
    );
  }
}