import 'package:audioplayers/audioplayers.dart';
import 'package:injectable/injectable.dart';
import '../constants/asset_constants.dart';

@singleton
class AudioService {
  final AudioPlayer _player = AudioPlayer();
  bool _isMuted = false;

  bool get isMuted => _isMuted;

  void toggleMute() => _isMuted = !_isMuted;

  Future<void> playLetter(String audioPath) async {
    if (_isMuted) return;
    await _player.setSourceAsset(audioPath);
    await _player.resume();
  }

  Future<void> playWord(String audioPath) async {
    if (_isMuted) return;
    await _player.setSourceAsset(audioPath);
    await _player.resume();
  }

  Future<void> playCorrect() async {
    if (_isMuted) return;
    await _player.setSourceAsset(AssetConstants.sfxCorrect);
    await _player.resume();
  }

  Future<void> playWrong() async {
    if (_isMuted) return;
    await _player.setSourceAsset(AssetConstants.sfxWrong);
    await _player.resume();
  }

  Future<void> playComplete() async {
    if (_isMuted) return;
    await _player.setSourceAsset(AssetConstants.sfxComplete);
    await _player.resume();
  }

  Future<void> playStar() async {
    if (_isMuted) return;
    await _player.setSourceAsset(AssetConstants.sfxStar);
    await _player.resume();
  }

  Future<void> stop() async => await _player.stop();

  void dispose() => _player.dispose();
}
