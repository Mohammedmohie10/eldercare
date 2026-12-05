// تغيّر نشاط المسن اللي بيجي من الباك اند: ACTIVITY_UPDATED
class ActivityUpdate {
  final String elderlyId;
  final String type; // زي WALK، زي ما الباك اند بيبعتها بالظبط
  final DateTime startedAt;

  const ActivityUpdate({
    required this.elderlyId,
    required this.type,
    required this.startedAt,
  });

  // بيرجّع null لو البيانات ناقصة أو شكلها غلط
  static ActivityUpdate? tryParse(dynamic data) {
    if (data is! Map) return null;

    final elderlyId = data['elderlyId']?.toString();
    final type = data['type']?.toString();
    final startedAt = DateTime.tryParse('${data['startedAt']}');

    if (elderlyId == null ||
        elderlyId.isEmpty ||
        type == null ||
        type.isEmpty ||
        startedAt == null) {
      return null;
    }

    return ActivityUpdate(
      elderlyId: elderlyId,
      type: type,
      startedAt: startedAt.toLocal(),
    );
  }
}