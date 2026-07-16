import 'package:flutter/material.dart';

import '../../core/entities/player.dart';

class DirectionalPad extends StatelessWidget {
  final void Function(Direction direction) onDirection;
  final bool enabled;
  final Map<Direction, List<int>?> plateNumbers;

  const DirectionalPad({
    super.key,
    required this.onDirection,
    required this.plateNumbers,
    this.enabled = true,
  });

  Widget _button(String label, Direction direction) {
    final plates = plateNumbers[direction];

    return SizedBox(
      width: 80,
      height: 66,
      child: ElevatedButton(
        onPressed: enabled && plates != null ? () => onDirection(direction) : null,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: const TextStyle(fontSize: 11)),
            const SizedBox(height: 2),
            Text(
              plates == null ? '—' : plates.join(','),
              style: const TextStyle(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _button('▲ Up', Direction.up),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _button('⬡ Fwd', Direction.north),
            _button('◄ Left', Direction.west),
            _button('► Right', Direction.east),
            _button('⬡ Back', Direction.south),
          ],
        ),
        _button('▼ Down', Direction.down),
      ],
    );
  }
}
