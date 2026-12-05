class AppConfig {
  // عنوان الباك اند: نفس الرابط للـ REST وللـ Socket.IO.
  // لما يتغيّر (مثلًا ينتقل لسيرفر تاني)، بنغيّره هنا بس.
  static const String baseUrl = 'https://eldercare-production.up.railway.app';

  // السيرفر ممكن يصحى ببطء بعد فترة هدوء، فالمهلة طويلة
  // وبنعيد المحاولة تلقائي قبل ما نعرض خطأ.
  static const Duration requestTimeout = Duration(seconds: 30);
  static const int maxRetries = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  // مؤقتان: هيتشالوا لما نركّب الـ Provider الجديد (خطوة 3)
  static const String serverUrl = 'http://localhost:3000';
  static const String? elderlyId = 'test-elderly-1';
}