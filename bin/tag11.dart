import 'package:tag11/block.dart';
import 'package:tag11/field.dart';
import 'package:tag11/node.dart';

void main(List<String> arguments) {
  final rootField = Field([
    Block(name: 'F', x: 1, y: 0, width: 2, height: 2),

    Block(name: 'A', x: 0, y: 0, width: 1, height: 2),
    Block(name: 'B', x: 3, y: 0, width: 1, height: 2),
    Block(name: 'C', x: 0, y: 2, width: 1, height: 2),
    Block(name: 'D', x: 3, y: 2, width: 1, height: 2),

    Block(name: 'P', x: 1, y: 2, width: 2, height: 1),

    Block(name: '1', x: 1, y: 3, width: 1, height: 1),
    Block(name: '2', x: 2, y: 3, width: 1, height: 1),
    Block(name: '3', x: 0, y: 4, width: 1, height: 1),
    Block(name: '4', x: 3, y: 4, width: 1, height: 1),
  ], 0);

  // ignore: unused_local_variable
  final rootNode = Node.initial(null, null, rootField);

  print('\nFERTIG.');
  print('Ergebnisse sind in result.txt gespeichert.');
}
