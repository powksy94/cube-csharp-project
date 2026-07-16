import 'room.dart';

const List<int> _plateNumbersPool = [
  1, 2, 3, 5, 7, 11, 13, 17, 19, 23, 25,
  27, 29, 31, 32, 37, 41, 43, 47, 49, 53, 64, 125, 128,
];

List<int> generateCoordinates(int x, int y, int z, int cubeSize) {
  int seed = x * 73 + y * 37 + z * 17 + x * y * z + 1;
  final cx = (_plateNumbersPool[seed % _plateNumbersPool.length] % cubeSize) + 1;

  seed = x * 53 + y * 97 + z * 31 + (x + 1) * (z + 1);
  final cy = (_plateNumbersPool[seed % _plateNumbersPool.length] % cubeSize) + 1;

  seed = x * 19 + y * 61 + z * 89 + (y + 1) * (z + 1);
  final cz = (_plateNumbersPool[seed % _plateNumbersPool.length] % cubeSize) + 1;

  return [cx, cy, cz];
}

List<Room> generateCube(int size) {
  final grid = List<Room?>.filled(size * size * size, null);

  for (int x = 0; x < size; x++) {
    for (int y = 0; y < size; y++) {
      for (int z = 0; z < size; z++) {
        final coords = generateCoordinates(x, y, z, size);
        grid[(x * size + y) * size + z] = Room(x, y, z, coords);
      }
    }
  }

  return List<Room>.generate(grid.length, (i) => grid[i]!);
}

(int x, int y, int z) findExit(List<Room> grid, int size) {
  for (int x = 0; x < size; x++) {
    for (int y = 0; y < size; y++) {
      for (int z = 0; z < size; z++) {
        final isBorder = x == 0 ||
            y == 0 ||
            z == 0 ||
            x == size - 1 ||
            y == size - 1 ||
            z == size - 1;

        if (isBorder && grid[(x * size + y) * size + z].isSafe) {
          return (x, y, z);
        }
      }
    }
  }

  return (-1, -1, -1);
}
