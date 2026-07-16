import 'package:flutter/material.dart';

import 'vertical_move_buttons.dart';
import 'virtual_joystick.dart';

class TouchControlsOverlay extends StatefulWidget {
  final bool enabled;
  final void Function(
    double x,
    double y, {
    required bool movingUp,
    required bool movingDown,
  }) onMovementChanged;
  final void Function(double x, double y) onLookChanged;

  const TouchControlsOverlay({
    super.key,
    required this.enabled,
    required this.onMovementChanged,
    required this.onLookChanged,
  });

  @override
  State<TouchControlsOverlay> createState() => _TouchControlsOverlayState();
}

class _TouchControlsOverlayState extends State<TouchControlsOverlay> {
  double _joystickX = 0;
  double _joystickY = 0;
  bool _movingUp = false;
  bool _movingDown = false;

  void _pushMovement() {
    widget.onMovementChanged(
      _joystickX,
      _joystickY,
      movingUp: _movingUp,
      movingDown: _movingDown,
    );
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !widget.enabled,
      child: Stack(
        children: [
          Positioned(
            left: 24,
            bottom: 40,
            child: VirtualJoystick(
              onChanged: (x, y) {
                _joystickX = x;
                _joystickY = y;
                _pushMovement();
              },
            ),
          ),
          Positioned(
            right: 24,
            bottom: 40,
            child: VirtualJoystick(onChanged: widget.onLookChanged),
          ),
          Positioned(
            right: 24,
            bottom: 170,
            child: VerticalMoveButtons(
              onUpChanged: (pressed) {
                _movingUp = pressed;
                _pushMovement();
              },
              onDownChanged: (pressed) {
                _movingDown = pressed;
                _pushMovement();
              },
            ),
          ),
        ],
      ),
    );
  }
}
