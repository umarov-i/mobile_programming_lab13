import 'package:flutter/material.dart';

class _Item {
  const _Item(this.name, this.note);
  final String name;
  final String note;
}

/// T14: shopping list with AnimatedList.
class ShoppingListDemo extends StatefulWidget {
  const ShoppingListDemo({super.key});

  @override
  State<ShoppingListDemo> createState() => _ShoppingListDemoState();
}

class _ShoppingListDemoState extends State<ShoppingListDemo> {
  static const _duration = Duration(milliseconds: 300);

  final _listKey = GlobalKey<AnimatedListState>();
  final _field = TextEditingController();
  final _items = <_Item>[
    const _Item('Milk', '2 litres'),
    const _Item('Bread', 'whole wheat'),
    const _Item('Rice', '1 kg'),
  ];
  bool _clearing = false;

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  void _add() {
    final name = _field.text.trim();
    if (name.isEmpty) return;
    _field.clear();
    setState(() => _items.insert(0, _Item(name, 'just added'))); // data first
    _listKey.currentState!.insertItem(0, duration: _duration);
  }

  void _remove(int index) {
    if (index < 0 || index >= _items.length) return;
    final removed = _items.removeAt(index);
    setState(() {});
    _listKey.currentState!.removeItem(
      index,
      (context, animation) => SizeTransition(
        sizeFactor: animation,
        child: FadeTransition(
          opacity: animation,
          child: _row(removed, removing: true),
        ),
      ),
      duration: _duration,
    );
  }

  Future<void> _clearAll() async {
    if (_clearing) return;
    _clearing = true;
    while (mounted && _items.isNotEmpty) {
      _remove(0);
      await Future<void>.delayed(const Duration(milliseconds: 80));
    }
    _clearing = false;
  }

  Widget _row(_Item item, {bool removing = false}) {
    return Card(
      child: ListTile(
        title: Text(item.name),
        subtitle: Text(removing ? 'removing…' : item.note),
        trailing: removing
            ? null
            : IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => _remove(_items.indexOf(item)),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final count = _items.length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shopping list'),
        actions: [TextButton(onPressed: _clearAll, child: const Text('Clear all'))],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _field,
                    decoration: const InputDecoration(
                      hintText: 'Add an item…',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                    onSubmitted: (_) => _add(),
                  ),
                ),
                const SizedBox(width: 8),
                FilledButton(onPressed: _add, child: const Text('Add')),
              ],
            ),
          ),
          Expanded(
            child: Stack(
              children: [
                AnimatedList(
                  key: _listKey,
                  initialItemCount: _items.length,
                  itemBuilder: (context, index, animation) => SlideTransition(
                    position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                        .animate(CurvedAnimation(parent: animation, curve: Curves.easeOut)),
                    child: _row(_items[index]),
                  ),
                ),
                if (_items.isEmpty) const Center(child: Text('Your list is empty')),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: OutlinedButton(
              onPressed: null,
              child: Text(count == 1 ? '1 item' : '$count items'),
            ),
          ),
        ],
      ),
    );
  }
}
