import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum GameAction {
  moveForward,
  moveBack,
  moveLeft,
  moveRight,
  moveUp,
  moveDown,
}

class KeyBindings {
  KeyBindings._();

  static final KeyBindings instance = KeyBindings._();

  final Map<GameAction, LogicalKeyboardKey> _bindings = {
    GameAction.moveForward: LogicalKeyboardKey.keyW,
    GameAction.moveBack: LogicalKeyboardKey.keyS,
    GameAction.moveLeft: LogicalKeyboardKey.keyA,
    GameAction.moveRight: LogicalKeyboardKey.keyD,
    GameAction.moveUp: LogicalKeyboardKey.space,
    GameAction.moveDown: LogicalKeyboardKey.shiftLeft,
  };

  LogicalKeyboardKey keyFor(GameAction action) => _bindings[action]!;

  Future<void> rebind(GameAction action, LogicalKeyboardKey key) async {
    _bindings[action] = key;
    await _save();
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();

    for (final action in GameAction.values) {
      final keyId = prefs.getInt(_prefKey(action));
      if (keyId == null) continue;

      final key = LogicalKeyboardKey.findKeyByKeyId(keyId);
      if (key != null) {
        _bindings[action] = key;
      }
    }
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();

    for (final entry in _bindings.entries) {
      await prefs.setInt(_prefKey(entry.key), entry.value.keyId);
    }
  }

  String _prefKey(GameAction action) => 'keybinding_${action.name}';
}
