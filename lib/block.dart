import 'package:meta/meta.dart';

import 'field.dart';
import 'direction.dart';

/// {@macro block}
@immutable
class Block {
  final String name;
  final int width;
  final int height;
  final int x;
  final int y;


  /// {@template block}
  /// The Block class represents a single block in the puzzle, including its [name], [width], [height], and its position ([x], [y]).
  /// {@endtemplate}
  /// The Block class represents a single block in the puzzle, including its [name], [width], [height], and its position ([x], [y]).
  const Block({required this.name, required this.width, required this.height, required this.x, required this.y});

  /// is true, if this block is the target block (the one named 'F')
  bool get isTarget => name == 'F';

  /// returns true if the block can move by the given direction without going out of bounds
  bool canMove(Direction direction) {
    return (x + direction.dx >= 0 && y + direction.dy >= 0 && x + width - 1 + direction.dx < Field.width && y + height - 1 + direction.dy < Field.height);
  }

  /// returns a new block with the given properties replaced (if provided)
  Block copyWith({String? name, int? width, int? height, int? x, int? y}) {
    return Block(
      name: name ?? this.name,
      width: width ?? this.width,
      height: height ?? this.height,
      x: x ?? this.x,
      y: y ?? this.y,
    );
  }

  /// returns a new block moved by the given direction
  Block move(Direction direction) {
    return copyWith(x: x + direction.dx, y: y + direction.dy);
  }

  /// returns true if this block is the target and is in the solved position (in front of the exit)
  bool get isSolved => isTarget && x == 1 && y == 3;

  /// returns true if this block is equal to another block (ignoring the name)
  @override
  operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Block &&
        width == other.width &&
        height == other.height &&
        x == other.x &&
        y == other.y;
  }

  /// returns the hash code for this block (ignoring the name)
  @override
  int get hashCode => Object.hash(width, height, x, y);
}