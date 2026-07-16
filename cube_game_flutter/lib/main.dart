import 'package:flutter/material.dart';
import 'package:three_js/three_js.dart' as three;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'CubeGame 3D Spike',
      home: SpinningCubeDemo(),
    );
  }
}

class SpinningCubeDemo extends StatefulWidget {
  const SpinningCubeDemo({super.key});

  @override
  State<SpinningCubeDemo> createState() => _SpinningCubeDemoState();
}

class _SpinningCubeDemoState extends State<SpinningCubeDemo> {
  late final three.ThreeJS threeJs;
  late three.Mesh cube;

  @override
  void initState() {
    super.initState();
    threeJs = three.ThreeJS(
      onSetupComplete: () => setState(() {}),
      setup: _setup,
    );
  }

  Future<void> _setup() async {
    threeJs.camera = three.PerspectiveCamera(
      45,
      threeJs.width / threeJs.height,
      1,
      1000,
    );
    threeJs.camera.position.setValues(0, 0, 5);

    threeJs.scene = three.Scene();

    final geometry = three.BoxGeometry(1, 1, 1);
    final material = three.MeshBasicMaterial({three.MaterialProperty.color: 0x00ff00});
    cube = three.Mesh(geometry, material);
    threeJs.scene.add(cube);

    threeJs.addAnimationEvent((dt) {
      cube.rotation.x += 0.5 * dt;
      cube.rotation.y += 0.3 * dt;
    });
  }

  @override
  void dispose() {
    threeJs.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Spike: three_js spinning cube')),
      body: threeJs.build(),
    );
  }
}
