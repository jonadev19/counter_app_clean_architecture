import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:counter_app/features/timer/application/timer_bloc.dart';
import 'package:counter_app/features/timer/data/repositories/timer_repository_impl.dart';
import 'package:counter_app/features/timer/data/repositories/audio_repository_impl.dart';
import 'package:counter_app/features/timer/domain/entities/ticker.dart';
import 'package:counter_app/features/timer/presentation/widgets/timer_view.dart';

/// The TimerScreen class is a StatelessWidget that provides a TimerBloc to its child TimerView.
class TimerScreen extends StatelessWidget {
  const TimerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimerBloc(
        timerRepository: TimerRepositoryImpl(Ticker()),
        audioRepository: AudioRepositoryImpl(),
      ),
      child: const TimerView(),
    );
  }
}
