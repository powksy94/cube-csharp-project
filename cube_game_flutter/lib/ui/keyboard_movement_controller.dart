import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show KeyEventResult;

import '../settings/key_bindings.dart';

class KeyboardMovementController {
  final Set<LogicalKeyboardKey> _pressedKeys = {};

  bool _isDown(GameAction action, [LogicalKeyboardKey? fallback]) {
    return _pressedKeys.contains(KeyBindings.instance.keyFor(action)) ||
        (fallback != null && _pressedKeys.contains(fallback));
  }

  KeyEventResult handleKeyEvent(
    KeyEvent event, {
    required void Function(
      double x,
      double y, {
      required bool movingUp,
      required bool movingDown,
    }) onMovementChanged,
  }) {
    if (event is KeyDownEvent) {
      _pressedKeys.add(event.logicalKey);
    } else if (event is KeyUpEvent) {
      _pressedKeys.remove(event.logicalKey);
    }

    final forward = _isDown(GameAction.moveForward, LogicalKeyboardKey.arrowUp);
    final back = _isDown(GameAction.moveBack, LogicalKeyboardKey.arrowDown);
    final left = _isDown(GameAction.moveLeft, LogicalKeyboardKey.arrowLeft);
    final right = _isDown(GameAction.moveRight, LogicalKeyboardKey.arrowRight);

    onMovementChanged(
      (right ? 1 : 0) - (left ? 1 : 0),
      (forward ? 1 : 0) - (back ? 1 : 0),
      movingUp: _isDown(GameAction.moveUp),
      movingDown: _isDown(GameAction.moveDown),
    );

    return KeyEventResult.handled;
  }

  void reset() => _pressedKeys.clear();
}
