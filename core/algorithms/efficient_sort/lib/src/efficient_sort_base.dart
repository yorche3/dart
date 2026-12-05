/// Implementación del módulo `efficient_sort`.
///
/// El contrato se declara en el paso `contract_stub` (4b) y la implementación
/// en el paso 5.
library;

final class EfficientSort {
  static List<int>? quickSort(List<int>? arr) => null;

  static List<int>? mergeSort(List<int>? arr) => null;

  static List<int>? heapSort(List<int>? arr) => null;

  static List<int>? redBlackTreeSort(List<int>? arr) => null;

  /// Builds a heap in [arr]; returns null if the sequence is absent.
  static List<int>? heapBuild(List<int>? arr) => null;

  /// Restores a heap at [root]; requires 0 <= root < n <= arr.length.
  /// Invalid arguments return null without mutation.
  static List<int>? siftDown(List<int>? arr, int n, int root) => null;

  static RedBlackTree rbEmpty() => RedBlackTree();

  static void rbInsert(RedBlackTree tree, int value) {}

  static List<int> rbToSequence(RedBlackTree tree) => [];

  static RedBlackNode? rbRoot(RedBlackTree tree) => null;
}

final class RedBlackTree {}

final class RedBlackNode {
  RedBlackNode(
    this.key, {
    this.count = 1,
    this.isRed = true,
    this.left,
    this.right,
  });

  final int key;
  final int count;
  final bool isRed;
  final RedBlackNode? left;
  final RedBlackNode? right;
}
