import 'package:flutter/material.dart';

import '../widgets/dots_painter.dart';
import '../widgets/ring_painter.dart';
import '../widgets/wave_painter.dart';

class CustomDemo extends StatefulWidget {
  const CustomDemo({super.key});

  @override
  State<CustomDemo> createState() => _CustomDemoState();
}

class _CustomDemoState extends State<CustomDemo> with SingleTickerProviderStateMixin {
  late final AnimationController _controller =
      AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat();

  double _ringTarget = 0.75;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Custom animation')),
        body: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: WavePainter(_controller, Colors.teal.withValues(alpha: 0.6)),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.only(top: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: _ringTarget),
                      duration: const Duration(seconds: 1),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) => SizedBox(
                        width: 120,
                        height: 120,
                        child: CustomPaint(
                          painter: RingPainter(value),
                          child: Center(
                            child: Text(
                              '${(value * 100).round()}%',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    OutlinedButton(
                      onPressed: () => setState(
                          () => _ringTarget = _ringTarget == 0.75 ? 0.0 : 0.75),
                      child: const Text('Animate ring'),
                    ),
                    const SizedBox(height: 16),
                    CustomPaint(
                      size: const Size(120, 40),
                      painter: DotsPainter(_controller, Colors.teal),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
}
