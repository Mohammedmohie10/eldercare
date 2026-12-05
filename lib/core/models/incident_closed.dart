// الباك اند قفل الحادثة: INCIDENT_CLOSED
class IncidentClosed {
  final String elderlyId;
  final String incidentId;

  const IncidentClosed({
    required this.elderlyId,
    required this.incidentId,
  });

  // بيرجّع null لو البيانات ناقصة أو شكلها غلط
  static IncidentClosed? tryParse(dynamic data) {
    if (data is! Map) return null;

    final elderlyId = data['elderlyId']?.toString();
    final incidentId = data['incidentId']?.toString();

    if (elderlyId == null ||
        elderlyId.isEmpty ||
        incidentId == null ||
        incidentId.isEmpty) {
      return null;
    }

    return IncidentClosed(elderlyId: elderlyId, incidentId: incidentId);
  }
}