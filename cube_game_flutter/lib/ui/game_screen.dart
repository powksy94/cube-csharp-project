import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;
import 'package:flutter/material.dart';

import '../core/entities/player.dart';
import '../core/game_manager.dart';
import '../render/room_scene_controller.dart';
import 'keyboard_movement_controller.dart';
import 'widgets/hud_overlay.dart';
import 'widgets/plate_numbers_panel.dart';
import 'widgets/touch_controls_overlay.dart';

bool get _isTouchPlatform =>
    defaultTargetPlatform == TargetPlatform.android ||
    defaultTargetPlatform == TargetPlatform.iOS;

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final GameManager _gameManager = GameManager();
  late RoomSceneController _sceneController;
  bool _sceneReady = false;

  final KeyboardMovementController _keyboard = KeyboardMovementController();
  final FocusNode _focusNode = FocusNode();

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
      onHatchReached: _handleHatchReached,
    );
  }

  void _handleHatchReached(Direction direction) {
    _gameManager.processMove(direction);
    _sceneController.rebuildRoom(_gameManager.grid, _gameManager.player);
    setState(() {});
  }

  void _handleNewGame() {
    _sceneController.dispose();
    setState(() {
      _sceneReady = false;
      _keyboard.reset();
      _startNewGame();
    });
  }

  @override
  void dispose() {
    _sceneController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final player = _gameManager.player;
    final controlsEnabled = _sceneReady && !_gameManager.isGameOver;

    return Focus(
      focusNode: _focusNode,
      autofocus: true,
      onKeyEvent: (node, event) => _keyboard.handleKeyEvent(
        event,
        onMovementChanged: _sceneController.setMovementInput,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xff1e1e2e),
        body: Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onPanUpdate: (details) {
                  _sceneController.rotateCamera(
                    details.delta.dx * 0.01,
                    details.delta.dy * 0.01,
                  );
                },
                child: _sceneController.threeJs.build(),
              ),
            ),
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
            Positioned(
              top: 60,
              right: 12,
              child: PlateNumbersPanel(
                plateNumbers: _gameManager.peekAdjacentPlateNumbers(),
              ),
            ),
            if (_isTouchPlatform)
              TouchControlsOverlay(
                enabled: controlsEnabled,
                onMovementChanged: _sceneController.setMovementInput,
                onLookChanged: _sceneController.setLookInput,
              ),
          ],
        ),
      ),
    );
  }
}
