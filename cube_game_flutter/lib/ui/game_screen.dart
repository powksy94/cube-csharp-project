import 'package:flutter/material.dart';

import '../core/entities/player.dart';
import '../core/game_manager.dart';
import '../render/room_scene_controller.dart';
import 'widgets/directional_pad.dart';
import 'widgets/hud_overlay.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final GameManager _gameManager = GameManager();
  late RoomSceneController _sceneController;
  bool _sceneReady = false;

  @override
  void initState() {
    super.initState();
    _startNewGame();
  }

  void _startNewGame() {
    _gameManager.startGame();
    _sceneController = RoomSceneController(
      onSetupComplete: () {
        _sceneController.rebuildRoom(_gameManager.grid, _gameManager.player);
        setState(() => _sceneReady = true);
      },
    );
  }

  void _handleDirection(Direction direction) {
    setState(() {
      _gameManager.processMove(direction);
      _sceneController.rebuildRoom(_gameManager.grid, _gameManager.player);
    });
  }

  void _handleNewGame() {
    _sceneController.dispose();
    setState(() {
      _sceneReady = false;
      _startNewGame();
    });
  }

  @override
  void dispose() {
    _sceneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final player = _gameManager.player;

    return Scaffold(
      backgroundColor: const Color(0xff1e1e2e),
      body: Stack(
        children: [
          Positioned.fill(child: _sceneController.threeJs.build()),
          if (!_sceneReady)
            const Center(
              child: CircularProgressIndicator(color: Color(0xffcba6f7)),
            ),
          Positioned.fill(
            child: HudOverlay(
              statusMessage: _gameManager.statusMessage,
              x: player.x,
              y: player.y,
              z: player.z,
              moveCount: player.moveCount,
              onNewGame: _handleNewGame,
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 110),
              child: DirectionalPad(
                enabled: _sceneReady && !_gameManager.isGameOver,
                onDirection: _handleDirection,
                plateNumbers: _gameManager.peekAdjacentPlateNumbers(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
