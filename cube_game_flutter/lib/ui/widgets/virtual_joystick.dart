import 'package:flutter/material.dart';

class VirtualJoystick extends StatefulWidget {
  final void Function(double x, double y) onChanged;
  final double size;

  const VirtualJoystick({
    super.key,
    required this.onChanged,
    this.size = 120,
  });

  @override
  State<VirtualJoystick> createState() => _VirtualJoystickState();
}

class _VirtualJoystickState extends State<VirtualJoystick> {
  Offset _knobOffset = Offset.zero;

  void _updateFromLocalPosition(Offset localPosition) {
    final center = Offset(widget.size / 2, widget.size / 2);
    final radius = widget.size / 2;
    var delta = localPosition - center;

    if (delta.distance > radius) {
      delta = Offset.fromDirection(delta.direction, radius);
    }

    setState(() => _knobOffset = delta);

    widget.onChanged(delta.dx / radius, -delta.dy / radius);
  }

  void _reset() {
    setState(() => _knobOffset = Offset.zero);
    widget.onChanged(0, 0);
  }

  @override
  Widget build(BuildContext context) {
    final radius = widget.size / 2;

    return GestureDetector(
      onPanStart: (details) => _updateFromLocalPosition(details.localPosition),
      onPanUpdate: (details) => _updateFromLocalPosition(details.localPosition),
      onPanEnd: (_) => _reset(),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.08),
          border: Border.all(color: Colors.white24, width: 2),
        ),
        child: Align(
          alignment: Alignment(
            _knobOffset.dx / radius,
            _knobOffset.dy / radius,
          ),
          child: Container(
            width: widget.size * 0.4,
            height: widget.size * 0.4,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xffcba6f7),
            ),
          ),
        ),
      ),
    );
  }
}
