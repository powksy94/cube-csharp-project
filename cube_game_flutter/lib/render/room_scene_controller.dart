import 'package:three_js/three_js.dart' as three;

import '../core/entities/player.dart';
import '../core/grid/cube_grid.dart';
import 'room_geometry.dart';

class RoomSceneController {
  late final three.ThreeJS threeJs;
  List<three.Mesh> _currentWalls = [];
  bool _isReady = false;

  RoomSceneController({required void Function() onSetupComplete}) {
    threeJs = three.ThreeJS(
      onSetupComplete: () {
        _isReady = true;
        onSetupComplete();
      },
      setup: _setup,
    );
  }

  Future<void> _setup() async {
    threeJs.camera = three.PerspectiveCamera(
      90,
      threeJs.width / threeJs.height,
      0.1,
      100,
    );
    threeJs.camera.position.setValues(0, 0, 0);
    threeJs.camera.lookAt(three.Vector3(0, 0, -1));

    threeJs.scene = three.Scene();
    threeJs.scene.add(three.AmbientLight(0x606060));

    final pointLight = three.PointLight(0xffffff, 1, 20);
    pointLight.position.setValues(0, 0, 0);
    threeJs.scene.add(pointLight);
  }

  void rebuildRoom(CubeGrid grid, Player player) {
    for (final wall in _currentWalls) {
      threeJs.scene.remove(wall);
    }

    _currentWalls = buildRoomWalls(grid, player);

    for (final wall in _currentWalls) {
      threeJs.scene.add(wall);
    }
  }

  void dispose() {
    if (_isReady) {
      threeJs.dispose();
    }
  }
}
