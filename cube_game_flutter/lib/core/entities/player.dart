enum Direction { north, south, east, west, up, down }

class Player {
  int x;
  int y;
  int z;

  final int startX;
  final int startY;
  final int startZ;

  bool isAlive = true;
  int moveCount = 0;

  final List<(int x, int y, int z)> _visitedRooms = [];
  List<(int x, int y, int z)> get visitedRooms => List.unmodifiable(_visitedRooms);

  Player(this.startX, this.startY, this.startZ)
      : x = startX,
        y = startY,
        z = startZ {
    _visitedRooms.add((x, y, z));
  }

  bool tryMove(Direction direction, int gridSize) {
    if (!isAlive) return false;

    int newX = x;
    int newY = y;
    int newZ = z;

    switch (direction) {
      case Direction.north:
        newZ -= 1;
        break;
      case Direction.south:
        newZ += 1;
        break;
      case Direction.east:
        newX += 1;
        break;
      case Direction.west:
        newX -= 1;
        break;
      case Direction.up:
        newY += 1;
        break;
      case Direction.down:
        newY -= 1;
        break;
    }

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

  (int x, int y, int z) getPosition() => (x, y, z);

  @override
  String toString() {
    return 'Player at ($x,$y,$z) | Alive: $isAlive | Moves: $moveCount';
  }
}
