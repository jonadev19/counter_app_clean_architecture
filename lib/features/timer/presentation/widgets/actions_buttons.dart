import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:counter_app/features/timer/application/timer_bloc.dart';

/// The `ActionsButtons` class in Dart is a stateless widget that displays different action buttons
/// based on the state of a `TimerBloc` in a Flutter application.
class ActionsButtons extends StatelessWidget {
  const ActionsButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TimerBloc, TimerState>(
      buildWhen: (prev, state) => prev.runtimeType != state.runtimeType || prev.duration != state.duration,
      builder: (context, state) {
        return Center(
          child: Wrap(
            spacing: 16,
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ...switch (state) {
              TimerInitial() => [
                FloatingActionButton(
                  backgroundColor: const Color(0xFF4CAF50), // Green for play
                  child: const Icon(
                    Icons.play_arrow,
                    size: 32,
                  ),
                  onPressed: () => context.read<TimerBloc>().add(
                    TimerStarted(duration: state.duration),
                  ),
                ),
              ],
              TimerTicking() => [
                FloatingActionButton(
                  backgroundColor: const Color(0xFFFFA726), // Amber for pause
                  child: const Icon(
                    Icons.pause,
                    size: 28,
                  ),
                  onPressed: () =>
                      context.read<TimerBloc>().add(const TimerPaused()),
                ),
                FloatingActionButton(
                  backgroundColor: const Color(0xFF00897B), // Teal for lap
                  child: const Icon(
                    Icons.flag,
                    size: 28,
                  ),
                  onPressed: () =>
                      context.read<TimerBloc>().add(const TimerLapAdded()),
                ),
                FloatingActionButton(
                  backgroundColor: const Color(0xFFE53935), // Red for reset
                  child: const Icon(
                    Icons.replay,
                    size: 28,
                  ),
                  onPressed: () =>
                      context.read<TimerBloc>().add(const TimerReset()),
                ),
              ],
              TimerFinished() => [
                FloatingActionButton(
                  backgroundColor: const Color(0xFF1565C0), // Blue for reset
                  child: const Icon(
                    Icons.replay,
                    size: 32,
                  ),
                  onPressed: () =>
                      context.read<TimerBloc>().add(const TimerReset()),
                ),
              ],
            },
            ],
          ),
        );
      },
    );
  }
}
