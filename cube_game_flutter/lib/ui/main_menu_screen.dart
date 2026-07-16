import 'package:flutter/material.dart';

import 'game_screen.dart';
import 'settings_screen.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0a0a0a),
      body: Stack(
        children: [
          const Align(
            alignment: Alignment(0, -0.6),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'THE CUBE',
                  style: TextStyle(
                    color: Color(0xffFF4444),
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'Survive. Calculate. Escape.',
                  style: TextStyle(color: Color(0xff888888), fontSize: 16),
                ),
              ],
            ),
          ),
          Center(
            child: SizedBox(
              width: 250,
              height: 50,
              child: OutlinedButton(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const GameScreen()),
                  );
                },
                style: OutlinedButton.styleFrom(
                  backgroundColor: const Color(0xff1a1a1a),
                  foregroundColor: const Color(0xffFF4444),
                  side: const BorderSide(color: Color(0xffFF4444), width: 2),
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                child: const Text('ENTER INTO THE CUBE'),
              ),
            ),
          ),
          Align(
            alignment: const Alignment(0, 0.25),
            child: TextButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              },
              child: const Text(
                'SETTINGS',
                style: TextStyle(color: Color(0xff888888)),
              ),
            ),
          ),
          const Align(
            alignment: Alignment.bottomRight,
            child: Padding(
              padding: EdgeInsets.all(10),
              child: Text(
                'v0.1',
                style: TextStyle(color: Color(0xff333333), fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
