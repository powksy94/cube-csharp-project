import 'dart:math' show cos, sin;

import 'package:three_js/three_js.dart' as three;

import '../core/entities/player.dart';
import '../core/grid/cube_grid.dart';
import 'room_geometry.dart';

const double _maxPitch = 1.4;
const double _playerRadius = 0.3;
const double _moveSpeed = 3.0;
const double _hatchHalfExtent = 1.0;
const double _bound = (roomSize / 2) - _playerRadius;
const double _lookSpeed = 2.0;

class RoomSceneController {
  late final three.ThreeJS threeJs;
  final void Function(Direction direction) onHatchReached;

  List<three.Mesh> _currentWalls = [];
  Map<Direction, bool> _openDirections = {};
  bool _isReady = false;

  double _yaw = 0;
  double _pitch = 0;

  double _localX = 0;
  double _localY = 0;
  double _localZ = 0;
  double _joystickX = 0;
  double _joystickY = 0;
  bool _movingUp = false;
  bool _movingDown = false;
  double _lookX = 0;
  double _lookY = 0;

  RoomSceneController({
    required void Function() onSetupComplete,
    required this.onHatchReached,
  }) {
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

    threeJs.addAnimationEvent((dt) => _updateMovement(dt));
  }

  void rebuildRoom(CubeGrid grid, Player player) {
    for (final wall in _currentWalls) {
      threeJs.scene.remove(wall);
    }

    _currentWalls = buildRoomWalls(grid, player);
    _openDirections = computeOpenDirections(grid, player);

    for (final wall in _currentWalls) {
      threeJs.scene.add(wall);
    }

    _localX = 0;
    _localY = 0;
    _localZ = 0;
    threeJs.camera.position.setValues(0, 0, 0);
  }

  void setMovementInput(
    double joystickX,
    double joystickY, {
    required bool movingUp,
    required bool movingDown,
  }) {
    _joystickX = joystickX;
    _joystickY = joystickY;
    _movingUp = movingUp;
    _movingDown = movingDown;
  }

  void setLookInput(double lookX, double lookY) {
    _lookX = lookX;
    _lookY = lookY;
  }

  void rotateCamera(double deltaYaw, double deltaPitch) {
    _yaw -= deltaYaw;
    _pitch = (_pitch - deltaPitch).clamp(-_maxPitch, _maxPitch);

    threeJs.camera.rotation.x = _pitch;
    threeJs.camera.rotation.y = _yaw;
  }

  void _updateMovement(double dt) {
    if (_lookX != 0 || _lookY != 0) {
      rotateCamera(_lookX * _lookSpeed * dt, -_lookY * _lookSpeed * dt);
    }

    final forwardX = -sin(_yaw);
    final forwardZ = -cos(_yaw);
    final rightX = cos(_yaw);
    final rightZ = -sin(_yaw);

    final moveX =
        (_joystickY * forwardX + _joystickX * rightX) * _moveSpeed * dt;
    final moveZ =
        (_joystickY * forwardZ + _joystickX * rightZ) * _moveSpeed * dt;
    double moveY = 0;
    if (_movingUp) moveY += _moveSpeed * dt;
    if (_movingDown) moveY -= _moveSpeed * dt;

    final proposedX = _localX + moveX;
    final proposedY = _localY + moveY;
    final proposedZ = _localZ + moveZ;

    if (proposedZ <= -_bound && _tryEnterHatch(Direction.north, _localX, _localY)) return;
    if (proposedZ >= _bound && _tryEnterHatch(Direction.south, _localX, _localY)) return;
    if (proposedX >= _bound && _tryEnterHatch(Direction.east, _localY, _localZ)) return;
    if (proposedX <= -_bound && _tryEnterHatch(Direction.west, _localY, _localZ)) return;
    if (proposedY >= _bound && _tryEnterHatch(Direction.up, _localX, _localZ)) return;
    if (proposedY <= -_bound && _tryEnterHatch(Direction.down, _localX, _localZ)) return;

    _localX = proposedX.clamp(-_bound, _bound);
    _localY = proposedY.clamp(-_bound, _bound);
    _localZ = proposedZ.clamp(-_bound, _bound);

    threeJs.camera.position.setValues(_localX, _localY, _localZ);
  }

  bool _tryEnterHatch(Direction direction, double lateral1, double lateral2) {
    if (_openDirections[direction] != true) return false;
    if (lateral1.abs() > _hatchHalfExtent || lateral2.abs() > _hatchHalfExtent) {
      return false;
    }

    onHatchReached(direction);
    return true;
  }

  void dispose() {
    if (_isReady) {
      threeJs.dispose();
    }
  }
}
