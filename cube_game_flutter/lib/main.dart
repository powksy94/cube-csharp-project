import 'package:flutter/material.dart';

import 'core/game_manager.dart';
import 'render/room_scene_controller.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'CubeGame 3D Room Spike',
      home: RoomSpikeScreen(),
    );
  }
}

class RoomSpikeScreen extends StatefulWidget {
  const RoomSpikeScreen({super.key});

  @override
  State<RoomSpikeScreen> createState() => _RoomSpikeScreenState();
}

class _RoomSpikeScreenState extends State<RoomSpikeScreen> {
  final GameManager _gameManager = GameManager(size: 10);
  late final RoomSceneController _sceneController;

  @override
  void initState() {
    super.initState();
    _gameManager.startGame();
    _sceneController = RoomSceneController(
      onSetupComplete: () {
        _sceneController.rebuildRoom(_gameManager.grid, _gameManager.player);
        setState(() {});
      },
    );
  }

  @override
  void dispose() {
    _sceneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Spike: room walls')),
      body: _sceneController.threeJs.build(),
    );
  }
}
