import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(
  debugShowCheckedModeBanner: false,
  home: MyApp(),
));
enum BlockKind{trigger,condition,action}
class BlockType{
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
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("N8N"),

      ),
      body: Row(
        children: [
          // Palette on the left
          Container(
            width: 200,
            color: Colors.grey.shade100,
            padding: const EdgeInsets.all(12),
            child: const Text('Blocks'),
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
