import 'package:flutter/material.dart';

const _colors = [Colors.red, Colors.green, Colors.blue, Colors.amber];
const _labels = ['Red', 'Green', 'Blue', 'Amber'];
const _radius = BorderRadius.all(Radius.circular(16));
const _labelStyle =
    TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold);

class HeroDemo extends StatelessWidget {
  const HeroDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Shared element (Hero)')),
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16),
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: [
          for (final (i, color) in _colors.indexed)
            GestureDetector(
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => HeroDetail(index: i)),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'box-$i',
                    child: ClipRRect(
                      borderRadius: _radius,
                      child: Container(color: color),
                    ),
                  ),
                  Positioned(
                    left: 12,
                    bottom: 12,
                    child: Hero(
                      tag: 'title-$i',
                      child: Material(
                        color: Colors.transparent,
                        child: Text(_labels[i], style: _labelStyle),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class HeroDetail extends StatelessWidget {
  const HeroDetail({super.key, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('box-$index')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Hero(
              tag: 'box-$index',
              child: ClipRRect(
                borderRadius: _radius,
                child: Container(height: 300, color: _colors[index]),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Hero(
              tag: 'title-$index',
              child: Material(
                color: Colors.transparent,
                child: Text(
                  _labels[index],
                  style: _labelStyle.copyWith(color: _colors[index], fontSize: 28),
                ),
              ),
            ),
          ),
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Same tag on two routes: Flutter flies the widget between them.'),
          ),
        ],
      ),
    );
  }
}
