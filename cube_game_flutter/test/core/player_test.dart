import 'package:cube_game_flutter/core/entities/player.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Player', () {
    test('starts alive at the given position with one visited room', () {
      final player = Player(1, 2, 3);

      expect(player.x, 1);
      expect(player.y, 2);
      expect(player.z, 3);
      expect(player.isAlive, isTrue);
      expect(player.moveCount, 0);
      expect(player.hasVisited(1, 2, 3), isTrue);
    });

    test('tryMove updates position and move count for each direction', () {
      final player = Player(2, 2, 2);

      expect(player.tryMove(Direction.north, 5), isTrue);
      expect(player.getPosition(), (2, 2, 1));

      expect(player.tryMove(Direction.south, 5), isTrue);
      expect(player.getPosition(), (2, 2, 2));

      expect(player.tryMove(Direction.east, 5), isTrue);
      expect(player.getPosition(), (3, 2, 2));

      expect(player.tryMove(Direction.west, 5), isTrue);
      expect(player.getPosition(), (2, 2, 2));

      expect(player.tryMove(Direction.up, 5), isTrue);
      expect(player.getPosition(), (2, 3, 2));

      expect(player.tryMove(Direction.down, 5), isTrue);
      expect(player.getPosition(), (2, 2, 2));

      expect(player.moveCount, 6);
    });

    test('tryMove rejects moves that would leave the grid', () {
      final player = Player(0, 0, 0);

      expect(player.tryMove(Direction.west, 5), isFalse);
      expect(player.tryMove(Direction.down, 5), isFalse);
      expect(player.tryMove(Direction.north, 5), isFalse);
      expect(player.getPosition(), (0, 0, 0));
      expect(player.moveCount, 0);
    });

    test('kill stops further movement', () {
      final player = Player(2, 2, 2);
      player.kill();

      expect(player.isAlive, isFalse);
      expect(player.tryMove(Direction.north, 5), isFalse);
    });
  });
}
