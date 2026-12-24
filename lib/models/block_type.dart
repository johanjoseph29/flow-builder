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