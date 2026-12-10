import 'dart:math' as math;
import 'package:flutter/material.dart';

class TweenDemo extends StatefulWidget {
  const TweenDemo({super.key});

  @override
  State<TweenDemo> createState() => _TweenDemoState();
}

class _TweenDemoState extends State<TweenDemo> {
  static const _curves = <String, Curve>{
    'linear': Curves.linear,
    'easeIn': Curves.easeIn,
    'easeOutCubic': Curves.easeOutCubic,
    'elasticOut': Curves.elasticOut,
    'bounceOut': Curves.bounceOut,
  };

  double _target = 0;
  String _curveName = 'linear';

  void _run() => setState(() => _target = _target == 0 ? 1 : 0);

  @override
  Widget build(BuildContext context) {
    final curve = _curves[_curveName]!;
    return Scaffold(
      appBar: AppBar(title: const Text('Tween animation')),
      body: Center(
        child: TweenAnimationBuilder<Color?>(
          tween: ColorTween(
            begin: Colors.grey,
            end: _target == 0 ? Colors.grey : Colors.teal,
          ),
          duration: const Duration(seconds: 1),
          curve: curve,
          builder: (context, color, child) => Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: child,
          ),
          child: TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: _target), // begin only used on first build
            duration: const Duration(seconds: 1),
            curve: curve,
            builder: (context, value, child) => Transform.translate(
              offset: Offset(value * 160 - 80, 0),
              child: Transform.rotate(angle: value * 2 * math.pi, child: child),
            ),
            child: const FlutterLogo(size: 80), // built once
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DropdownButton<String>(
                value: _curveName,
                items: [
                  for (final name in _curves.keys)
                    DropdownMenuItem(value: name, child: Text(name)),
                ],
                onChanged: (v) => setState(() => _curveName = v!),
              ),
              const SizedBox(width: 16),
              FilledButton(onPressed: _run, child: const Text('Run')),
            ],
          ),
        ),
      ),
    );
  }
}
