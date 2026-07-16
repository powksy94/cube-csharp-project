import 'package:cube_game_flutter/core/math_engine.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('isPrime', () {
    test('recognizes primes', () {
      expect(isPrime(7), isTrue);
      expect(isPrime(2), isTrue);
    });

    test('rejects non-primes', () {
      expect(isPrime(10), isFalse);
      expect(isPrime(1), isFalse);
    });
  });

  group('isPrimePower', () {
    test('recognizes prime powers', () {
      expect(isPrimePower(4), isTrue);
      expect(isPrimePower(8), isTrue);
    });

    test('rejects non-prime-powers', () {
      expect(isPrimePower(6), isFalse);
      expect(isPrimePower(1), isFalse);
    });
  });

  group('isRoomSafe', () {
    test('room with no prime-power plates is safe', () {
      expect(isRoomSafe([1, 6, 14]), isTrue);
    });

    test('room with a prime-power plate is unsafe', () {
      expect(isRoomSafe([4, 6, 14]), isFalse);
    });
  });
}
