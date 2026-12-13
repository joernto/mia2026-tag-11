import 'package:collection/collection.dart';
import 'package:meta/meta.dart';

import 'block.dart';
import 'direction.dart';

/// {@macro field}
@immutable
class Field {
  static const int width = 4;
  static const int height = 5;
  static const ListEquality<Block> blockListEquality = ListEquality(); 
  static final List<Field> library = [];
  static int nextFieldCount = 100;

  /// checks if the given field is already in the library and returns its depth if found, or null otherwise
  static int? alreadyHave(Field field) {
    final fieldInLibrary = library.firstWhereOrNull((f) => f == field);
    if (fieldInLibrary == null) {
      return null;
    }
    return fieldInLibrary.depth;
  }

  /// adds the given field to the library
  static void addToLibrary(Field field) {
    final existingDepth = alreadyHave(field);
    if (existingDepth != null) {
      if (existingDepth <= field.depth) {
        throw Exception('Field is already in the library with lower or equal depth');
      }
    }

    library.add(field);
    if (library.length >= nextFieldCount) {
      print('$nextFieldCount verschiedene Spielfeldkombinationen erreicht.');
      nextFieldCount += 100;
    }
  }

  /// removes the given field from the library
  static void removeFromLibrary(Field field) {
    final index = library.indexWhere((f) => f == field);
    if (index != -1) {
      library.removeAt(index);
    } else {
      print('Fehler: Spielfeld nicht in der Bibliothek gefunden.');
    }
  }

  /// the list of blocks in this field
  final List<Block> blocks;
  final int depth;

  /// {@template field}
  /// the Field class represents the state of the puzzle,
  /// including the positions of all [blocks] and the [depth] of this configuration in the search tree.
  /// {@endtemplate}
  const Field(this.blocks, this.depth);

  /// returns a copy of this field with the given blocks
  Field copyWith({List<Block>? blocks, int? depth}) {
    return Field(blocks ?? this.blocks, depth ?? this.depth);
  }

  /// returns the index of the block occupying the cell at the given coordinates (x, y), or null if the cell is empty
  int? getBlockAtPosition(int x, int y) {
    for (var idx = 0; idx < blocks.length; idx++) {
      final block = blocks[idx];
      if (x >= block.x && x < block.x + block.width && y >= block.y && y < block.y + block.height) {
        return idx; // return block index if occupied
      }
    }
    return null; // return null if not occupied
  }

  /// returns true if the block at the given index can move by the given direction without going out of bounds or colliding with other blocks
  bool canMoveBlock(int index, Direction direction) {
    if (!blocks[index].canMove(direction)) {
      return false;
    }

    final newBlock = blocks[index].move(direction);
    final newX = newBlock.x;
    final newY = newBlock.y;

    // Check if new position collides with other blocks
    for (int x = newX; x < newX + newBlock.width; x++) {
      for (int y = newY; y < newY + newBlock.height; y++) {
        // Check if this cell is occupied by another block.
        // Exclude the block itself from collision check.
        final occupyingBlockIndex = getBlockAtPosition(x, y);
        if (occupyingBlockIndex != null && occupyingBlockIndex != index) {
          return false;
        }
      }
    }

    return true;
  }

  /// returns a new field with the block at the given index moved by the given direction.
  /// The depth of the new field will be incremented by 1 compared to the current field.
  Field moveBlock(int index, Direction direction) {
    final updatedBlocks = List<Block>.from(blocks);
    updatedBlocks[index] = updatedBlocks[index].move(direction);
    return copyWith(blocks: updatedBlocks, depth: depth+1);
  }

  /// returns true if any block in the field is in its solved position
  static bool isSolved(Field field) => field.blocks.any((block) => block.isSolved);

  /// Overrides the equality operator to compare fields based on their blocks.
  /// Two fields are considered equal if they have the same number of blocks and each block in one field has a corresponding block in the other field.
  /// Note: Blocks are equal if the have the same x, y, width, and height. The name of the block is not considered for equality.
  @override
  operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! Field) return false;
    if (other.blocks.length != blocks.length) return false;

    for (final block in blocks) {
      final otherBlock = other.blocks.firstWhereOrNull((b) => b == block);
      if (otherBlock == null) return false;
    }
    return true;
  }


  /// Overrides the hashCode getter to provide a hash code based on the blocks in the field.
  /// The hash code is calculated using the x, y, width, and height of each block, ignoring the block's name.
  /// The hash code is unordered, meaning the order of blocks does not affect the hash code.
  @override
  int get hashCode => Object.hashAllUnordered(blocks.map((b) => {b.x, b.y, b.width, b.height}));
}