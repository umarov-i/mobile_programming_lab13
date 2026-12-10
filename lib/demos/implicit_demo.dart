import 'package:flutter/material.dart';

class ImplicitDemo extends StatefulWidget {
  const ImplicitDemo({super.key});

  @override
  State<ImplicitDemo> createState() => _ImplicitDemoState();
}

class _ImplicitDemoState extends State<ImplicitDemo> {
  bool _big = false;
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Implicit animations')),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                key: const Key('box'),
                duration: const Duration(milliseconds: 600),
                curve: Curves.easeInOut,
                width: _big ? 220 : 100,
                height: _big ? 220 : 100,
                decoration: BoxDecoration(
                  color: _big ? Colors.teal : Colors.orange,
                  borderRadius: BorderRadius.circular(_big ? 48 : 8),
                ),
              ),
              const SizedBox(height: 24),
              AnimatedOpacity(
                opacity: _big ? 1.0 : 0.2,
                duration: const Duration(milliseconds: 400),
                child: const Text('Hello, motion!'),
              ),
              const SizedBox(height: 16),
              // T4: more implicit widgets, same _big flag
              AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOutBack, // overshoots, then settles
                style: TextStyle(
                  fontSize: _big ? 28 : 16,
                  color: _big ? Colors.teal : Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
                child: const Text('Styled text'),
              ),
              AnimatedPadding(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOut,
                padding: EdgeInsets.symmetric(horizontal: _big ? 80 : 8, vertical: 8),
                child: const Text('Padded text'),
              ),
              SizedBox(
                width: 300,
                height: 48,
                child: AnimatedAlign(
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOut,
                  alignment: _big ? Alignment.centerRight : Alignment.centerLeft,
                  child: const Icon(Icons.flight, size: 32),
                ),
              ),
              const SizedBox(height: 16),
              // T5: counter in an AnimatedSwitcher
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) => FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(scale: animation, child: child),
                    ),
                    // Without this key the Text keeps the same type and
                    // position, so the switcher sees "no change" and does not animate.
                    child: Text(
                      '$_count',
                      key: ValueKey(_count),
                      style: Theme.of(context).textTheme.headlineMedium,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () => setState(() => _count++),
                  ),
                ],
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => setState(() => _big = !_big),
        child: const Icon(Icons.play_arrow),
      ),
    );
  }
}
