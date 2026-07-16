import 'package:cube_game_flutter/core/entities/player.dart';
import 'package:cube_game_flutter/core/game_manager.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GameManager', () {
    test('startGame spawns the player in a safe, non-border room', () {
      final manager = GameManager(size: 10);
      manager.startGame();

      expect(manager.isGameOver, isFalse);
      expect(manager.isVictory, isFalse);
      expect(manager.player.isAlive, isTrue);
      expect(manager.getCurrentRoom().isSafe, isTrue);
    });

    test('processMove is a no-op once the game is over', () {
      final manager = GameManager(size: 10);
      manager.startGame();
      manager.isGameOver = true;

      final moveCountBefore = manager.player.moveCount;
      manager.processMove(Direction.north);

      expect(manager.player.moveCount, moveCountBefore);
    });

    test('processMove reports an invalid move without changing position', () {
      final manager = GameManager(size: 10);
      manager.startGame();

      manager.player
        ..x = 0
        ..y = 0
        ..z = 0;

      manager.processMove(Direction.west);

      expect(manager.statusMessage, "Can't move in that direction.");
      expect(manager.player.getPosition(), (0, 0, 0));
    });
  });
}
