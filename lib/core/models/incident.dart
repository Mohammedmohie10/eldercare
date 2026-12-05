import 'package:eldersafe_app/core/utils/parse_utils.dart';

// حادثة سقوط: عنصر من GET /api/elderly/:id/incidents
class Incident {
  final String id;
  final String? fallEventId;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String status; // OPEN أو CLOSED

  const Incident({
    required this.id,
    this.fallEventId,
    required this.startedAt,
    this.endedAt,
    required this.status,
  });

  bool get isOpen => status == 'OPEN';

  static Incident? tryParse(dynamic data) {
    if (data is! Map) return null;

    final id = parseString(data['_id']);
    final startedAt = parseDate(data['startedAt']);
    if (id == null || startedAt == null) return null;

    // fallEvent هنا نص (id)، وبنقبل كمان لو جه كائن
    final fallEvent = data['fallEvent'];
    final fallEventId = fallEvent is Map
        ? parseString(fallEvent['_id'])
        : parseString(fallEvent);

    return Incident(
      id: id,
      fallEventId: fallEventId,
      startedAt: startedAt,
      endedAt: parseDate(data['endedAt']),
      status: parseString(data['status'])?.toUpperCase() ?? '',
    );
  }
}