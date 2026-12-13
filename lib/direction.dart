
import 'package:meta/meta.dart';

@immutable
class Direction {
  /// all possible single-step moves in the four cardinal directions (dx, dy)
  static const List<Direction> all = [
    Direction(-1, 0),
    Direction(0, -1),
    Direction(1, 0),
    Direction(0, 1),
  ];

  /// the change in the x-coordinate for this move
  final int dx;
  /// the change in the y-coordinate for this move
  final int dy;

  const Direction(this.dx, this.dy);

  @override
  String toString() {
    return dx > 0 ? 'rechts' : dx < 0 ? 'links' : dy > 0 ? 'runter' : 'rauf';
  }
}