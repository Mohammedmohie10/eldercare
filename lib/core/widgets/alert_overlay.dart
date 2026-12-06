import 'package:eldersafe_app/core/providers/monitor_provider.dart';
import 'package:eldersafe_app/core/services/alarm_player.dart';
import 'package:eldersafe_app/core/utils/app_colors.dart';
import 'package:eldersafe_app/core/utils/app_styles.dart';
import 'package:eldersafe_app/core/utils/time_format.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// بيلفّ التطبيق كله:
// 1) لما فيه حادثة مفتوحة: شريط أحمر فوق في كل الشاشات + صوت إنذار متكرر.
// 2) لما الحادثة تتقفل: الشريط يختفي والصوت يقف.
class AlertOverlay extends StatefulWidget {
  final Widget child;

  const AlertOverlay({super.key, required this.child});

  @override
  State<AlertOverlay> createState() => _AlertOverlayState();
}

class _AlertOverlayState extends State<AlertOverlay> {
  late final MonitorProvider _monitor;
  late final AlarmPlayer _alarm;

  @override
  void initState() {
    super.initState();
    _monitor = context.read<MonitorProvider>();
    _alarm = context.read<AlarmPlayer>();
    _monitor.addListener(_syncAlarm);
    _syncAlarm();
  }

  // الصوت شغّال طول ما فيه حادثة مفتوحة، ويقف أول ما تتقفل
  void _syncAlarm() {
    if (_monitor.hasOpenIncident) {
      _alarm.start();
    } else {
      _alarm.stop();
    }
  }

  // أول لمسة في التطبيق بتجهّز الصوت (قيد المتصفحات).
  // ولو الإنذار كان مفتوح والصوت اتمنع، بنحاول تاني مع كل لمسة.
  Future<void> _onTouch() async {
    await _alarm.unlock();
    if (_monitor.hasOpenIncident) _alarm.start();
  }

  Future<void> _close() async {
    final messenger = ScaffoldMessenger.of(context);
    final closed = await _monitor.closeIncident();
    if (!closed) {
      messenger.showSnackBar(
        const SnackBar(content: Text('تعذّر إغلاق الحدث. حاول مرة أخرى.')),
      );
    }
  }

  @override
  void dispose() {
    _monitor.removeListener(_syncAlarm);
    _alarm.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final monitor = context.watch<MonitorProvider>();
    final incident = monitor.openIncident;
    final showBar = incident != null;

    return Listener(
      behavior: HitTestBehavior.translucent,
      onPointerDown: (_) => _onTouch(),
      child: Column(
        children: [
          if (incident != null)
            _AlertBar(
              name: monitor.selected?.name ?? '',
              time: formatHm(incident.startedAt),
              closing: monitor.isClosing,
              onClose: _close,
            ),
          // الـ key مهم: من غيره التطبيق كله بيتعاد بناؤه (وتضيع الشاشات)
          // لما الشريط يظهر أو يختفي.
          Expanded(
            key: const ValueKey('app-content'),
            child: MediaQuery.removePadding(
              context: context,
              removeTop: showBar,
              child: widget.child,
            ),
          ),
        ],
      ),
    );
  }
}

class _AlertBar extends StatelessWidget {
  final String name;
  final String time;
  final bool closing;
  final VoidCallback onClose;

  const _AlertBar({
    required this.name,
    required this.time,
    required this.closing,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.redColor,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: Row(
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: AppColors.whiteColor,
                size: 28,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$name في حالة سقوط',
                      style: AppStyles.button.copyWith(fontSize: 15),
                    ),
                    Text(
                      'وقت السقوط $time',
                      style: AppStyles.statusDescription.copyWith(fontSize: 12),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: closing ? null : onClose,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.whiteColor,
                  foregroundColor: AppColors.redDarkColor,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                ),
                child: Text(closing ? 'جاري الإغلاق…' : 'إغلاق الحدث'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}