import 'dart:math';

import '../rooms/room.dart';
import '../rooms/room_generator.dart' as room_generator;

class CubeGrid {
  final int size;
  final List<Room> _rooms;

  CubeGrid(this.size) : _rooms = room_generator.generateCube(size);

  int _index(int x, int y, int z) => (x * size + y) * size + z;

  Room getRoom(int x, int y, int z) {
    if (!isInsideGrid(x, y, z)) {
      throw RangeError('Position outside the grid');
    }
    return _rooms[_index(x, y, z)];
  }

  bool isRoomSafe(int x, int y, int z) => getRoom(x, y, z).isSafe;

  bool isInsideGrid(int x, int y, int z) {
    return x >= 0 && x < size && y >= 0 && y < size && z >= 0 && z < size;
  }

  bool isBorderRoom(int x, int y, int z) {
    return x == 0 ||
        x == size - 1 ||
        y == 0 ||
        y == size - 1 ||
        z == 0 ||
        z == size - 1;
  }

  (int x, int y, int z) findExit() => room_generator.findExit(_rooms, size);

  (int x, int y, int z) getRandomSafeStartPosition(Random rng) {
    final candidates = <(int, int, int)>[];

    for (int x = 1; x <= size - 2; x++) {
      for (int y = 1; y <= size - 2; y++) {
        for (int z = 1; z <= size - 2; z++) {
          if (isRoomSafe(x, y, z)) {
            candidates.add((x, y, z));
          }
        }
      }
    }

    if (candidates.isEmpty) {
      throw StateError('No safe starting room found');
    }

    return candidates[rng.nextInt(candidates.length)];
  }

  @override
  String toString() => 'CubeGrid [$size*$size*$size]';
}
