// دوال مساعدة لقراءة JSON بأمان: البيانات جاية من برّه وممكن تبقى ناقصة

// بيحوّل نص ISO (UTC) لوقت بتوقيت الجهاز، أو null لو غلط
DateTime? parseDate(dynamic value) {
  if (value == null) return null;
  return DateTime.tryParse(value.toString())?.toLocal();
}

// بيرجّع النص، أو null لو فاضي أو مش موجود
String? parseString(dynamic value) {
  final text = value?.toString();
  if (text == null || text.isEmpty) return null;
  return text;
}

// بيحوّل قايمة JSON لقايمة كائنات، وبيتجاهل أي عنصر غلط بدل ما يوقع الباقي
List<T> parseList<T>(dynamic raw, T? Function(dynamic) parser) {
  if (raw is! List) return <T>[];
  final result = <T>[];
  for (final item in raw) {
    final parsed = parser(item);
    if (parsed != null) result.add(parsed);
  }
  return result;
}