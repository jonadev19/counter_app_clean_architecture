import 'package:audioplayers/audioplayers.dart';
import 'package:counter_app/features/timer/domain/repositories/audio_repository.dart';

/// The AudioRepositoryImpl class implements the AudioRepository interface and provides
/// functionality to play notification sounds using the audioplayers package.
class AudioRepositoryImpl implements AudioRepository {
  AudioRepositoryImpl() : _audioPlayer = AudioPlayer();

  final AudioPlayer _audioPlayer;

  @override
  Future<void> playNotificationSound() async {
    try {
      // Play notification sound from assets
      await _audioPlayer.play(AssetSource('sounds/alerte-346112.mp3'));
    } catch (e) {
      // Silently handle errors - notification sound is not critical
      // In production, you might want to use a proper logging solution
    }
  }
}