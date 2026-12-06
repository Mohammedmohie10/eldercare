import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

// بيشغّل صوت الإنذار متكرر، ويوقفه.
class AlarmPlayer {
  AlarmPlayer() {
    _player.setReleaseMode(ReleaseMode.loop);
  }

  final AudioPlayer _player = AudioPlayer();
  bool _playing = false;
  bool _unlocked = false;
  bool _unlocking = false;

  bool get isPlaying => _playing;
  bool get isUnlocked => _unlocked;

  // بتتنادى من اللمسة: بتحاول "تفتح" الصوت. لو فشلت، بنجرّب تاني في اللمسة الجاية.
  Future<void> unlock() async {
    if (_unlocked || _playing || _unlocking) return;
    _unlocking = true;
    try {
      await _player.play(AssetSource('sounds/alarm.wav'), volume: 0);
      // لو إنذار بدأ أثناء الفتح، متوقفوش
      if (!_playing) await _player.stop();
      _unlocked = true;
    } catch (e) {
      debugPrint('Alarm unlock failed: $e');
    } finally {
      _unlocking = false;
    }
  }

  // زرار "اختبار الصوت": بيشغّل الصوت ثانيتين ويوقفه.
  // بيرجّع false لو المتصفح منعه.
  Future<bool> playTest() async {
    if (_playing) return true;
    try {
      await _player.play(AssetSource('sounds/alarm.wav'), volume: 1);
      _unlocked = true;
      Timer(const Duration(milliseconds: 1900), () {
        if (!_playing) _player.stop();
      });
      return true;
    } catch (e) {
      debugPrint('Alarm test failed: $e');
      return false;
    }
  }

  Future<void> start() async {
    if (_playing) return;
    _playing = true;
    try {
      await _player.play(AssetSource('sounds/alarm.wav'), volume: 1);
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