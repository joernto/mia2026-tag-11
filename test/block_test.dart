import 'package:test/test.dart';

import 'package:tag11/block.dart';
import 'package:tag11/direction.dart';

void main() {
  group('Block', () {
    test('creates a block with correct properties', () {
      final block = Block(
        name: 'A',
        width: 2,
        height: 1,
        x: 0,
        y: 0,
      );

      expect(block.name, 'A');
      expect(block.width, 2);
      expect(block.height, 1);
      expect(block.x, 0);
      expect(block.y, 0);
    });

    group('isTarget', () {
      test('returns true when name is F', () {
        final block = Block(name: 'F', width: 1, height: 1, x: 0, y: 0);
        expect(block.isTarget, true);
      });

      test('returns false when name is not F', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        expect(block.isTarget, false);
      });

      test('returns false for empty string', () {
        final block = Block(name: '', width: 1, height: 1, x: 0, y: 0);
        expect(block.isTarget, false);
      });
    });

    group('canMove', () {
      test('returns true when moving left from non-boundary position', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 1, y: 0);
        final direction = Direction(-1, 0);
        expect(block.canMove(direction), true);
      });

      test('returns false when moving left from x=0', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final direction = Direction(-1, 0);
        expect(block.canMove(direction), false);
      });

      test('returns true when moving right from valid position', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        // Field width is 4, so x + width - 1 + dx must be < 4
        // x=0, width=1: 0 + 1 - 1 + 1 = 1 < 4 ✓
        final direction = Direction(1, 0);
        expect(block.canMove(direction), true);
      });

      test('returns false when moving right beyond field width', () {
        final block = Block(name: 'A', width: 2, height: 1, x: 2, y: 0);
        // x=2, width=2: 2 + 2 - 1 + 1 = 4, which is NOT < 4
        final direction = Direction(1, 0);
        expect(block.canMove(direction), false);
      });

      test('returns true when moving up from non-boundary position', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 1);
        final direction = Direction(0, -1);
        expect(block.canMove(direction), true);
      });

      test('returns false when moving up from y=0', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final direction = Direction(0, -1);
        expect(block.canMove(direction), false);
      });

      test('returns true when moving down from valid position', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        // Field height is 5, so y + height - 1 + dy must be < 5
        // y=0, height=1: 0 + 1 - 1 + 1 = 1 < 5 ✓
        final direction = Direction(0, 1);
        expect(block.canMove(direction), true);
      });

      test('returns false when moving down beyond field height', () {
        final block = Block(name: 'A', width: 1, height: 2, x: 0, y: 3);
        // y=3, height=2: 3 + 2 - 1 + 1 = 5, which is NOT < 5
        final direction = Direction(0, 1);
        expect(block.canMove(direction), false);
      });

      test('returns true for multi-cell block moving within bounds', () {
        final block = Block(name: 'A', width: 2, height: 2, x: 1, y: 1);
        final direction = Direction(1, 1);
        expect(block.canMove(direction), true);
      });

      test('returns false for multi-cell block moving beyond bounds', () {
        final block = Block(name: 'A', width: 2, height: 2, x: 2, y: 3);
        final direction = Direction(1, 1);
        expect(block.canMove(direction), false);
      });
    });

    group('copyWith', () {
      test('creates a copy with changed name', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final copied = block.copyWith(name: 'B');

        expect(copied.name, 'B');
        expect(copied.width, 1);
        expect(copied.height, 1);
        expect(copied.x, 0);
        expect(copied.y, 0);
      });

      test('creates a copy with changed width', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final copied = block.copyWith(width: 2);

        expect(copied.name, 'A');
        expect(copied.width, 2);
        expect(copied.height, 1);
        expect(copied.x, 0);
        expect(copied.y, 0);
      });

      test('creates a copy with changed height', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final copied = block.copyWith(height: 3);

        expect(copied.name, 'A');
        expect(copied.width, 1);
        expect(copied.height, 3);
        expect(copied.x, 0);
        expect(copied.y, 0);
      });

      test('creates a copy with changed x', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final copied = block.copyWith(x: 2);

        expect(copied.name, 'A');
        expect(copied.width, 1);
        expect(copied.height, 1);
        expect(copied.x, 2);
        expect(copied.y, 0);
      });

      test('creates a copy with changed y', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final copied = block.copyWith(y: 3);

        expect(copied.name, 'A');
        expect(copied.width, 1);
        expect(copied.height, 1);
        expect(copied.x, 0);
        expect(copied.y, 3);
      });

      test('creates a copy with multiple changes', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final copied = block.copyWith(name: 'F', width: 2, height: 2, x: 1, y: 2);

        expect(copied.name, 'F');
        expect(copied.width, 2);
        expect(copied.height, 2);
        expect(copied.x, 1);
        expect(copied.y, 2);
      });

      test('creates a copy without any changes returns equivalent block', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final copied = block.copyWith();

        expect(copied.name, 'A');
        expect(copied.width, 1);
        expect(copied.height, 1);
        expect(copied.x, 0);
        expect(copied.y, 0);
      });
    });

    group('move', () {
      test('moves block left', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 2, y: 0);
        final direction = Direction(-1, 0);
        final moved = block.move(direction);

        expect(moved.x, 1);
        expect(moved.y, 0);
        expect(moved.name, 'A');
        expect(moved.width, 1);
        expect(moved.height, 1);
      });

      test('moves block right', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final direction = Direction(1, 0);
        final moved = block.move(direction);

        expect(moved.x, 1);
        expect(moved.y, 0);
      });

      test('moves block up', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 2);
        final direction = Direction(0, -1);
        final moved = block.move(direction);

        expect(moved.x, 0);
        expect(moved.y, 1);
      });

      test('moves block down', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final direction = Direction(0, 1);
        final moved = block.move(direction);

        expect(moved.x, 0);
        expect(moved.y, 1);
      });

      test('does not modify original block', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final direction = Direction(1, 0);
        block.move(direction);

        expect(block.x, 0);
        expect(block.y, 0);
      });
    });

    group('isSolved', () {
      test('returns true for target block at solved position', () {
        final block = Block(name: 'F', width: 1, height: 1, x: 1, y: 3);
        expect(block.isSolved, true);
      });

      test('returns false for target block at wrong position', () {
        final block = Block(name: 'F', width: 1, height: 1, x: 0, y: 0);
        expect(block.isSolved, false);
      });

      test('returns false for non-target block at solved position', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 1, y: 3);
        expect(block.isSolved, false);
      });

      test('returns false for non-target block at wrong position', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        expect(block.isSolved, false);
      });

      test('returns false when only x matches', () {
        final block = Block(name: 'F', width: 1, height: 1, x: 1, y: 0);
        expect(block.isSolved, false);
      });

      test('returns false when only y matches', () {
        final block = Block(name: 'F', width: 1, height: 1, x: 0, y: 3);
        expect(block.isSolved, false);
      });
    });

    group('equality', () {
      test('blocks with same dimensions and position are equal', () {
        final block1 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final block2 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        expect(block1, block2);
      });

      test('blocks with same dimensions and position but different names are equal', () {
        final block1 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final block2 = Block(name: 'B', width: 1, height: 1, x: 0, y: 0);
        expect(block1, block2);
      });

      test('blocks with different width are not equal', () {
        final block1 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final block2 = Block(name: 'A', width: 2, height: 1, x: 0, y: 0);
        expect(block1, isNot(block2));
      });

      test('blocks with different height are not equal', () {
        final block1 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final block2 = Block(name: 'A', width: 1, height: 2, x: 0, y: 0);
        expect(block1, isNot(block2));
      });

      test('blocks with different x are not equal', () {
        final block1 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final block2 = Block(name: 'A', width: 1, height: 1, x: 1, y: 0);
        expect(block1, isNot(block2));
      });

      test('blocks with different y are not equal', () {
        final block1 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final block2 = Block(name: 'A', width: 1, height: 1, x: 0, y: 1);
        expect(block1, isNot(block2));
      });

      test('identical block is equal to itself', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        expect(block, block);
      });

      test('block is not equal to other types', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        expect(block, isNot('A'));
        expect(block, isNot(1));
        expect(block, isNot(null));
      });
    });

    group('hashCode', () {
      test('blocks with same dimensions and position have same hash code', () {
        final block1 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final block2 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        expect(block1.hashCode, block2.hashCode);
      });

      test('blocks with same dimensions but different names have same hash code', () {
        final block1 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final block2 = Block(name: 'B', width: 1, height: 1, x: 0, y: 0);
        expect(block1.hashCode, block2.hashCode);
      });

      test('blocks with different dimensions have different hash codes (usually)', () {
        final block1 = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final block2 = Block(name: 'A', width: 2, height: 1, x: 0, y: 0);
        expect(block1.hashCode, isNot(block2.hashCode));
      });

      test('hash code is consistent', () {
        final block = Block(name: 'A', width: 1, height: 1, x: 0, y: 0);
        final hash1 = block.hashCode;
        final hash2 = block.hashCode;
        expect(hash1, hash2);
      });
    });

    group('multi-cell blocks', () {
      test('2x2 block at origin can move right', () {
        final block = Block(name: 'A', width: 2, height: 2, x: 0, y: 0);
        expect(block.canMove(Direction(1, 0)), true);
      });

      test('2x2 block at right edge cannot move right', () {
        final block = Block(name: 'A', width: 2, height: 2, x: 2, y: 0);
        expect(block.canMove(Direction(1, 0)), false);
      });

      test('3x2 block movement', () {
        final block = Block(name: 'A', width: 3, height: 2, x: 0, y: 0);
        expect(block.canMove(Direction(1, 0)), true);
        expect(block.canMove(Direction(1, 1)), true);
      });

      test('move returns new multi-cell block', () {
        final block = Block(name: 'A', width: 2, height: 2, x: 0, y: 0);
        final moved = block.move(Direction(1, 1));
        expect(moved.width, 2);
        expect(moved.height, 2);
        expect(moved.x, 1);
        expect(moved.y, 1);
      });
    });
  });
}
