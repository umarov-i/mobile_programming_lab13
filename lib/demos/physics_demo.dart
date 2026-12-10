import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

class PhysicsDemo extends StatefulWidget {
  const PhysicsDemo({super.key});

  @override
  State<PhysicsDemo> createState() => _PhysicsDemoState();
}

class _PhysicsDemoState extends State<PhysicsDemo> with TickerProviderStateMixin {
  // Spring card (unbounded so the spring can overshoot).
  late final AnimationController _controller = AnimationController.unbounded(vsync: this);
  // T10: gravity drop (bounded 0..1) and bounce (unbounded spring).
  late final AnimationController _drop = AnimationController(vsync: this);
  late final AnimationController _bounce = AnimationController.unbounded(vsync: this);

  Alignment _dragAlignment = Alignment.center;
  Animation<Alignment> _animation = const AlwaysStoppedAnimation(Alignment.center);

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => setState(() => _dragAlignment = _animation.value));
    _drop.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // start 0, end 0, upward velocity: the ball hops and settles
        _bounce.animateWith(SpringSimulation(
          const SpringDescription(mass: 1, stiffness: 200, damping: 7),
          0,
          0,
          4,
        ));
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _drop.dispose();
    _bounce.dispose();
    super.dispose();
  }

  void _runSpring(Offset pixelsPerSecond, Size size) {
    _animation = _controller.drive(AlignmentTween(begin: _dragAlignment, end: Alignment.center));
    final velocity = Offset(pixelsPerSecond.dx / size.width, pixelsPerSecond.dy / size.height).distance;
    const spring = SpringDescription(mass: 1, stiffness: 180, damping: 12);
    _controller.animateWith(SpringSimulation(spring, 0, 1, -velocity));
  }

  void _dropBall() {
    _bounce.stop();
    _bounce.value = 0;
    _drop.value = 0;
    _drop.animateWith(GravitySimulation(2.0, 0.0, 1.0, 0.0));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Physics: spring')),
      body: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              onPanDown: (_) => _controller.stop(),
              onPanUpdate: (details) => setState(() {
                _dragAlignment += Alignment(
                  details.delta.dx / (size.width / 2),
                  details.delta.dy / (size.height / 2),
                );
              }),
              onPanEnd: (details) => _runSpring(details.velocity.pixelsPerSecond, size),
              child: Align(
                alignment: _dragAlignment,
                child: const Card(
                  child: Padding(padding: EdgeInsets.all(24), child: FlutterLogo(size: 96)),
                ),
              ),
            ),
          ),
          Positioned(
            right: 24,
            top: 0,
            bottom: 0,
            width: 32,
            child: IgnorePointer(
              child: LayoutBuilder(
                builder: (context, box) => AnimatedBuilder(
                  animation: Listenable.merge([_drop, _bounce]),
                  builder: (context, _) {
                    final floor = box.maxHeight - 32;
                    final hop = _bounce.value > 0 ? _bounce.value : 0.0;
                    final y = floor * _drop.value - hop * 300;
                    return Stack(children: [
                      Positioned(
                        top: y,
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                              color: Colors.orange, shape: BoxShape.circle),
                        ),
                      ),
                    ]);
                  },
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            heightFactor: 1,
            child: FilledButton(onPressed: _dropBall, child: const Text('Drop')),
          ),
        ),
      ),
    );
  }
}
