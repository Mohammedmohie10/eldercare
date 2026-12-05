import 'dart:async';

import 'package:eldersafe_app/core/models/activity.dart';
import 'package:eldersafe_app/core/models/elderly.dart';
import 'package:eldersafe_app/core/models/fall_alert.dart';
import 'package:eldersafe_app/core/models/fall_event.dart';
import 'package:eldersafe_app/core/models/incident.dart';
import 'package:eldersafe_app/core/models/incident_closed.dart';
import 'package:eldersafe_app/core/models/activity_update.dart';
import 'package:eldersafe_app/core/services/api_client.dart';
import 'package:eldersafe_app/core/services/realtime_service.dart';
import 'package:eldersafe_app/core/utils/parse_utils.dart';
import 'package:flutter/foundation.dart';

// حالة تحميل البيانات: بنحمّل، أو جاهزين، أو فشل
enum LoadStatus { loading, ready, error }

// طبقة البيانات الوحيدة: بتحمّل من الـ API وبتسمع للـ Socket،
// والشاشات كلها بتقرا منها.
class MonitorProvider extends ChangeNotifier {
  MonitorProvider(this._realtime, this._api) {
    _isConnected = _realtime.isConnected;
    _subscriptions.addAll([
      _realtime.fallEvents.listen(_onFallEvent),
      _realtime.incidentClosedEvents.listen(_onIncidentClosed),
      _realtime.activityUpdates.listen(_onActivityUpdate),
      _realtime.connectionChanges.listen(_onConnectionChanged),
    ]);
  }

  final RealtimeService _realtime;
  final ApiClient _api;
  final List<StreamSubscription<dynamic>> _subscriptions = [];

  // ---------- الحالة ----------
  LoadStatus _status = LoadStatus.loading;
  String? _errorMessage;
  bool _isConnected = false;
  bool _isClosing = false;
  bool _disposed = false;

  List<Elderly> _elderly = const [];
  Elderly? _selected;

  Activity? _currentActivity;
  List<Activity> _activities = const [];
  List<FallAlert> _alerts = const [];
  List<Incident> _incidents = const [];
  Incident? _openIncident;

  // الفرق بين ساعة السيرفر وساعة الجهاز، عشان العدّاد يطلع صح
  Duration _serverOffset = Duration.zero;

  // طابور إعادة التحميل: لو جه حدث وإحنا في وسط تحميل، نعيد بعده
  bool _loading = false;
  bool _reloadQueued = false;

  // ---------- قراءة الحالة (للشاشات) ----------
  LoadStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isConnected => _isConnected;
  bool get isClosing => _isClosing;

  List<Elderly> get elderly => _elderly;
  Elderly? get selected => _selected;

  Activity? get currentActivity => _currentActivity;
  List<Activity> get activities => _activities;
  List<FallAlert> get alerts => _alerts;
  List<Incident> get incidents => _incidents;
  Incident? get openIncident => _openIncident;
  bool get hasOpenIncident => _openIncident != null;

  // الوقت دلوقتي بتوقيت السيرفر (بتوقيت الجهاز المحلي)
  DateTime get serverNow => DateTime.now().add(_serverOffset);

  DateTime get _midnight {
    final now = serverNow;
    return DateTime(now.year, now.month, now.day);
  }

  int get fallsToday =>
      _alerts.where((a) => !a.time.isBefore(_midnight)).length;

  // آخر نشاط أو سقوط اتسجّل (مش حالة اتصال الجهاز، لأن الباك اند مفيهوش ده)
  DateTime? get lastUpdate {
    DateTime? latest;
    for (final a in _activities) {
      if (latest == null || a.startedAt.isAfter(latest)) latest = a.startedAt;
    }
    for (final f in _alerts) {
      if (latest == null || f.time.isAfter(latest)) latest = f.time;
    }
    return latest;
  }

  // ---------- التشغيل ----------

  // بتتنادى مرة واحدة مع بداية التطبيق
  Future<void> initialize() async {
    _status = LoadStatus.loading;
    _errorMessage = null;
    _notify();

    try {
      final response = await _api.get('/api/elderly');
      final list = parseList<Elderly>(
        response.data['elderly'],
        Elderly.tryParse,
      );
      if (!response.ok || list.isEmpty) {
        _fail('تعذّر تحميل بيانات المسنين.');
        return;
      }
      _elderly = list;
      // القايمة بالأحدث أولًا، والجهاز مربوط بأول مسن (متفق عليه مع الباك اند)
      _selected = list.first;
      await _load();
    } on ApiException catch (e) {
      _fail(e.message);
    }
  }

  // زرار "إعادة المحاولة"
  Future<void> retry() {
    if (_selected == null) return initialize();
    _status = LoadStatus.loading;
    _errorMessage = null;
    _notify();
    return _load();
  }

  // اختيار مسن تاني من القايمة
  Future<void> selectElderly(String id) async {
    if (_selected?.id == id) return;
    final match = _elderly.where((e) => e.id == id);
    if (match.isEmpty) return;

    _selected = match.first;
    _currentActivity = null;
    _activities = const [];
    _alerts = const [];
    _incidents = const [];
    _openIncident = null;
    _status = LoadStatus.loading;
    _notify();
    await _load();
  }

  // ---------- التحميل ----------

  Future<void> _load() async {
    final id = _selected?.id;
    if (id == null) return;

    if (_loading) {
      _reloadQueued = true; // متتجاهلش الحدث: نعيد بعد ما نخلص
      return;
    }
    _loading = true;

    try {
      final base = '/api/elderly/${Uri.encodeComponent(id)}';
      final results = await Future.wait([
        _api.get('$base/current-activity'),
        _api.get('$base/activities', query: {'limit': 100}),
        _api.get('$base/alerts'),
        _api.get('$base/incidents'),
        _api.get('$base/incidents', query: {'status': 'OPEN'}),
      ]);

      // لو المستخدم غيّر المسن وإحنا بنحمّل، نتجاهل النتيجة
      if (_selected?.id != id) return;

      final current = results[0];
      if (current.ok) {
        _currentActivity = Activity.tryParse(current.data['current']);
        final serverTime = parseDate(current.data['serverTime']);
        if (serverTime != null) {
          _serverOffset = serverTime.difference(DateTime.now());
        }
      }

      final activities = results[1];
      if (activities.ok) {
        _activities = parseList<Activity>(
          activities.data['activities'],
          Activity.tryParse,
        )..sort((a, b) => b.startedAt.compareTo(a.startedAt));
      }

      final alerts = results[2];
      if (alerts.ok) {
        _alerts = parseList<FallAlert>(
          alerts.data['alerts'],
          FallAlert.tryParse,
        )..sort((a, b) => b.time.compareTo(a.time));
      }

      final incidents = results[3];
      if (incidents.ok) {
        _incidents = parseList<Incident>(
          incidents.data['incidents'],
          Incident.tryParse,
        );
      }

      final open = results[4];
      if (open.ok) {
        final list = parseList<Incident>(
          open.data['incidents'],
          Incident.tryParse,
        );
        final openOnes = list.where((i) => i.isOpen);
        _openIncident = openOnes.isEmpty ? null : openOnes.first;
      }

      _status = LoadStatus.ready;
      _errorMessage = null;
      debugPrint(
        'MonitorProvider loaded: elderly=${_selected?.name}, '
        'activities=${_activities.length}, alerts=${_alerts.length}, '
        'incidents=${_incidents.length}, open=${_openIncident?.id}',
      );
      _notify();
    } on ApiException catch (e) {
      // لو أول تحميل بنعرض خطأ، ولو إعادة تحميل بنفضل على البيانات القديمة
      if (_status != LoadStatus.ready) {
        _fail(e.message);
      } else {
        debugPrint('Reload failed: ${e.message}');
      }
    } finally {
      _loading = false;
      if (_reloadQueued) {
        _reloadQueued = false;
        unawaited(_load());
      }
    }
  }

  void _fail(String message) {
    _status = LoadStatus.error;
    _errorMessage = message;
    _notify();
  }

  // ---------- أحداث جاية من السيرفر ----------

  // الباك اند بيبعت أحداث كل المسنين لكل المتصلين، فنتأكد إنه بتاع المسن المعروض.
  // دي فلترة للعرض بس، مش حماية أمنية.
  bool _isMine(String elderlyId) =>
      _selected != null && elderlyId == _selected!.id;

  void _onFallEvent(FallEvent event) {
    if (!_isMine(event.elderlyId)) return;

    // نفس الحادثة وصلت قبل كده: نكتفي بإعادة التحميل
    final sameIncident = _openIncident != null &&
        event.incidentId != null &&
        _openIncident!.id == event.incidentId;
    if (!sameIncident) {
      _openIncident = Incident(
        id: event.incidentId ?? '',
        startedAt: event.detectedAt,
        status: 'OPEN',
      );
      _notify();
    }
    unawaited(_load());
  }

  void _onIncidentClosed(IncidentClosed event) {
    if (!_isMine(event.elderlyId)) return;

    final open = _openIncident;
    if (open != null && (open.id.isEmpty || open.id == event.incidentId)) {
      _openIncident = null;
      _notify();
    }
    unawaited(_load());
  }

  void _onActivityUpdate(ActivityUpdate update) {
    if (!_isMine(update.elderlyId)) return;

    // نعرض النشاط الجديد فورًا، وبعدها نعيد التحميل للتأكد
    _currentActivity = Activity(type: update.type, startedAt: update.startedAt);
    _notify();
    unawaited(_load());
  }

  void _onConnectionChanged(bool connected) {
    _isConnected = connected;
    _notify();
    // عند الاتصال أو إعادة الاتصال: تحميل كامل عشان لو فات حدث وإحنا مقطوعين
    if (connected && _selected != null) unawaited(_load());
  }

  // ---------- أفعال المستخدم ----------

  // زرار "إغلاق الحدث": PATCH /api/incidents/:id/close
  // بيرجّع true لو اتقفلت (أو كانت مقفولة بالفعل: 409)
  Future<bool> closeIncident() async {
    final incident = _openIncident;
    if (incident == null || _isClosing) return false;

    // مفيش رقم حادثة: نعيد التحميل ونجيبها من السيرفر
    if (incident.id.isEmpty) {
      await _load();
      return _openIncident == null;
    }

    _isClosing = true;
    _notify();

    var closed = false;
    try {
      final response = await _api.patch(
        '/api/incidents/${Uri.encodeComponent(incident.id)}/close',
      );
      closed = response.ok || response.statusCode == 409;
    } on ApiException catch (e) {
      debugPrint('Close failed: ${e.message}');
    }

    _isClosing = false;
    if (closed) _openIncident = null;
    _notify();
    if (closed) unawaited(_load());
    return closed;
  }

  // ---------- داخلي ----------

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    super.dispose();
  }
}