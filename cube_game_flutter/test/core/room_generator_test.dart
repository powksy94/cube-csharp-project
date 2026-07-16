import 'package:cube_game_flutter/core/rooms/room_generator.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('generateCube', () {
    test('produces size^3 rooms with correct coordinates', () {
      const size = 5;
      final grid = generateCube(size);

      expect(grid.length, size * size * size);

      for (int x = 0; x < size; x++) {
        for (int y = 0; y < size; y++) {
          for (int z = 0; z < size; z++) {
            final room = grid[(x * size + y) * size + z];
            expect(room.x, x);
            expect(room.y, y);
            expect(room.z, z);
            expect(room.plateNumbers.length, 3);
          }
        }
      }
    });
  });

  group('findExit', () {
    test('finds a safe border room when one exists', () {
      const size = 5;
      final grid = generateCube(size);
      final (x, y, z) = findExit(grid, size);

      if (x == -1) {
        expect((x, y, z), (-1, -1, -1));
      } else {
        final isBorder = x == 0 ||
            y == 0 ||
            z == 0 ||
            x == size - 1 ||
            y == size - 1 ||
            z == size - 1;
        expect(isBorder, isTrue);
        expect(grid[(x * size + y) * size + z].isSafe, isTrue);
      }
    });
  });
}
