import 'package:test/test.dart';
import 'package:tag11/block.dart';
import 'package:tag11/direction.dart';
import 'package:tag11/field.dart';

void main() {
  group('Field', () {
    group('constants', () {
      test('width is 4', () {
        expect(Field.width, 4);
      });

      test('height is 5', () {
        expect(Field.height, 5);
      });
    });

    group('constructor', () {
      test('creates a field with blocks', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.blocks, blocks);
        expect(field.blocks.length, 1);
      });

      test('creates a field with multiple blocks', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 2, height: 1, x: 1, y: 1),
          Block(name: 'F', width: 1, height: 1, x: 3, y: 2),
        ];
        final field = Field(blocks, 0);

        expect(field.blocks.length, 3);
        expect(field.blocks[0].name, 'A');
        expect(field.blocks[1].name, 'B');
        expect(field.blocks[2].name, 'F');
      });

      test('creates an empty field', () {
        final field = Field([], 0);
        expect(field.blocks, isEmpty);
      });
    });

    group('copyWith', () {
      test('creates a copy with same blocks if no argument provided', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);
        final copied = field.copyWith();

        expect(copied.blocks, field.blocks);
      });

      test('creates a copy with new blocks', () {
        final originalBlocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final newBlocks = [
          Block(name: 'B', width: 1, height: 1, x: 1, y: 1),
        ];
        final field = Field(originalBlocks, 0);
        final copied = field.copyWith(blocks: newBlocks);

        expect(copied.blocks, newBlocks);
        expect(copied.blocks[0].name, 'B');
        expect(field.blocks[0].name, 'A');
      });

      test('original field is not modified', () {
        final originalBlocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final newBlocks = [
          Block(name: 'B', width: 1, height: 1, x: 1, y: 1),
        ];
        final field = Field(originalBlocks, 0);
        field.copyWith(blocks: newBlocks);

        expect(field.blocks[0].name, 'A');
      });
    });

    group('getBlockAtPosition', () {
      test('returns blobk index for cell occupied by block', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.getBlockAtPosition(0, 0), 0);
      });

      test('returns null for empty cell', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.getBlockAtPosition(1, 1), null);
      });

      test('returns block index for any cell of multi-cell block', () {
        final blocks = [
          Block(name: 'A', width: 2, height: 2, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.getBlockAtPosition(0, 0), 0);
        expect(field.getBlockAtPosition(1, 0), 0);
        expect(field.getBlockAtPosition(0, 1), 0);
        expect(field.getBlockAtPosition(1, 1), 0);
      });

      test('returns null for cells outside multi-cell block', () {
        final blocks = [
          Block(name: 'A', width: 2, height: 2, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.getBlockAtPosition(2, 0), null);
        expect(field.getBlockAtPosition(0, 2), null);
        expect(field.getBlockAtPosition(2, 2), null);
      });

      test('handles multiple blocks', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 2, y: 2),
        ];
        final field = Field(blocks, 0);

        expect(field.getBlockAtPosition(0, 0), 0);
        expect(field.getBlockAtPosition(1, 1), null);
        expect(field.getBlockAtPosition(2, 2), 1);
      });

      test('handles empty field', () {
        final field = Field([], 0);

        expect(field.getBlockAtPosition(0, 0), null);
        expect(field.getBlockAtPosition(3, 4), null);
      });
    });

    group('canMoveBlock', () {
      test('returns true when block can move left', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 1, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(-1, 0)), true);
      });

      test('returns false when block cannot move out of bounds', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(-1, 0)), false);
      });

      test('returns false when move would cause collision', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 1, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(1, 0)), false);
      });

      test('returns true when move avoids collision', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 2, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(1, 0)), true);
      });

      test('handles moving block down', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 0, y: 2),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(0, 1)), true);
      });

      test('blocks collision when moving down into another block', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 0, y: 1),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(0, 1)), false);
      });

      test('handles multi-cell blocks', () {
        final blocks = [
          Block(name: 'A', width: 2, height: 2, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 2, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(1, 0)), false);
      });

      test('allows multi-cell block movement when no collision', () {
        final blocks = [
          Block(name: 'A', width: 2, height: 2, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 3, y: 2),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(1, 0)), true);
      });

      test('prevents out of bounds at top', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(0, -1)), false);
      });

      test('prevents out of bounds at right', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 3, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(1, 0)), false);
      });

      test('prevents out of bounds at bottom', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 4),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(0, 1)), false);
      });

      test('handles partial multi-cell block collision', () {
        final blocks = [
          Block(name: 'A', width: 2, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 1, y: 1),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(0, 1)), false);
      });

    });

    group('moveBlock', () {
      test('moves a single block to new position', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);
        final direction = Direction(1, 0);
        final newField = field.moveBlock(0, direction);

        expect(newField.blocks[0].x, 1);
        expect(newField.blocks[0].y, 0);
        expect(newField.blocks[0].name, 'A');
      });

      test('moves the correct block when multiple blocks exist', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 2, y: 2),
        ];
        final field = Field(blocks, 0);
        final newField = field.moveBlock(1, Direction(0, 1));

        expect(newField.blocks[0].x, 0);
        expect(newField.blocks[0].y, 0);
        expect(newField.blocks[1].x, 2);
        expect(newField.blocks[1].y, 3);
      });

      test('does not modify the original field', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);
        field.moveBlock(0, Direction(1, 0));

        expect(field.blocks[0].x, 0);
        expect(field.blocks[0].y, 0);
      });

      test('moves multi-cell blocks', () {
        final blocks = [
          Block(name: 'A', width: 2, height: 2, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);
        final newField = field.moveBlock(0, Direction(1, 1));

        expect(newField.blocks[0].x, 1);
        expect(newField.blocks[0].y, 1);
        expect(newField.blocks[0].width, 2);
        expect(newField.blocks[0].height, 2);
      });

      test('moves in all four directions', () {
        final baseBlock = Block(name: 'A', width: 1, height: 1, x: 2, y: 2);
        final field = Field([baseBlock], 0);

        final left = field.moveBlock(0, Direction(-1, 0));
        expect(left.blocks[0].x, 1);

        final right = field.moveBlock(0, Direction(1, 0));
        expect(right.blocks[0].x, 3);

        final up = field.moveBlock(0, Direction(0, -1));
        expect(up.blocks[0].y, 1);

        final down = field.moveBlock(0, Direction(0, 1));
        expect(down.blocks[0].y, 3);
      });

      test('preserves other blocks when moving one', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 2, y: 2),
          Block(name: 'C', width: 1, height: 1, x: 3, y: 3),
        ];
        final field = Field(blocks, 0);
        final newField = field.moveBlock(1, Direction(-1, -1));

        expect(newField.blocks[0].x, 0);
        expect(newField.blocks[0].y, 0);
        expect(newField.blocks[1].x, 1);
        expect(newField.blocks[1].y, 1);
        expect(newField.blocks[2].x, 3);
        expect(newField.blocks[2].y, 3);
      });
    });

    group('isSolved', () {
      test('returns true when target block is at solved position', () {
        final blocks = [
          Block(name: 'F', width: 1, height: 1, x: 1, y: 3),
        ];
        final field = Field(blocks, 0);

        expect(Field.isSolved(field), true);
      });

      test('returns false when target block is not at solved position', () {
        final blocks = [
          Block(name: 'F', width: 1, height: 1, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(Field.isSolved(field), false);
      });

      test('returns false when no target block exists', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 1, y: 3),
          Block(name: 'B', width: 1, height: 1, x: 2, y: 2),
        ];
        final field = Field(blocks, 0);

        expect(Field.isSolved(field), false);
      });

      test('returns true even with other blocks when target is solved', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'F', width: 1, height: 1, x: 1, y: 3),
          Block(name: 'B', width: 1, height: 1, x: 3, y: 2),
        ];
        final field = Field(blocks, 0);

        expect(Field.isSolved(field), true);
      });

      test('returns false for empty field', () {
        final field = Field([], 0);

        expect(Field.isSolved(field), false);
      });
    });

    group('equality', () {
      test('fields with same blocks are equal', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field1 = Field(blocks, 0);
        final field2 = Field(blocks, 0);

        expect(field1, field2);
      });

      test('fields with equal blocks in same order are equal', () {
        final blocks1 = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 1, y: 1),
        ];
        final blocks2 = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 1, y: 1),
        ];
        final field1 = Field(blocks1, 0);
        final field2 = Field(blocks2, 0);

        expect(field1, field2);
      });

      test('fields with different block order are equal', () {
        final blocks1 = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 1, y: 1),
        ];
        final blocks2 = [
          Block(name: 'B', width: 1, height: 1, x: 1, y: 1),
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field1 = Field(blocks1, 0);
        final field2 = Field(blocks2, 0);

        expect(field1, field2);
      });

      test('fields with different number of blocks are not equal', () {
        final field1 = Field([
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ], 0);
        final field2 = Field([
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 1, y: 1),
        ], 0);

        expect(field1, isNot(field2));
      });

      test('identical field is equal to itself', () {
        final field = Field([
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ], 0);

        expect(field, field);
      });

      test('empty fields are equal', () {
        final field1 = Field([], 0);
        final field2 = Field([], 0);

        expect(field1, field2);
      });

      test('field is not equal to other types', () {
        final field = Field([], 0);

        expect(field, isNot([]));
        expect(field, isNot('field'));
        expect(field, isNot(null));
      });
    });

    group('integration tests', () {
      test('moving block to new position and checking occupancy', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.getBlockAtPosition(0, 0), 0);
        expect(field.getBlockAtPosition(1, 0), null);

        final newField = field.moveBlock(0, Direction(1, 0));

        expect(newField.getBlockAtPosition(0, 0), null);
        expect(newField.getBlockAtPosition(1, 0), 0);
      });

      test('complex scenario with multiple blocks and movement', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 2, height: 1, x: 1, y: 2),
          Block(name: 'F', width: 1, height: 1, x: 2, y: 4),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(0, 1)), true);
        expect(field.canMoveBlock(1, Direction(0, 1)), true);
        expect(field.canMoveBlock(2, Direction(0, -1)), true);

        final field2 = field.moveBlock(0, Direction(0, 1));
        expect(field2.getBlockAtPosition(0, 1), 0);
        expect(field2.getBlockAtPosition(0, 0), null);

        expect(Field.isSolved(field), false);

        final field3 = field2.moveBlock(2, Direction(-1, -1));
        expect(field3.blocks[2].x, 1);
        expect(field3.blocks[2].y, 3);
      });

      test('scenario where blocks prevent each other from moving', () {
        final blocks = [
          Block(name: 'A', width: 1, height: 1, x: 0, y: 0),
          Block(name: 'B', width: 1, height: 1, x: 1, y: 0),
          Block(name: 'C', width: 1, height: 1, x: 2, y: 0),
        ];
        final field = Field(blocks, 0);

        expect(field.canMoveBlock(0, Direction(1, 0)), false);
        expect(field.canMoveBlock(1, Direction(1, 0)), false);
        expect(field.canMoveBlock(2, Direction(1, 0)), true);

        expect(field.canMoveBlock(0, Direction(0, 1)), true);
        expect(field.canMoveBlock(1, Direction(0, 1)), true);
        expect(field.canMoveBlock(2, Direction(0, 1)), true);
      });
    });
  });
}
