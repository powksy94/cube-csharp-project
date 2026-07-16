import 'package:flutter/material.dart';

import '../../core/entities/player.dart';

class PlateNumbersPanel extends StatelessWidget {
  final Map<Direction, List<int>?> plateNumbers;

  const PlateNumbersPanel({super.key, required this.plateNumbers});

  static const _labels = {
    Direction.north: 'Fwd',
    Direction.south: 'Back',
    Direction.east: 'Right',
    Direction.west: 'Left',
    Direction.up: 'Up',
    Direction.down: 'Down',
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: Direction.values.map((direction) {
          final plates = plateNumbers[direction];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 1),
            child: Text(
              '${_labels[direction]}: ${plates == null ? '—' : plates.join(',')}',
              style: const TextStyle(color: Colors.white70, fontSize: 12),
            ),
          );
        }).toList(),
      ),
    );
  }
}
