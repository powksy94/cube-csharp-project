import '../math_engine.dart';

class Room {
  final int x;
  final int y;
  final int z;
  final List<int> plateNumbers;

  Room(
    this.x,
    this.y,
    this.z,
    this.plateNumbers
  );

  bool get isSafe => isRoomSafe(plateNumbers);

  @override
  String toString() {
    final plates = plateNumbers.join(',');
    return 'Room ($x,$y,$z) [$plates] -> ${isSafe ? 'SAFE' : 'DANGER'}';
  }
}