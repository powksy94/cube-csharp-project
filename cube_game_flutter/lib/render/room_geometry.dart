import 'dart:math' show pi;

import 'package:three_js/three_js.dart' as three;

import '../core/entities/player.dart';
import '../core/grid/cube_grid.dart';

const double roomSize = 4.0;
const double _half = roomSize / 2;
const double _hatchInsetRatio = 0.9;

const int _wallColor = 0x37474f;
const int _hatchColor = 0x0d0d0d;

List<three.Mesh> _buildWallUnit({
  required double positionX,
  required double positionY,
  required double positionZ,
  required double rotationX,
  required double rotationY,
  required bool isOpen,
}) {
  final wallMaterial = three.MeshBasicMaterial({
    three.MaterialProperty.color: _wallColor,
    three.MaterialProperty.side: three.DoubleSide,
  });
  final wall = three.Mesh(
    three.PlaneGeometry(roomSize, roomSize),
    wallMaterial,
  );
  wall.position.setValues(positionX, positionY, positionZ);
  wall.rotation.x = rotationX;
  wall.rotation.y = rotationY;

  if (!isOpen) {
    return [wall];
  }

  final hatchMaterial = three.MeshBasicMaterial({
    three.MaterialProperty.color: _hatchColor,
    three.MaterialProperty.side: three.DoubleSide,
  });
  final hatch = three.Mesh(
    three.PlaneGeometry(roomSize * 0.5, roomSize * 0.5),
    hatchMaterial,
  );
  hatch.position.setValues(
    positionX * _hatchInsetRatio,
    positionY * _hatchInsetRatio,
    positionZ * _hatchInsetRatio,
  );
  hatch.rotation.x = rotationX;
  hatch.rotation.y = rotationY;

  return [wall, hatch];
}

Map<Direction, bool> computeOpenDirections(CubeGrid grid, Player player) {
  final result = <Direction, bool>{};

  for (final direction in Direction.values) {
    final (dx, dy, dz) = directionDelta(direction);
    result[direction] =
        grid.isInsideGrid(player.x + dx, player.y + dy, player.z + dz);
  }

  return result;
}

List<three.Mesh> buildRoomWalls(CubeGrid grid, Player player) {
  final openDirections = computeOpenDirections(grid, player);

  return [
    ..._buildWallUnit(
      positionX: 0,
      positionY: 0,
      positionZ: -_half,
      rotationX: 0,
      rotationY: 0,
      isOpen: openDirections[Direction.north]!,
    ),
    ..._buildWallUnit(
      positionX: 0,
      positionY: 0,
      positionZ: _half,
      rotationX: 0,
      rotationY: pi,
      isOpen: openDirections[Direction.south]!,
    ),
    ..._buildWallUnit(
      positionX: _half,
      positionY: 0,
      positionZ: 0,
      rotationX: 0,
      rotationY: -pi / 2,
      isOpen: openDirections[Direction.east]!,
    ),
    ..._buildWallUnit(
      positionX: -_half,
      positionY: 0,
      positionZ: 0,
      rotationX: 0,
      rotationY: pi / 2,
      isOpen: openDirections[Direction.west]!,
    ),
    ..._buildWallUnit(
      positionX: 0,
      positionY: _half,
      positionZ: 0,
      rotationX: pi / 2,
      rotationY: 0,
      isOpen: openDirections[Direction.up]!,
    ),
    ..._buildWallUnit(
      positionX: 0,
      positionY: -_half,
      positionZ: 0,
      rotationX: -pi / 2,
      rotationY: 0,
      isOpen: openDirections[Direction.down]!,
    ),
  ];
}
