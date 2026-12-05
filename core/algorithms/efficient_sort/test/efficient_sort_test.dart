import 'package:efficient_sort/efficient_sort.dart';
import 'package:test/test.dart';

typedef Sorter = List<int>? Function(List<int>? arr);

// Fixtures: one named record per row of the spec's test-case table. Rows with
// several pairs keep them together as a single case.
typedef SortCase = ({
  String name,
  List<List<int>> standardInput,
  List<List<int>> standardOutput,
});

const List<SortCase> sortCases = [
  (
    name: 'unordered sequence',
    standardInput: [
      [12, 11, 13, 5, 6, 7],
    ],
    standardOutput: [
      [5, 6, 7, 11, 12, 13],
    ],
  ),
  (
    name: 'sequence with duplicates',
    standardInput: [
      [4, 10, 3, 5, 1, 4],
    ],
    standardOutput: [
      [1, 3, 4, 4, 5, 10],
    ],
  ),
  (
    name: 'all equal',
    standardInput: [
      [5, 5, 5],
    ],
    standardOutput: [
      [5, 5, 5],
    ],
  ),
  (
    name: 'ascending',
    standardInput: [
      [1, 2, 3, 4, 5],
    ],
    standardOutput: [
      [1, 2, 3, 4, 5],
    ],
  ),
  (
    name: 'reverse-ordered sequence',
    standardInput: [
      [9, 8, 7, 6, 5, 4],
    ],
    standardOutput: [
      [4, 5, 6, 7, 8, 9],
    ],
  ),
  (
    name: 'odd and even sized sequences',
    standardInput: [
      [3, 1, 2],
      [4, 2, 1, 3],
    ],
    standardOutput: [
      [1, 2, 3],
      [1, 2, 3, 4],
    ],
  ),
  (
    name: 'sequence with negatives',
    standardInput: [
      [0, -5, 7, -2, 3],
    ],
    standardOutput: [
      [-5, -2, 0, 3, 7],
    ],
  ),
  (
    name: 'two elements',
    standardInput: [
      [2, 1],
      [1, 2],
      [1, 1],
    ],
    standardOutput: [
      [1, 2],
      [1, 2],
      [1, 1],
    ],
  ),
  (
    name: 'repeated negatives',
    standardInput: [
      [-1, 0, -1],
    ],
    standardOutput: [
      [-1, -1, 0],
    ],
  ),
  (
    name: 'single element and empty',
    standardInput: [
      [1],
      [],
    ],
    standardOutput: [
      [1],
      [],
    ],
  ),
];

const List<List<int>> presentNonAbsentInputs = [
  [],
  [0],
  [-1],
];

const List<int> heapOddInput = [12, 11, 13, 5, 6, 7, 1];
const List<int> heapEvenInput = [4, 10, 3, 5, 1, 4];

const List<List<int>> treeReferenceInputs = [
  [1, 2],
  [3, 2, 1],
  [3, 1, 2],
  [1, 2, 3, 4, 5, 6, 7],
  [7, 6, 5, 4, 3, 2, 1],
  [2, 2, 1, 3, 2],
];

// Quick/heap mutate and return the argument; merge/red-black preserve it.
const Map<String, bool> inPlaceByAlgorithm = {
  'quickSort': true,
  'mergeSort': false,
  'heapSort': true,
  'redBlackTreeSort': false,
};

final Map<String, Sorter> sorters = {
  'quickSort': EfficientSort.quickSort,
  'mergeSort': EfficientSort.mergeSort,
  'heapSort': EfficientSort.heapSort,
  'redBlackTreeSort': EfficientSort.redBlackTreeSort,
};

List<int> sortedCopy(List<int> values) => List<int>.of(values)..sort();

bool isMaxHeap(List<int> arr, int size) {
  for (int i = 0; i < size; i++) {
    final int left = 2 * i + 1;
    final int right = 2 * i + 2;
    if (left < size && arr[i] < arr[left]) return false;
    if (right < size && arr[i] < arr[right]) return false;
  }
  return true;
}

// Heap property on the first `active` slots, sorted suffix, prefix <= suffix.
void expectHeapStep(List<int> arr, int active, String step) {
  expect(
    isMaxHeap(arr, active),
    isTrue,
    reason: '$step should keep parent >= children in the active prefix',
  );
  final List<int> suffix = arr.sublist(active);
  expect(
    suffix,
    sortedCopy(suffix),
    reason: '$step should keep the suffix sorted',
  );
  if (active > 0 && suffix.isNotEmpty) {
    final int prefixMax = arr
        .sublist(0, active)
        .reduce((a, b) => a > b ? a : b);
    expect(
      prefixMax <= suffix.first,
      isTrue,
      reason: '$step should keep prefix values <= suffix values',
    );
  }
}

class TreeStats {
  TreeStats(this.blackHeight, this.countSum);
  final int blackHeight;
  final int countSum;
}

// Independent invariant check reading only the contract's inspectors.
TreeStats checkNode(RedBlackNode? node, int? low, int? high, String step) {
  if (node == null) return TreeStats(1, 0);
  expect(node.count > 0, isTrue, reason: '$step should keep positive counts');
  if (low != null) {
    expect(node.key > low, isTrue, reason: '$step should respect lower bound');
  }
  if (high != null) {
    expect(node.key < high, isTrue, reason: '$step should respect upper bound');
  }
  if (node.isRed) {
    expect(
      node.left?.isRed ?? false,
      isFalse,
      reason: '$step should have no red-red link (left)',
    );
  }
  expect(
    node.right?.isRed ?? false,
    isFalse,
    reason: '$step should have no right-leaning red link (LLRB)',
  );
  final TreeStats left = checkNode(node.left, low, node.key, step);
  final TreeStats right = checkNode(node.right, node.key, high, step);
  expect(
    left.blackHeight,
    right.blackHeight,
    reason: '$step should have equal black height on both sides',
  );
  return TreeStats(
    left.blackHeight + (node.isRed ? 0 : 1),
    left.countSum + right.countSum + node.count,
  );
}

void suiteEfficientSortTests() {
  group('EfficientSort sorting and ownership', () {
    sorters.forEach((algorithm, sort) {
      group(algorithm, () {
        for (final SortCase c in sortCases) {
          test(c.name, () {
            for (int i = 0; i < c.standardInput.length; i++) {
              final List<int> input = List<int>.of(c.standardInput[i]);
              final List<int> original = List<int>.of(input);
              final List<int>? output = sort(input);
              final String subject = '$algorithm on ${c.name} #$i';
              expect(
                output,
                c.standardOutput[i],
                reason: '$subject should return the sorted sequence',
              );
              expect(
                output?.length,
                original.length,
                reason: '$subject should keep the length',
              );
              if (inPlaceByAlgorithm[algorithm]!) {
                expect(
                  identical(output, input),
                  isTrue,
                  reason: '$subject should keep the container identity',
                );
                expect(
                  input,
                  c.standardOutput[i],
                  reason: '$subject should leave the argument sorted',
                );
              } else {
                expect(
                  output,
                  isNotNull,
                  reason: '$subject should return a present sequence',
                );
                expect(
                  identical(output, input),
                  isFalse,
                  reason: '$subject should return a different container',
                );
                expect(
                  input,
                  original,
                  reason: '$subject should not alter its input',
                );
                // Independencia real del respaldo: mutar la salida no debe
                // tocar la entrada, no basta con que no sea identica.
                if (output!.isNotEmpty) {
                  output[0] = 99;
                  expect(
                    input,
                    original,
                    reason:
                        '$subject should keep its output independent from its '
                        'input',
                  );
                }
              }
            }
          });
        }

        test('absent input', () {
          expect(
            sort(null),
            isNull,
            reason: '$algorithm should return absent for absent input',
          );
          for (final List<int> present in presentNonAbsentInputs) {
            final List<int>? output = sort(List<int>.of(present));
            expect(
              output,
              isNotNull,
              reason: '$algorithm should keep $present distinct from absent',
            );
            expect(
              output,
              present,
              reason: '$algorithm should return $present unchanged',
            );
          }
        });
      });
    });
  });

  group('EfficientSort heap inspection', () {
    for (final List<int> fixture in [heapOddInput, heapEvenInput]) {
      final String size = fixture.length.isOdd ? 'odd' : 'even';
      test('heapBuild and extraction steps ($size size)', () {
        final List<int> arr = List<int>.of(fixture);
        final List<int>? built = EfficientSort.heapBuild(arr);
        expect(built, isNotNull, reason: 'heapBuild should return the heap');
        expect(
          identical(built, arr),
          isTrue,
          reason: 'heapBuild should mutate and return the same container',
        );
        final List<int> heap = built ?? <int>[];
        expect(
          sortedCopy(heap),
          sortedCopy(fixture),
          reason: 'heapBuild should keep length and multiset',
        );
        expectHeapStep(heap, heap.length, 'heapBuild ($size)');
        for (int active = heap.length; active > 1; active--) {
          final int top = heap[0];
          heap[0] = heap[active - 1];
          heap[active - 1] = top;
          EfficientSort.siftDown(heap, active - 1, 0);
          expectHeapStep(heap, active - 1, 'extraction to $active ($size)');
        }
        expect(
          heap,
          sortedCopy(fixture),
          reason: 'extracting every root should leave the sequence sorted',
        );
      });
    }

    test('heapBuild absent input', () {
      expect(
        EfficientSort.heapBuild(null),
        isNull,
        reason: 'heapBuild should return absent for absent input',
      );
    });

    test('heapBuild on empty and singleton', () {
      expect(
        EfficientSort.heapBuild(<int>[]),
        isEmpty,
        reason: 'heapBuild should accept an empty list and keep it empty',
      );
      expect(
        EfficientSort.heapBuild([1]),
        [1],
        reason: 'heapBuild should accept a singleton and leave it unchanged',
      );
    });

    test('siftDown invalid arguments', () {
      final List<int> arr = [1, 2, 3];
      const List<List<int>> invalidSizeRoot = [
        [4, 0],
        [-1, 0],
        [3, -1],
        [3, 3],
        [2, 2],
        [0, 0],
      ];
      for (final List<int> args in invalidSizeRoot) {
        expect(
          EfficientSort.siftDown(arr, args[0], args[1]),
          isNull,
          reason:
              'siftDown n=${args[0]} root=${args[1]} should return absent '
              'for invalid arguments',
        );
        expect(
          arr,
          [1, 2, 3],
          reason:
              'siftDown n=${args[0]} root=${args[1]} should not mutate '
              'on invalid arguments',
        );
      }
      expect(
        EfficientSort.siftDown(null, 0, 0),
        isNull,
        reason: 'siftDown should return absent for absent input',
      );
    });
  });

  group('EfficientSort red-black tree inspection', () {
    test('empty tree', () {
      final RedBlackTree tree = EfficientSort.rbEmpty();
      expect(
        EfficientSort.rbRoot(tree),
        isNull,
        reason: 'an empty tree should have an absent root',
      );
      expect(
        EfficientSort.rbToSequence(tree),
        isEmpty,
        reason: 'an empty tree should emit an empty sequence',
      );
    });

    for (final List<int> inputs in treeReferenceInputs) {
      test('invariants after each insertion of $inputs', () {
        final RedBlackTree tree = EfficientSort.rbEmpty();
        for (int i = 0; i < inputs.length; i++) {
          EfficientSort.rbInsert(tree, inputs[i]);
          final String step = 'insert ${inputs[i]} (#${i + 1}) of $inputs';
          final RedBlackNode? root = EfficientSort.rbRoot(tree);
          expect(root, isNotNull, reason: '$step should leave a root');
          expect(
            root?.isRed,
            isFalse,
            reason: '$step should have a black root',
          );
          final TreeStats stats = checkNode(root, null, null, step);
          expect(
            stats.countSum,
            i + 1,
            reason: '$step should have counts summing to the insertions',
          );
          expect(
            EfficientSort.rbToSequence(tree),
            sortedCopy(inputs.sublist(0, i + 1)),
            reason: '$step should emit the inserted values in order',
          );
        }
      });
    }
  });
}

void main() => suiteEfficientSortTests();
