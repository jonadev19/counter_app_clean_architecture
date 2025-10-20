import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:counter_app/features/timer/application/timer_bloc.dart';

/// The TimerText class is a StatelessWidget in Dart that displays a timer in minutes and seconds
/// format. When tapped in the TimerInitial state, it allows the user to set a custom duration.
class TimerText extends StatelessWidget {
  const TimerText({super.key});

  /// Shows a dialog to input custom timer duration in minutes and seconds
  Future<void> _showDurationInputDialog(BuildContext context) async {
    final TextEditingController minutesController = TextEditingController();
    final TextEditingController secondsController = TextEditingController();

    final int? totalSeconds = await showDialog<int>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Establecer Duración'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: minutesController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Minutos',
                  hintText: '0',
                ),
                autofocus: true,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: secondsController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Segundos',
                  hintText: '0',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Cancelar'),
            ),
            TextButton(
              onPressed: () {
                final minutes = int.tryParse(minutesController.text) ?? 0;
                final seconds = int.tryParse(secondsController.text) ?? 0;
                final total = (minutes * 60) + seconds;
                Navigator.of(dialogContext).pop(total);
              },
              child: const Text('Establecer'),
            ),
          ],
        );
      },
    );

    if (totalSeconds != null && totalSeconds > 0) {
      if (context.mounted) {
        context.read<TimerBloc>().add(TimerDurationChanged(duration: totalSeconds));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<TimerBloc>().state;
    final duration = state.duration;
    final minutesStr = ((duration / 60) % 60).floor().toString().padLeft(
      2,
      '0',
    );
    final secondsStr = (duration % 60).floor().toString().padLeft(2, '0');

    // Only make it tappable when in TimerInitial state
    final isInitial = state is TimerInitial;

    // Calculate progress for CircularProgressIndicator
    final double progress;
    if (state is TimerTicking) {
      progress = state.duration / state.initialDuration;
    } else {
      progress = 1.0;
    }

    return GestureDetector(
      onTap: isInitial ? () => _showDurationInputDialog(context) : null,
      child: SizedBox(
        width: 250,
        height: 250,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // CircularProgressIndicator
            SizedBox(
              width: 250,
              height: 250,
              child: CircularProgressIndicator(
                value: progress,
                strokeWidth: 10,
                backgroundColor: Colors.white.withValues(alpha: 0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFFFF6F00), // Orange progress
                ),
              ),
            ),
            // Timer text
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$minutesStr:$secondsStr',
                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  decoration: isInitial ? TextDecoration.underline : null,
                  decorationStyle: TextDecorationStyle.dotted,
                  decorationColor: Colors.white,
                  fontSize: 56,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                      blurRadius: 10.0,
                      color: Colors.black.withValues(alpha: 0.5),
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
