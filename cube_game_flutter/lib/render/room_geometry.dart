import 'dart:math' show pi;

import 'package:three_js/three_js.dart' as three;

import '../core/entities/player.dart';
import '../core/grid/cube_grid.dart';

const double roomSize = 4.0;
const double _half = roomSize / 2;

const int _openWallColor = 0x2e7d32;
const int _blockedWallColor = 0x424242;

(int, int, int) _delta(Direction direction) {
  switch (direction) {
    case Direction.north:
      return (0, 0, -1);
    case Direction.south:
      return (0, 0, 1);
    case Direction.east:
      return (1, 0, 0);
    case Direction.west:
      return (-1, 0, 0);
    case Direction.up:
      return (0, 1, 0);
    case Direction.down:
      return (0, -1, 0);
  }
}

three.Mesh _buildWall({
  required double positionX,
  required double positionY,
  required double positionZ,
  required double rotationX,
  required double rotationY,
  required bool isOpen,
}) {
  final geometry = three.PlaneGeometry(roomSize, roomSize);
  final material = three.MeshBasicMaterial({
    three.MaterialProperty.color: isOpen ? _openWallColor : _blockedWallColor,
    three.MaterialProperty.side: three.DoubleSide,
  });

  final wall = three.Mesh(geometry, material);
  wall.position.setValues(positionX, positionY, positionZ);
  wall.rotation.x = rotationX;
  wall.rotation.y = rotationY;

  return wall;
}

List<three.Mesh> buildRoomWalls(CubeGrid grid, Player player) {
  bool isOpen(Direction direction) {
    final (dx, dy, dz) = _delta(direction);
    return grid.isInsideGrid(player.x + dx, player.y + dy, player.z + dz);
  }

  return [
    _buildWall(
      positionX: 0,
      positionY: 0,
      positionZ: -_half,
      rotationX: 0,
      rotationY: 0,
      isOpen: isOpen(Direction.north),
    ),
    _buildWall(
      positionX: 0,
      positionY: 0,
      positionZ: _half,
      rotationX: 0,
      rotationY: pi,
      isOpen: isOpen(Direction.south),
    ),
    _buildWall(
      positionX: _half,
      positionY: 0,
      positionZ: 0,
      rotationX: 0,
      rotationY: -pi / 2,
      isOpen: isOpen(Direction.east),
    ),
    _buildWall(
      positionX: -_half,
      positionY: 0,
      positionZ: 0,
      rotationX: 0,
      rotationY: pi / 2,
      isOpen: isOpen(Direction.west),
    ),
    _buildWall(
      positionX: 0,
      positionY: _half,
      positionZ: 0,
      rotationX: pi / 2,
      rotationY: 0,
      isOpen: isOpen(Direction.up),
    ),
    _buildWall(
      positionX: 0,
      positionY: -_half,
      positionZ: 0,
      rotationX: -pi / 2,
      rotationY: 0,
      isOpen: isOpen(Direction.down),
    ),
  ];
}
