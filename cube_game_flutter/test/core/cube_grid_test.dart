import 'dart:math';

import 'package:cube_game_flutter/core/grid/cube_grid.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CubeGrid', () {
    test('isBorderRoom identifies edges correctly', () {
      final grid = CubeGrid(5);

      expect(grid.isBorderRoom(0, 2, 2), isTrue);
      expect(grid.isBorderRoom(4, 2, 2), isTrue);
      expect(grid.isBorderRoom(2, 2, 2), isFalse);
    });

    test('isInsideGrid rejects out-of-range coordinates', () {
      final grid = CubeGrid(5);

      expect(grid.isInsideGrid(0, 0, 0), isTrue);
      expect(grid.isInsideGrid(4, 4, 4), isTrue);
      expect(grid.isInsideGrid(-1, 0, 0), isFalse);
      expect(grid.isInsideGrid(5, 0, 0), isFalse);
    });

    test('getRoom throws for out-of-range coordinates', () {
      final grid = CubeGrid(5);

      expect(() => grid.getRoom(5, 0, 0), throwsRangeError);
    });

    test('getRandomSafeStartPosition always returns a safe interior room', () {
      final grid = CubeGrid(10);
      final rng = Random(42);

      for (int i = 0; i < 20; i++) {
        final (x, y, z) = grid.getRandomSafeStartPosition(rng);

        expect(grid.isBorderRoom(x, y, z), isFalse);
        expect(grid.isRoomSafe(x, y, z), isTrue);
      }
    });
  });
}
