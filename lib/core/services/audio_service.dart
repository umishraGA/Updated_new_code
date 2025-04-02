import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  bool _initialized = false;
  final AudioPlayer _player = AudioPlayer();

  Future<void> initialize() async {
    if (_initialized) return;

    try {
      await _player.setAsset('assets/audio/like_button_audio.mp3');
      _initialized = true;
    } catch (e) {
      debugPrint('Error initializing audio service: $e');
    }
  }

  Future<void> playLikeSound() async {
    try {
      await _player.seek(Duration.zero);
      await _player.play();
    } catch (e) {
      debugPrint('Error playing like sound: $e');
    }
  }

  void dispose() {
    _player.dispose();
  }
}
