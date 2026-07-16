import 'package:flutter/material.dart';

class HudOverlay extends StatelessWidget {
  final String statusMessage;
  final int x;
  final int y;
  final int z;
  final int moveCount;
  final VoidCallback onNewGame;

  const HudOverlay({
    super.key,
    required this.statusMessage,
    required this.x,
    required this.y,
    required this.z,
    required this.moveCount,
    required this.onNewGame,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Text(
            statusMessage,
            style: const TextStyle(fontSize: 16, color: Color(0xffcdd6f4)),
            textAlign: TextAlign.center,
          ),
        ),
        const Spacer(),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Position: ($x,$y,$z)',
              style: const TextStyle(fontSize: 14, color: Color(0xffa6e3a1)),
            ),
            const SizedBox(width: 20),
            Text(
              'Moves: $moveCount',
              style: const TextStyle(fontSize: 14, color: Color(0xff89b4fa)),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: onNewGame,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xffcba6f7),
            foregroundColor: const Color(0xff1e1e2e),
          ),
          child: const Text('🔄 New Game'),
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
