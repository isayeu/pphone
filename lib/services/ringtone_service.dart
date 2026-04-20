import 'package:audioplayers/audioplayers.dart';

class RingtoneService {
  RingtoneService._internal();
  static final RingtoneService instance = RingtoneService._internal();

  final AudioPlayer _ringtonePlayer = AudioPlayer();
  final AudioPlayer _ringbackPlayer = AudioPlayer();
  bool _isInitialized = false;

  Future<void> init() async {
    if (_isInitialized) return;

    await _ringtonePlayer.setReleaseMode(ReleaseMode.loop);
    await _ringbackPlayer.setReleaseMode(ReleaseMode.loop);
    _isInitialized = true;
  }

  Future<void> playRingtone({String assetPath = 'sounds/ringtone.mp3', double volume = 1.0}) async {
    try {
      await stop(); // Останавливаем предыдущее воспроизведение
      await _ringtonePlayer.setVolume(volume);
      await _ringtonePlayer.play(AssetSource(assetPath));
    } catch (e) {
      print('RingtoneService.playRingtone error: $e');
    }
  }

  Future<void> playRingback() async {
    try {
      await stop();
      await _ringbackPlayer.setVolume(1.0);
      await _ringbackPlayer.play(AssetSource('sounds/ringback.mp3'));
    } catch (e) {
      print('RingtoneService.playRingback error: $e');
    }
  }

  Future<void> stop() async {
    try {
      await _ringtonePlayer.stop();
      await _ringbackPlayer.stop();
    } catch (e) {
      print('RingtoneService.stop error: $e');
    }
  }

  Future<void> dispose() async {
    try {
      await _ringtonePlayer.dispose();
      await _ringbackPlayer.dispose();
    } catch (_) {}
  }
}
