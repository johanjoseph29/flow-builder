import 'package:flutter/material.dart';
import 'block_type.dart';

class PlacedBlock {
  final BlockType type;
  Offset position;
  PlacedBlock(this.type, this.position);
}