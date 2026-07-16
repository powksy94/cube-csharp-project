import 'package:flutter/material.dart';

import '../../core/entities/player.dart';

class DirectionalPad extends StatelessWidget {
  final void Function(Direction direction) onDirection;
  final bool enabled;

  const DirectionalPad({
    super.key,
    required this.onDirection, 
    this.enabled = true,
  });

  Widget _button(String label, Direction direction) {
    return SizedBox(
      width: 70,
      height: 50,
      child: ElevatedButton(
        onPressed: enabled ? () => onDirection(direction) : null,
        child: Text(label),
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