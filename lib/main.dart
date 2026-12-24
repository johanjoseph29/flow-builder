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
class PlacedBlock{
  final BlockType type;
  Offset position;
  PlacedBlock(this.type,this.position);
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

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<PlacedBlock> placed = [];
  final GlobalKey canvasKey = GlobalKey();

  // Converts the screen position of a drop into canvas coordinates
  void addBlock(BlockType type, Offset globalPosition) {
    final box = canvasKey.currentContext!.findRenderObject() as RenderBox;
    final local = box.globalToLocal(globalPosition);
    setState(() {
      placed.add(PlacedBlock(type, local));
    });
  }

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
                    child: Draggable<BlockType>(
                      data: item,
                      // Keep the copy under the finger at the grab point
                      dragAnchorStrategy: pointerDragAnchorStrategy,
                      // Slightly see-through copy while moving
                      feedback: Material(
                        color: Colors.transparent,
                        child: Opacity(
                          opacity: 0.85,
                          child: blockChip(item),
                        ),
                      ),
                      // Faded original stays in the palette during the drag
                      childWhenDragging: Opacity(
                        opacity: 0.4,
                        child: blockChip(item),
                      ),
                      child: blockChip(item),
                    ),
                  ),
              ],
            ),
          ),
          // Canvas on the right
          Expanded(
            child: DragTarget<BlockType>(
              onAcceptWithDetails: (details) =>
                  addBlock(details.data, details.offset),
              builder: (context, candidate, rejected) {
                return Container(
                  key: canvasKey,
                  color: Colors.white,
                  child: Stack(
                    children: [
                      for (final b in placed)
                        Positioned(
                          left: b.position.dx,
                          top: b.position.dy,
                          child: blockChip(b.type),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}