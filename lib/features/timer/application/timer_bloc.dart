import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:counter_app/features/timer/domain/repositories/timer_repository.dart';
import 'package:counter_app/features/timer/domain/repositories/audio_repository.dart';

part 'timer_event.dart';
part 'timer_state.dart';

/// The TimerBloc class in Dart is responsible for managing timer events and states, utilizing a
/// TimerRepository for functionality like starting, ticking, pausing, and resetting timers.
class TimerBloc extends Bloc<TimerEvent, TimerState> {
  TimerBloc({
    required TimerRepository timerRepository,
    required AudioRepository audioRepository,
  })  : _timerRepository = timerRepository,
        _audioRepository = audioRepository,
        super(const TimerInitial(_duration)) {
    on<TimerStarted>(_onStarted);
    on<TimerTicked>(_onTicked);
    on<TimerPaused>(_onPaused);
    on<TimerReset>(_onReset);
    on<TimerDurationChanged>(_onDurationChanged);
    on<TimerLapAdded>(_onLapAdded);
  }

  final TimerRepository _timerRepository;
  final AudioRepository _audioRepository;
  static const int _duration = 60;

  StreamSubscription<int>? _tickerSubscription;

  @override
  Future<void> close() {
    _tickerSubscription?.cancel();
    return super.close();
  }

  void _onStarted(TimerStarted event, Emitter<TimerState> emit) {
    emit(TimerTicking(event.duration, initialDuration: event.duration));
    _tickerSubscription?.cancel();
    _tickerSubscription = _timerRepository.ticker().listen(
      (ticks) => add(TimerTicked(duration: event.duration - ticks)),
    );
  }

  Future<void> _onTicked(TimerTicked event, Emitter<TimerState> emit) async {
    if (event.duration > 0) {
      final currentState = state;
      final initialDuration = currentState is TimerTicking
          ? currentState.initialDuration
          : event.duration;
      final lapTimes = currentState.lapTimes;
      emit(TimerTicking(event.duration, initialDuration: initialDuration, lapTimes: lapTimes));
    } else {
      // Timer finished, emit finished state and play notification sound
      emit(const TimerFinished());
      await _audioRepository.playNotificationSound();
    }
  }

  void _onPaused(TimerPaused event, Emitter<TimerState> emit) {
    if (state is TimerTicking) {
      _tickerSubscription?.pause();
      emit(TimerInitial(state.duration));
    }
  }

  void _onReset(TimerReset event, Emitter<TimerState> emit) {
    _tickerSubscription?.cancel();
    emit(const TimerInitial(_duration));
  }

  void _onDurationChanged(TimerDurationChanged event, Emitter<TimerState> emit) {
    if (state is TimerInitial) {
      emit(TimerInitial(event.duration));
    }
  }

  void _onLapAdded(TimerLapAdded event, Emitter<TimerState> emit) {
    if (state is TimerTicking) {
      final currentState = state as TimerTicking;
      final newLapTimes = [...currentState.lapTimes, currentState.duration];
      emit(TimerTicking(
        currentState.duration,
        initialDuration: currentState.initialDuration,
        lapTimes: newLapTimes,
      ));
    }
  }
}
