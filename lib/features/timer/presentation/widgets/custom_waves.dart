import 'package:flutter/material.dart';
import 'package:wave/config.dart';
import 'package:wave/wave.dart';

/// The `CustomWaves` class creates a widget with custom wave configurations for a visually appealing
/// design.
class CustomWaves extends StatelessWidget {
  const CustomWaves({super.key});

  @override
  Widget build(BuildContext context) {
    return WaveWidget(
      config: CustomConfig(
        gradients: [
          [
            const Color(0xFF1565C0), // Deep blue
            const Color(0xFF1976D2), // Medium blue
          ],
          [
            const Color(0xFF1976D2), // Medium blue
            const Color(0xFF1E88E5), // Bright blue
          ],
          [
            const Color(0xFF1E88E5), // Bright blue
            const Color(0xFF42A5F5), // Light blue
          ],
          [
            const Color(0xFF42A5F5), // Light blue
            const Color(0xFF64B5F6), // Lighter blue
          ],
        ],
        durations: [30000, 21000, 18000, 50000],
        heightPercentages: [0.30, 0.28, 0.30, 0.26],
        blur: const MaskFilter.blur(BlurStyle.solid, 10),
        gradientBegin: Alignment.bottomLeft,
        gradientEnd: Alignment.topRight,
      ),
      waveAmplitude: 35,
      size: const Size(double.infinity, double.infinity),
    );
  }
}
