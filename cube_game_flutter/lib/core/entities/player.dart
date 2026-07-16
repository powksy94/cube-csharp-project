enum Direction { north, south, east, west, up, down }

(int, int, int) directionDelta(Direction direction) {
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

class Player {
  int x;
  int y;
  int z;

  final int startX;
  final int startY;
  final int startZ;

  bool isAlive = true;
  int moveCount = 0;

  final List<(int, int, int)> _visitedRooms = [];
  List<(int, int, int)> get visitedRooms => List.unmodifiable(_visitedRooms);

  Player(this.startX, this.startY, this.startZ)
      : x = startX,
        y = startY,
        z = startZ {
    _visitedRooms.add((x, y, z));
  }

  bool tryMove(Direction direction, int gridSize) {
    if (!isAlive) return false;

    final (dx, dy, dz) = directionDelta(direction);
    final newX = x + dx;
    final newY = y + dy;
    final newZ = z + dz;

    if (!_isInsideGrid(newX, newY, newZ, gridSize)) return false;

    x = newX;
    y = newY;
    z = newZ;
    moveCount++;
    _visitedRooms.add((x, y, z));

    return true;
  }

  bool _isInsideGrid(int x, int y, int z, int gridSize) {
    return x >= 0 && x < gridSize && y >= 0 && y < gridSize && z >= 0 && z < gridSize;
  }

  void kill() {
    isAlive = false;
  }

  bool hasVisited(int x, int y, int z) {
    return _visitedRooms.contains((x, y, z));
  }

  (int, int, int) getPosition() => (x, y, z);

  @override
  String toString() {
    return 'Player at ($x,$y,$z) | Alive: $isAlive | Moves: $moveCount';
  }
}
