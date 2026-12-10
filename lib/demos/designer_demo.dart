import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:lottie/lottie.dart';
import 'package:rive/rive.dart' as rive; // prefixed: avoids name clashes

// Change these to match the .riv file you downloaded.
const kRiveAsset = 'assets/rive/demo.riv';
const kRiveMachine = 'State Machine 1';
const kRiveInput = 'Hover'; // a boolean input of that state machine

class DesignerDemo extends StatefulWidget {
  const DesignerDemo({super.key});

  @override
  State<DesignerDemo> createState() => _DesignerDemoState();
}

class _DesignerDemoState extends State<DesignerDemo> with TickerProviderStateMixin {
  late final AnimationController _success = AnimationController(vsync: this);
  late final AnimationController _like = AnimationController(vsync: this);

  late final Future<bool> _hasRive =
      rootBundle.load(kRiveAsset).then<bool>((_) => true, onError: (_) => false);

  bool _liked = false;
  rive.SMIInput<bool>? _riveInput;

  @override
  void dispose() {
    _success.dispose();
    _like.dispose();
    super.dispose();
  }

  void _toggleLike() {
    setState(() => _liked = !_liked);
    _liked ? _like.forward() : _like.reverse();
  }

  void _onRiveInit(rive.Artboard artboard) {
    final c = rive.StateMachineController.fromArtboard(artboard, kRiveMachine);
    if (c == null) return;
    artboard.addController(c);
    _riveInput = c.findInput<bool>(kRiveInput);
  }

  void _toggleRiveInput() {
    final input = _riveInput;
    if (input != null) input.value = !input.value;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lottie and Rive')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Lottie: exported from After Effects as JSON'),
          Lottie.asset(
            'assets/lottie/success.json',
            controller: _success,
            height: 160,
            onLoaded: (composition) {
              _success
                ..duration = composition.duration
                ..forward();
            },
          ),
          FilledButton(
            onPressed: () => _success.forward(from: 0),
            child: const Text('Play again'),
          ),
          const SizedBox(height: 24),
          const Text('Lottie like button: tap = forward, tap again = reverse'),
          GestureDetector(
            onTap: _toggleLike,
            child: Lottie.asset(
              'assets/lottie/like.json',
              controller: _like,
              height: 120,
              onLoaded: (composition) => _like.duration = composition.duration,
            ),
          ),
          Center(child: Text(_liked ? 'Liked' : 'Not liked')),
          const SizedBox(height: 24),
          const Text('Rive: a .riv file with its own state machine'),
          SizedBox(
            height: 240,
            child: FutureBuilder<bool>(
              future: _hasRive,
              builder: (context, snapshot) {
                if (snapshot.data != true) {
                  return const Center(
                    child: Text('Put a .riv file at assets/rive/demo.riv'),
                  );
                }
                return rive.RiveAnimation.asset(
                  kRiveAsset,
                  fit: BoxFit.contain,
                  onInit: _onRiveInit,
                );
              },
            ),
          ),
          FilledButton(
            onPressed: _toggleRiveInput,
            child: const Text('Toggle Rive input'),
          ),
        ],
      ),
    );
  }
}
