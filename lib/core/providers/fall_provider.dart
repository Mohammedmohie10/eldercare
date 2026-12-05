import 'dart:async';

import 'package:eldersafe_app/core/config/app_config.dart';
import 'package:eldersafe_app/core/models/activity_update.dart';
import 'package:eldersafe_app/core/models/fall_event.dart';
import 'package:eldersafe_app/core/models/incident_closed.dart';
import 'package:eldersafe_app/core/services/realtime_service.dart';
import 'package:flutter/foundation.dart';

// حالة الإنذار: مفيش إنذار، أو إنذار شغّال، أو تم الرد
enum FallStatus { none, active, acked }

class FallProvider extends ChangeNotifier {
  FallProvider(this._realtime) {
    _isConnected = _realtime.isConnected;
    _subscriptions.addAll([
      _realtime.fallEvents.listen(_onFallEvent),
      _realtime.incidentClosedEvents.listen(_onIncidentClosed),
      _realtime.activityUpdates.listen(_onActivityUpdate),
      _realtime.connectionChanges.listen(_onConnectionChanged),
    ]);
  }

  final RealtimeService _realtime;
  final List<StreamSubscription<dynamic>> _subscriptions = [];

  // بيبلّغ لما يجي إنذار جديد، عشان الواجهة تنزّل الإشعار.
  // الـ Provider مش بيلمس الواجهة بنفسه.
  final StreamController<void> _alertController =
      StreamController<void>.broadcast();

  // المسن اللي بنعرض بياناته (null = من غير فلترة)
  String? _elderlyId = AppConfig.elderlyId;

  FallStatus _status = FallStatus.none;
  DateTime? _detectedAt;
  String? _incidentId;
  ActivityUpdate? _currentActivity;
  bool _isConnected = false;

  String? get elderlyId => _elderlyId;
  FallStatus get status => _status;
  DateTime? get detectedAt => _detectedAt;
  String? get incidentId => _incidentId;
  ActivityUpdate? get currentActivity => _currentActivity;
  bool get isConnected => _isConnected;
  Stream<void> get alertRaised => _alertController.stream;

  // بيتنادى بعد الدخول لما نعرف المسن بتاعنا
  void setElderlyId(String? id) {
    if (_elderlyId == id) return;
    _elderlyId = id;
    _clearAlert();
    _currentActivity = null;
    notifyListeners();
  }

  // ---------- أحداث جاية من السيرفر ----------

  // الباك اند بيبعت أحداث كل المسنين لكل المتصلين،
  // فلازم نتأكد إن الحدث بتاع المسن بتاعنا.
  // دي فلترة للعرض بس، مش حماية أمنية.
  bool _isMine(String elderlyId) =>
      _elderlyId == null || elderlyId == _elderlyId;

  void _onFallEvent(FallEvent event) {
    if (!_isMine(event.elderlyId)) return;

    // نفس الإنذار وصل مرتين: نتجاهله
    final sameIncident =
        event.incidentId != null && event.incidentId == _incidentId;
    final sameMoment =
        _status != FallStatus.none && _detectedAt == event.detectedAt;
    if (sameIncident || sameMoment) return;

    _startAlert(event.detectedAt, event.incidentId);
  }

  void _onIncidentClosed(IncidentClosed event) {
    if (!_isMine(event.elderlyId)) return;
    if (_status == FallStatus.none) return;

    // بنقفل بس لو نعرف رقم الحادثة وهو نفس رقم اللي اتقفلت.
    // لو مش متأكدين، الأمان إن الإنذار يفضل ظاهر مش يختفي بالغلط.
    if (_incidentId == null || _incidentId != event.incidentId) return;

    _clearAlert();
    notifyListeners();
  }

  void _onActivityUpdate(ActivityUpdate update) {
    if (!_isMine(update.elderlyId)) return;
    _currentActivity = update;
    notifyListeners();
  }

  void _onConnectionChanged(bool connected) {
    _isConnected = connected;
    notifyListeners();
  }

  // ---------- أفعال المستخدم ----------

  // للعرض بس: بتعمل إنذار من غير سيرفر (زرار المحاكاة)
  void simulateFall() => _startAlert(DateTime.now(), null);

  // "أنا في الطريق". لسه محلية: مفيش endpoint للباك اند.
  void acknowledge() {
    if (_status != FallStatus.active) return;
    _status = FallStatus.acked;
    notifyListeners();
  }

  // "مش سقوط". لسه محلية، وهنربطها بإغلاق الحادثة على السيرفر بعدين.
  void markFalseAlarm() => reset();

  // بيرجّع كل حاجة لحالتها العادية (إنذار غلط، أو تسجيل خروج)
  void reset() {
    _clearAlert();
    _currentActivity = null;
    notifyListeners();
  }

  // ---------- داخلي ----------

  void _startAlert(DateTime detectedAt, String? incidentId) {
    _status = FallStatus.active;
    _detectedAt = detectedAt;
    _incidentId = incidentId;
    notifyListeners();
    if (!_alertController.isClosed) _alertController.add(null);
  }

  void _clearAlert() {
    _status = FallStatus.none;
    _detectedAt = null;
    _incidentId = null;
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _alertController.close();
    super.dispose();
  }
}