/// Implementación del módulo `efficient_sort`.
///
/// El contrato se declara en el paso `contract_stub` (4b) y la implementación
/// en el paso 5.
library;

final class EfficientSort {
  static int _partition(List<int> arr, int low, int high) {
    final int pivot = arr[low + (high - low) ~/ 2];
    int i = low;
    int j = high;
    // Topes i < high y j > low del pseudocodigo: la frontera devuelta cumple
    // low <= j < high y ninguno de los dos indices se sale.
    while (true) {
      while (i < high && arr[i] < pivot) {
        i++;
      }
      while (j > low && arr[j] > pivot) {
        j--;
      }
      if (i >= j) return j;
      final temp = arr[i];
      arr[i] = arr[j];
      arr[j] = temp;
      i++;
      j--;
    }
  }

  static void _quickHelp(List<int> arr, int low, int high) {
    while (low < high) {
      final int p = _partition(arr, low, high);
      if (p - low < high - p - 1) {
        _quickHelp(arr, low, p);
        low = p + 1;
      } else {
        _quickHelp(arr, p + 1, high);
        high = p;
      }
    }
  }

  /// Ordena [arr] en el sitio (Hoare con pivote central) y devuelve el mismo
  /// contenedor. `null` es ausencia; una lista vacia es presencia y se
  /// devuelve ordenada.
  static List<int>? quickSort(List<int>? arr) {
    if (arr == null) return null;
    if (arr.length > 1) _quickHelp(arr, 0, arr.length - 1);
    return arr;
  }

  static void _mergeRuns(
    List<int> arr,
    List<int> buf,
    int low,
    int mid,
    int high,
  ) {
    int i = low;
    int j = mid + 1;
    int k = low;
    while (i <= mid && j <= high) {
      if (arr[i] <= arr[j]) {
        buf[k++] = arr[i++];
      } else {
        buf[k++] = arr[j++];
      }
    }
    while (i <= mid) {
      buf[k++] = arr[i++];
    }
    while (j <= high) {
      buf[k++] = arr[j++];
    }
    for (int l = low; l <= high; l++) {
      arr[l] = buf[l];
    }
  }

  static void _mergeHelp(List<int> arr, List<int> buf, int low, int high) {
    if (low >= high) return;
    final int mid = low + (high - low) ~/ 2;
    _mergeHelp(arr, buf, low, mid);
    _mergeHelp(arr, buf, mid + 1, high);
    _mergeRuns(arr, buf, low, mid, high);
  }

  /// Devuelve una lista nueva con las claves de [arr] ordenadas; la entrada no
  /// se modifica. `null` es ausencia y devuelve `null`.
  static List<int>? mergeSort(List<int>? arr) {
    if (arr == null) return null;
    // copy_sequence: el resultado es otro contenedor y la entrada no se toca.
    final List<int> result = List<int>.of(arr);
    if (result.length > 1) {
      final List<int> buf = List<int>.filled(result.length, 0);
      _mergeHelp(result, buf, 0, result.length - 1);
    }
    return result;
  }

  static void _siftDown(List<int> arr, int n, int root) {
    int cur = root;
    while (true) {
      final int left = 2 * cur + 1;
      if (left >= n) return;
      int largest = left;
      final int right = 2 * cur + 2;
      if (right < n && arr[right] > arr[largest]) largest = right;
      if (arr[cur] >= arr[largest]) return;
      final int temp = arr[cur];
      arr[cur] = arr[largest];
      arr[largest] = temp;
      cur = largest;
    }
  }

  static void _heapBuild(List<int> arr, int n) {
    if (n <= 1) return;
    for (int i = n ~/ 2 - 1; i >= 0; i--) {
      _siftDown(arr, n, i);
    }
  }

  /// Restaura la propiedad de max-heap en las [n] primeras posiciones desde
  /// [root]. Devuelve `null` sin mutar si [arr] es ausencia, `n < 0`,
  /// `n > arr.length`, `root < 0` o `root >= n`.
  static List<int>? siftDown(List<int>? arr, int n, int root) {
    if (arr == null) return null;
    if (n < 0 || n > arr.length) return null;
    if (root < 0 || root >= n) return null;
    _siftDown(arr, n, root);
    return arr;
  }

  /// Construye un max-heap en [arr] y devuelve el mismo contenedor; una lista
  /// de longitud <= 1 ya es un heap valido y no cambia. `null` es ausencia.
  static List<int>? heapBuild(List<int>? arr) {
    if (arr == null) return null;
    _heapBuild(arr, arr.length);
    return arr;
  }

  /// Ordena [arr] en el sitio con el max-heap y devuelve el mismo contenedor.
  static List<int>? heapSort(List<int>? arr) {
    if (arr == null) return null;
    final int n = arr.length;
    if (n <= 1) return arr;
    _heapBuild(arr, n);
    for (int i = n - 1; i > 0; i--) {
      final int temp = arr[0];
      arr[0] = arr[i];
      arr[i] = temp;
      _siftDown(arr, i, 0);
    }
    return arr;
  }

  static RedBlackTree rbEmpty() => RedBlackTree();

  static RedBlackNode? rbRoot(RedBlackTree tree) => tree.root;

  static bool _isRed(RedBlackNode? node) => node?.isRed ?? false;

  static RedBlackNode _rotateLeft(RedBlackNode node) {
    final RedBlackNode x = node.right!;
    return RedBlackNode(
      x.key,
      count: x.count,
      isRed: node.isRed,
      left: RedBlackNode(
        node.key,
        count: node.count,
        isRed: true,
        left: node.left,
        right: x.left,
      ),
      right: x.right,
    );
  }

  static RedBlackNode _rotateRight(RedBlackNode node) {
    final RedBlackNode x = node.left!;
    return RedBlackNode(
      x.key,
      count: x.count,
      isRed: node.isRed,
      left: x.left,
      right: RedBlackNode(
        node.key,
        count: node.count,
        isRed: true,
        left: x.right,
        right: node.right,
      ),
    );
  }

  static RedBlackNode _flipColors(RedBlackNode node) {
    final RedBlackNode left = node.left!;
    final RedBlackNode right = node.right!;
    return RedBlackNode(
      node.key,
      count: node.count,
      isRed: !node.isRed,
      left: RedBlackNode(
        left.key,
        count: left.count,
        isRed: !left.isRed,
        left: left.left,
        right: left.right,
      ),
      right: RedBlackNode(
        right.key,
        count: right.count,
        isRed: !right.isRed,
        left: right.left,
        right: right.right,
      ),
    );
  }

  static RedBlackNode _llrbInsert(RedBlackNode? node, int value) {
    if (node == null) return RedBlackNode(value);
    if (value < node.key) {
      node = RedBlackNode(
        node.key,
        count: node.count,
        isRed: node.isRed,
        left: _llrbInsert(node.left, value),
        right: node.right,
      );
    } else if (value > node.key) {
      node = RedBlackNode(
        node.key,
        count: node.count,
        isRed: node.isRed,
        left: node.left,
        right: _llrbInsert(node.right, value),
      );
    } else {
      node = RedBlackNode(
        node.key,
        count: node.count + 1,
        isRed: node.isRed,
        left: node.left,
        right: node.right,
      );
    }
    if (_isRed(node.right) && !_isRed(node.left)) node = _rotateLeft(node);
    if (_isRed(node.left) && _isRed(node.left?.left)) node = _rotateRight(node);
    if (_isRed(node.left) && _isRed(node.right)) node = _flipColors(node);
    return node;
  }

  static void _appendInOrder(RedBlackNode? node, List<int> result) {
    if (node == null) return;
    _appendInOrder(node.left, result);
    for (int i = 0; i < node.count; i++) {
      result.add(node.key);
    }
    _appendInOrder(node.right, result);
  }

  /// Inserta [value] en [tree] mutando su raiz: los duplicados incrementan el
  /// `count` del nodo correspondiente y una insercion completa ennegrece la
  /// raiz. El arbol siempre esta presente, asi que la ausencia la expresa el
  /// tipo.
  static void rbInsert(RedBlackTree tree, int value) {
    tree.root = _llrbInsert(tree.root, value);
    final RedBlackNode? root = tree.root;
    if (root != null) {
      tree.root = RedBlackNode(
        root.key,
        count: root.count,
        isRed: false,
        left: root.left,
        right: root.right,
      );
    }
  }

  /// Emite in-order las claves de [tree] repitiendo cada una `count` veces.
  /// Un arbol vacio emite `[]`, distinto de la ausencia, que el tipo impide.
  static List<int> rbToSequence(RedBlackTree tree) {
    final List<int> result = [];
    _appendInOrder(tree.root, result);
    return result;
  }

  static List<int>? redBlackTreeSort(List<int>? arr) {
    if (arr == null) return null;
    final RedBlackTree tree = RedBlackTree();
    for (final int value in arr) {
      rbInsert(tree, value);
    }
    return rbToSequence(tree);
  }
}

final class RedBlackTree {
  RedBlackNode? root;
}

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
