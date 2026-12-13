
import 'package:meta/meta.dart';
import 'direction.dart';



/// {@macro block_move}
@immutable
class BlockMove {
  /// the index of the block to move
  final int blockIndex;
  /// the name of the block to move, only used for logging and display purposes
  final String blockName;
  /// the coordinate change for this block move
  final Direction direction;

  /// {@template block_move}
  /// the class BlockMove represents a move of a block with [blockIndex] and [blockName] in a certain [direction] within the field
  /// [blockName] is only used for logging and display purposes
  /// {@endtemplate}
  const BlockMove(this.blockIndex, this.blockName, this.direction);

  @override
  String toString() {
    return 'Kiste $blockName -> $direction';
  }
}