import 'package:flutter/material.dart';

class RangeSegment {
  final double start;
  final double end;
  final String label;
  final Color color;             

  RangeSegment({
    required this.start,
    required this.end,
    required this.label,
    required this.color,
  });
}
