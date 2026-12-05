String _two(int n) => n.toString().padLeft(2, '0');

// عدّاد HH:MM:SS
String formatClock(Duration d) {
  final total = d.inSeconds < 0 ? 0 : d.inSeconds;
  final h = total ~/ 3600;
  final m = (total % 3600) ~/ 60;
  final s = total % 60;
  return '${_two(h)}:${_two(m)}:${_two(s)}';
}

// ساعة ودقيقة: 10:42 (بتوقيت الجهاز)
String formatHm(DateTime t) => '${_two(t.hour)}:${_two(t.minute)}';

// مدة قصيرة: 5د أو 1س 5د
String formatSpan(Duration d) {
  final seconds = d.inSeconds < 0 ? 0 : d.inSeconds;
  final minutes = (seconds / 60).round();
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return h > 0 ? '${h}س ${m}د' : '${m}د';
}