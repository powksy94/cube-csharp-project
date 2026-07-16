import 'package:flutter/material.dart';

class VerticalMoveButtons extends StatelessWidget {
  final void Function(bool pressed) onUpChanged;
  final void Function(bool pressed) onDownChanged;

  const VerticalMoveButtons({
    super.key,
    required this.onUpChanged,
    required this.onDownChanged,
  });

  Widget _button(IconData icon, void Function(bool) onChanged) {
    return GestureDetector(
      onTapDown: (_) => onChanged(true),
      onTapUp: (_) => onChanged(false),
      onTapCancel: () => onChanged(false),
      child: Container(
        width: 56,
        height: 56,
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.08),
          border: Border.all(color: Colors.white24, width: 2),
        ),
        child: Icon(icon, color: Colors.white70),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _button(Icons.keyboard_arrow_up, onUpChanged),
        _button(Icons.keyboard_arrow_down, onDownChanged),
      ],
    );
  }
}
