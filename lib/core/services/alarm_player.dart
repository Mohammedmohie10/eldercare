import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

// بيشغّل صوت الإنذار متكرر، ويوقفه.
class AlarmPlayer {
  final AudioPlayer _player = AudioPlayer();
  bool _playing = false;
  bool _unlocked = false;

  bool get isPlaying => _playing;

  // المتصفحات (خصوصًا Safari على iOS) بتمنع الصوت قبل أول لمسة من المستخدم.
  // بنتنادى عليها في أول ضغطة على الشاشة لتجهيز الصوت.
  Future<void> unlock() async {
    if (_unlocked) return;
    _unlocked = true;
    try {
      await _player.setVolume(0);
      await _player.play(AssetSource('sounds/alarm.wav'));
      await _player.stop();
      await _player.setVolume(1);
    } catch (e) {
      debugPrint('Alarm unlock failed: $e');
    }
  }

  Future<void> start() async {
    if (_playing) return;
    _playing = true;
    try {
      await _player.setReleaseMode(ReleaseMode.loop);
      await _player.setVolume(1);
      await _player.play(AssetSource('sounds/alarm.wav'));
    } catch (e) {
      // لو المتصفح منع الصوت، الإنذار المرئي يفضل شغّال
      debugPrint('Alarm start failed: $e');
      _playing = false;
    }
  }

  Future<void> stop() async {
    if (!_playing) return;
    _playing = false;
    try {
      await _player.stop();
    } catch (e) {
      debugPrint('Alarm stop failed: $e');
    }
  }

  Future<void> dispose() async {
    await stop();
    await _player.dispose();
  }
}