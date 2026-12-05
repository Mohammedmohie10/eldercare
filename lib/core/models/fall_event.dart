// حدث السقوط اللي بيجي من الباك اند: FALL_DETECTED
class FallEvent {
  final String elderlyId;
  final DateTime detectedAt;
  final String? incidentId; // بنحتاجه عشان نقفل الحادثة بعدين

  const FallEvent({
    required this.elderlyId,
    required this.detectedAt,
    this.incidentId,
  });

  // بيرجّع null لو البيانات ناقصة أو شكلها غلط، بدل ما التطبيق يقع
  static FallEvent? tryParse(dynamic data) {
    if (data is! Map) return null;

    final elderlyId = data['elderlyId']?.toString();
    final detectedAt = DateTime.tryParse('${data['detectedAt']}');
    final incidentId = data['incidentId']?.toString();

    if (elderlyId == null || elderlyId.isEmpty || detectedAt == null) {
      return null;
    }

    return FallEvent(
      elderlyId: elderlyId,
      detectedAt: detectedAt.toLocal(),
      incidentId: (incidentId == null || incidentId.isEmpty)
          ? null
          : incidentId,
    );
  }
}