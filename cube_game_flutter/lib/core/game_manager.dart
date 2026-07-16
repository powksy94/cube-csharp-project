import 'dart:math';

import 'entities/player.dart';
import 'grid/cube_grid.dart';
import 'rooms/room.dart';

class GameManager {
  final int size;

  late CubeGrid _grid;
  late Player _player;
  late (int, int, int) _exit;

  bool isGameOver = false;
  bool isVictory = false;
  String statusMessage = '';

  GameManager({this.size = 26});

  void startGame() {
    _grid = CubeGrid(size);
    _exit = _grid.findExit();

    final (startX, startY, startZ) = _grid.getRandomSafeStartPosition(Random());
    _player = Player(startX, startY, startZ);

    isGameOver = false;
    isVictory = false;
    statusMessage = 'Game started. Find exit!';
  }

  void processMove(Direction direction) {
    if (isGameOver) return;

    final moved = _player.tryMove(direction, size);

    if (!moved) {
      statusMessage = "Can't move in that direction.";
      return;
    }

    final (x, y, z) = _player.getPosition();
    final currentRoom = _grid.getRoom(x, y, z);

    if (!currentRoom.isSafe) {
      _player.kill();
      isGameOver = true;
      statusMessage = '💀 Trap triggered at ($x,$y,$z)! Game over.';
      return;
    }

    final (exitX, exitY, exitZ) = _exit;
    if (x == exitX && y == exitY && z == exitZ) {
      isVictory = true;
      isGameOver = true;
      statusMessage = '🎉 You found the exit at ($x,$y,$z)! You win!';
      return;
    }

    statusMessage =
        'Moved to ($x,$y,$z). Room is safe. Moves:${_player.moveCount}';
  }

  Room getCurrentRoom() {
    final (x, y, z) = _player.getPosition();
    return _grid.getRoom(x, y, z);
  }

  Player get player => _player;

  CubeGrid get grid => _grid;

  Map<Direction, List<int>?> peekAdjacentPlateNumbers() {
    final result = <Direction, List<int>?>{};

    for (final direction in Direction.values) {
      final (dx, dy, dz) = directionDelta(direction);
      final nx = _player.x + dx;
      final ny = _player.y + dy;
      final nz = _player.z + dz;

      result[direction] = _grid.isInsideGrid(nx, ny, nz)
          ? _grid.getRoom(nx, ny, nz).plateNumbers
          : null;
    }

    return result;
  }

  @override
  String toString() {
    return 'GameManager | Size: $size | Exit $_exit | $_player';
  }
}
