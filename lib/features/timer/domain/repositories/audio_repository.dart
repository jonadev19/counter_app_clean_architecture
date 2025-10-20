/// The AudioRepository interface defines the contract for playing audio in the timer feature.
abstract class AudioRepository {
  /// Plays a notification sound when the timer completes
  Future<void> playNotificationSound();
}