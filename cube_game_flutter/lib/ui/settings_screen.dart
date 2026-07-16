import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../settings/key_bindings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  GameAction? _listeningFor;

  static const _labels = {
    GameAction.moveForward: 'Move Forward',
    GameAction.moveBack: 'Move Back',
    GameAction.moveLeft: 'Move Left',
    GameAction.moveRight: 'Move Right',
    GameAction.moveUp: 'Move Up',
    GameAction.moveDown: 'Move Down',
  };

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    final action = _listeningFor;
    if (action == null) return KeyEventResult.ignored;
    if (event is! KeyDownEvent) return KeyEventResult.handled;

    KeyBindings.instance.rebind(action, event.logicalKey);
    setState(() => _listeningFor = null);

    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      autofocus: true,
      onKeyEvent: _handleKeyEvent,
      child: Scaffold(
        backgroundColor: const Color(0xff0a0a0a),
        appBar: AppBar(
          backgroundColor: const Color(0xff0a0a0a),
          title: const Text('Settings'),
        ),
        body: ListView(
          children: GameAction.values.map((action) {
            final isListening = _listeningFor == action;
            return ListTile(
              title: Text(
                _labels[action]!,
                style: const TextStyle(color: Colors.white),
              ),
              trailing: Text(
                isListening
                    ? 'Press a key...'
                    : KeyBindings.instance.keyFor(action).keyLabel,
                style: TextStyle(
                  color: isListening ? const Color(0xffcba6f7) : Colors.white70,
                ),
              ),
              onTap: () => setState(() => _listeningFor = action),
            );
          }).toList(),
        ),
      ),
    );
  }
}
