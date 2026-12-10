import 'package:animations/animations.dart';
import 'package:flutter/material.dart';

/// T13: SharedAxisTransition onboarding + FadeScale modal dialog.
class MaterialPatternsDemo extends StatefulWidget {
  const MaterialPatternsDemo({super.key});

  @override
  State<MaterialPatternsDemo> createState() => _MaterialPatternsDemoState();
}

class _MaterialPatternsDemoState extends State<MaterialPatternsDemo> {
  static const _steps = [
    (Icons.waving_hand, 'Welcome', 'Steps sit next to each other on the x axis.'),
    (Icons.tune, 'Customise', 'Next slides in from the right.'),
    (Icons.check_circle, 'Done', 'Back slides the other way.'),
  ];

  int _step = 0;
  bool _back = false;

  void _go(int delta) => setState(() {
        _back = delta < 0;
        _step += delta;
      });

  @override
  Widget build(BuildContext context) {
    final (icon, title, text) = _steps[_step];
    return Scaffold(
      appBar: AppBar(title: const Text('Shared axis + fade scale')),
      body: Column(
        children: [
          Expanded(
            child: PageTransitionSwitcher(
              reverse: _back,
              transitionBuilder: (child, primary, secondary) => SharedAxisTransition(
                animation: primary,
                secondaryAnimation: secondary,
                transitionType: SharedAxisTransitionType.horizontal,
                child: child,
              ),
              child: Center(
                key: ValueKey(_step),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(icon, size: 96),
                    const SizedBox(height: 16),
                    Text(title, style: Theme.of(context).textTheme.headlineMedium),
                    Text(text),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                OutlinedButton(
                  onPressed: _step > 0 ? () => _go(-1) : null,
                  child: const Text('Back'),
                ),
                FilledButton(
                  onPressed: _step < _steps.length - 1 ? () => _go(1) : null,
                  child: const Text('Next'),
                ),
              ],
            ),
          ),
          FilledButton.tonal(
            onPressed: () => showModal<void>(
              context: context,
              configuration: const FadeScaleTransitionConfiguration(),
              builder: (context) => AlertDialog(
                title: const Text('Fade scale'),
                content: const Text('This dialog fades and scales in.'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('Close'),
                  ),
                ],
              ),
            ),
            child: const Text('Open dialog'),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
