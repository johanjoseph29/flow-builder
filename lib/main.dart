import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: MyApp(),
));

enum BlockKind { trigger, condition, action }

class BlockType {
  final String label;
  final BlockKind kind;
  const BlockType(this.label, this.kind);
}

const paletteItems = [
  BlockType('Every day 8 AM', BlockKind.trigger),
  BlockType('New sale', BlockKind.trigger),
  BlockType('Stock below 5', BlockKind.condition),
  BlockType('Balance above 500', BlockKind.condition),
  BlockType('Send WhatsApp', BlockKind.action),
  BlockType('Update sheet', BlockKind.action),
];

Color colorFor(BlockKind kind) {
  switch (kind) {
    case BlockKind.trigger:
      return Colors.indigo;
    case BlockKind.condition:
      return Colors.orange;
    case BlockKind.action:
      return Colors.green;
  }
}

Widget blockChip(BlockType item) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
    decoration: BoxDecoration(
      color: colorFor(item.kind),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(
      item.label,
      style: const TextStyle(color: Colors.white),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('N8N')),
      body: Row(
        children: [
          // Palette on the left
          Container(
            width: 200,
            color: Colors.grey.shade100,
            padding: const EdgeInsets.all(12),
            child: ListView(
              children: [
                const Text(
                  'Blocks',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                for (final item in paletteItems)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: blockChip(item),
                  ),
              ],
            ),
          ),
          // Canvas on the right
          Expanded(
            child: Container(
              color: Colors.white,
              child: const Center(child: Text('Canvas')),
            ),
          ),
        ],
      ),
    );
  }
}