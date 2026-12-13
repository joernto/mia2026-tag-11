import 'dart:io';

import 'package:meta/meta.dart';

import 'block_move.dart';
import 'field.dart';
import 'direction.dart';

/// {@macro node}
@immutable
class Node {
  /// maximum depth allowed in the search tree
  static const int maxDepth = 130;

  /// the name of the file where the result will be stored
  static const resultFileName = 'result.txt';

  /// the file where the result will be stored
  static File? resultFile;

  /// the parent node (null for the root node)
  final Node? parent;

  /// the child nodes of this node (empty for leaf nodes)
  final List<Node> children;

  /// the move that led to this node (null for the root node)
  final BlockMove? blockMove;

  /// the field configuration at this node
  final Field field;

  /// the possible moves from this node
  final List<BlockMove> possibleMoves;

  /// the depth of this node in the tree (root has depth 0)
  final int depth;

  /// {@template node}
  /// The node class represents a node in the search tree for solving the puzzle.
  /// {@endtemplate}
  const Node(
    this.parent,
    this.children,
    this.blockMove,
    this.field,
    this.possibleMoves,
    this.depth,
  );

  /// Creates an initial node with the given parent, children, move, and field.
  ///
  /// The possibleMoves will be calculated based on the field
  ///
  /// The depth will be depth of parent node plus one.
  factory Node.initial(Node? parent, BlockMove? blockMove, Field field) {
    final depth = (parent?.depth ?? -1) + 1;

    // add the field to the library to keep track of it
    // if we reach this field configuration again, we can check its depth in the library
    Field.addToLibrary(field);

    // are we ready?
    if (Field.isSolved(field)) {
      print('Zug $depth: Lösung gefunden!!!');
      final newNode = Node(parent, [], blockMove, field, [], depth);
      newNode.logAllMovesUntilHere();
      return newNode;
    }

    // check if we have reached the maximum depth
    if (depth >= maxDepth) {
      // print('Zug $depth: MAX TIEFE ERREICHT');
      final newNode = Node(parent, [], blockMove, field, [], depth);
      return newNode;
    }

    // calculate possible moves for the current field
    final moves = calcPossibleMoves(field, depth + 1);

    // if there are no possible moves, this is a dead end
    if (moves.isEmpty) {
      // print('Zug $depth: SACKGASSE');
      return Node(parent, [], blockMove, field, [], depth);
    }

    // otherwise, create a new node with all possible children
    return Node(parent, [], blockMove, field, moves, depth).addAllChildren();
  }

  /// returns a copy of this node with the given properties modified
  Node copyWith({
    Node? parent,
    List<Node>? children,
    BlockMove? blockMove,
    Field? field,
    List<BlockMove>? possibleMoves,
    int? depth,
  }) {
    final newNode = Node(
      parent ?? this.parent,
      children ?? this.children,
      blockMove ?? this.blockMove,
      field ?? this.field,
      possibleMoves ?? this.possibleMoves,
      depth ?? this.depth,
    );
    return newNode;
  }

  /// returns a copy of this node with a new child, resulting from the given [blockMove]
  Node? addChild(BlockMove blockMove) {
    final newField = field.moveBlock(blockMove.blockIndex, blockMove.direction);

    // check if this field configuration already exists in the library
    final existingDepth = Field.alreadyHave(newField);
    if (existingDepth != null) {
      // if it exists in the library with a higher depth, we can continue and remove it from the library
      // because we are now on a shorter path than in the previous one
      if (existingDepth > depth) {
        Field.removeFromLibrary(newField);
      } else {
        // otherwise we stop this path here
        return null;
      }
    }

    // create the new child node with the updated field configuration
    // and return the current node with the new child added
    final newChild = Node.initial(this, blockMove, newField);
    return copyWith(children: [...children, newChild]);
  }

  /// returns a copy of this node with new children, resulting from all possible block moves
  Node addAllChildren() {
    var newNode = this;
    for (final blockMove in possibleMoves) {
      final child = newNode.addChild(blockMove);
      if (child != null) {
        newNode = child;
      }
    }
    return newNode;
  }

  /// Calculates all possible moves for the given [field] at the current [depth].
  /// Returns a list of [BlockMove] objects representing the valid moves.
  static List<BlockMove> calcPossibleMoves(Field field, int depth) {
    final moves = <BlockMove>[];
    for (final dir in Direction.all) {
      for (int i = 0; i < field.blocks.length; i++) {
        final existingDepth = Field.alreadyHave(field.moveBlock(i, dir));
        if (field.canMoveBlock(i, dir) &&
            (existingDepth == null || existingDepth > depth)) {
          moves.add(BlockMove(i, field.blocks[i].name, dir));
        }
      }
    }
    return moves;
  }

  /// writes the sequence of moves leading to this node to the result file.
  /// this is called when we find a successfull path to the solution
  void logAllMovesUntilHere() {
    final moves = <BlockMove>[];
    Node? current = this;
    while (current?.blockMove != null) {
      moves.add(current!.blockMove!);
      current = current.parent;
    }
    final result = moves.reversed.toList();

    try {
      // ensure the result file exists and has the header
      if (resultFile == null) {
        resultFile = File(resultFileName);
        resultFile!.writeAsStringSync('Ergebnisse:\n\n');
      }

      resultFile!.writeAsStringSync(
        'Zug ${result.length}:\n',
        mode: FileMode.append,
      );

      // write all moves, one per line
      resultFile!.writeAsStringSync(result.join('\n'), mode: FileMode.append);
      resultFile!.writeAsStringSync('\n\n', mode: FileMode.append);

      print('Lösung mit $depth Zügen in $resultFileName gesichert.');
    } catch (e) {
      print('Fehler beim Schreiben in $resultFileName: $e');
      exit(1);
    }
  }
}
