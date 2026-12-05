# Efficient Sort — Dart

Implementación de la especificación [08_Efficient_Sort](https://yorche3.github.io/programming_languages/core/algorithms/08_Efficient_Sort/) en **Dart**, verificada con `dart analyze` y `dart test`.

**ES:** Paquete Dart con los cuatro algoritmos implementados a mano (`quickSort`, `mergeSort`, `heapSort` y `redBlackTreeSort`), el árbol rojo-negro LLRB 2-3 con contadores y una superficie mínima de prueba (Vía B) para inspeccionar las invariantes del max-heap plano y del árbol. Sin dependencias de ejecución; usa `package:test` para la suite.

**EN:** Dart package with all four algorithms hand-implemented (`quickSort`, `mergeSort`, `heapSort`, and `redBlackTreeSort`), the counted LLRB 2-3 red-black tree, and a minimal test surface (Path B) to inspect the flat max-heap and tree invariants. No runtime dependencies; the suite uses `package:test`.

---

## 📂 Archivos y estructura / Files & Structure

| Archivo / Directory | Propósito / Purpose |
|---|---|
| `lib/efficient_sort.dart` | Exporta la API pública del paquete / Exports the package's public API |
| `lib/src/efficient_sort_base.dart` | `EfficientSort` (cuatro ordenamientos y helpers de paso), más `RedBlackTree` y `RedBlackNode` / Four sorters and step helpers, plus `RedBlackTree` and `RedBlackNode` |
| `test/efficient_sort_test.dart` | Suite agrupada (`suiteEfficientSortTests`): ordenamiento y propiedad, inspección de heap e inspección del rojo-negro / Grouped suite: sorting and ownership, heap inspection, red-black inspection |
| `test/run_tests.dart` | Punto de entrada que invoca la suite / Entry point invoking the suite |
| `pubspec.yaml` | Manifiesto: SDK y dev-dependencies / Manifest: SDK and dev-dependencies |
| `analysis_options.yaml` | Lints (`package:lints/recommended.yaml`) / Lints |
| `.gitignore` | Excluye `.dart_tool/`, `pubspec.lock`, `build/` y `coverage/` / Ignores generated output |
| `CHANGELOG.md` | Historial de versiones del paquete / Package version history |

**Nota de desviación / Deviation note:**

**ES:** la especificación espera `src/efficient_sort.ext` junto a `test/`. Aquí el código vive en `lib/src/efficient_sort_base.dart` y se exporta desde `lib/efficient_sort.dart`, la convención de paquete de Dart (`dart create -t package`) que habilita `import 'package:efficient_sort/efficient_sort.dart'`. `test/efficient_sort_test.dart` y `test/run_tests.dart` sí existen, pero `run_tests.dart` no recibe el sufijo `_test.dart` y por eso `dart test` descubre solo la suite principal.

**EN:** the specification expects `src/efficient_sort.ext` next to `test/`. Here the code lives in `lib/src/efficient_sort_base.dart` and is exported from `lib/efficient_sort.dart`, the Dart package convention (`dart create -t package`) that enables `import 'package:efficient_sort/efficient_sort.dart'`. `test/efficient_sort_test.dart` and `test/run_tests.dart` do exist, but `run_tests.dart` does not carry the `_test.dart` suffix, so `dart test` discovers only the main suite.

## 🛠️ Enfoque y construcción / Approach & Build

**ES:** Proyecto creado con la plantilla de paquete de Dart y completado a mano; los cuatro algoritmos, sus comparaciones y los nodos del árbol son propios, sin delegar el ordenamiento ni el balance en bibliotecas.

**EN:** Project created with the Dart package template and completed by hand; the four algorithms, their comparisons, and the tree nodes are own code, with no library sorting or balancing.

```bash
dart create -t package efficient_sort
```

## 📄 Configuración clave / Key Configuration

- `pubspec.yaml`: `environment.sdk: ^3.12.2`; dev-dependencies `lints: ^6.0.0` y `test: ^1.25.6`; sin dependencias de ejecución / `environment.sdk: ^3.12.2`; dev-dependencies `lints: ^6.0.0` and `test: ^1.25.6`; no runtime dependencies.
- `analysis_options.yaml`: `include: package:lints/recommended.yaml`.
- Sin `example/`: el módulo no lo requiere la especificación / no `example/`: the specification does not require one.

## 🚀 Compilación y ejecución / Build & Run

```bash
dart pub get
dart analyze
dart test
dart run test/run_tests.dart
```

**Salida real / Actual output:**

```text
Analyzing efficient_sort...
No issues found!

00:00 +0: loading test/efficient_sort_test.dart
00:00 +48: test/efficient_sort_test.dart: EfficientSort heap inspection siftDown invalid arguments
00:00 +49: test/efficient_sort_test.dart: EfficientSort red-black tree inspection empty tree
00:00 +50: test/efficient_sort_test.dart: EfficientSort red-black tree inspection invariants after each insertion of [1, 2]
00:00 +51: test/efficient_sort_test.dart: EfficientSort red-black tree inspection invariants after each insertion of [3, 2, 1]
00:00 +52: test/efficient_sort_test.dart: EfficientSort red-black tree inspection invariants after each insertion of [3, 1, 2]
00:00 +53: test/efficient_sort_test.dart: EfficientSort red-black tree inspection invariants after each insertion of [1, 2, 3, 4, 5, 6, 7]
00:00 +54: test/efficient_sort_test.dart: EfficientSort red-black tree inspection invariants after each insertion of [7, 6, 5, 4, 3, 2, 1]
00:00 +55: test/efficient_sort_test.dart: EfficientSort red-black tree inspection invariants after each insertion of [2, 2, 1, 3, 2]
00:00 +56: All tests passed!

+56: All tests passed!    (dart run test/run_tests.dart, última línea / last line)
```

**ES:** `dart test` se ejecutó con `--reporter expanded --no-color`; se copian las líneas finales de la salida real sin editar. Datos del acta: [`docs/evidence/algorithms/efficient_sort/dart.md`](../../../../docs/evidence/algorithms/efficient_sort/dart.md).

**EN:** `dart test` ran with `--reporter expanded --no-color`; the final lines of the real output are copied unedited. Record data: [`docs/evidence/algorithms/efficient_sort/dart.md`](../../../../docs/evidence/algorithms/efficient_sort/dart.md).

## 🧠 Algoritmos y operaciones / Algorithms & Operations

| Operación / Operation | Entrada → salida / Input → output | Complejidad / Complexity | Notas / Notes |
|---|---|---|---|
| `EfficientSort.quickSort(arr)` | `List<int>? → List<int>?` | Tiempo $O(n \log n)$ promedio / average, $O(n^2)$ peor / worst · Pila $O(\log n)$ | Hoare con pivote central; in-place (misma instancia); recursa sobre la partición menor e itera sobre la mayor / Hoare middle pivot; in-place (same instance); recurses on the smaller partition and loops on the larger |
| `EfficientSort.mergeSort(arr)` | `List<int>? → List<int>?` | Tiempo $O(n \log n)$ todos los casos / all cases · Auxiliar $O(n)$ buffer + $O(\log n)$ pila | Estable (`<=`); copia `arr` una vez a `result` y reutiliza un único `buf` de tamaño $n$; no muta la entrada / Stable (`<=`); duplicates `arr` once into `result` and reuses a single size-$n$ `buf`; input untouched |
| `EfficientSort.heapSort(arr)` | `List<int>? → List<int>?` | Tiempo $O(n \log n)$ peor / worst · Auxiliar $O(1)$ | In-place sobre max-heap plano implícito; `heapBuild` en $O(n)$ y `siftDown` iterativo / In-place over an implicit flat max-heap; $O(n)$ `heapBuild` and iterative `siftDown` |
| `EfficientSort.redBlackTreeSort(arr)` | `List<int>? → List<int>?` | Tiempo $O(n \log(d + 1))$ inserción + $\Theta(n)$ emisión / insertion + emission · $O(d)$ nodos vivos + $O(n)$ salida | No muta `arr`; devuelve lista nueva; LLRB 2-3 con `count` por clave distinta $d$ / Preserves `arr`; returns a new list; LLRB 2-3 with per-key `count` for $d$ distinct keys |
| `EfficientSort.heapBuild(arr)` | `List<int>? → List<int>?` | Tiempo $O(n)$ · Auxiliar $O(1)$ | Superficie de prueba (Vía B): construye el max-heap in-place bottom-up y devuelve la misma lista / Test surface (Path B): builds the max-heap bottom-up in-place and returns the same list |
| `EfficientSort.siftDown(arr, n, root)` | `(List<int>?, int, int) → List<int>?` | Tiempo $O(\log n)$ · Auxiliar $O(1)$ | Superficie de prueba (Vía B): valida `0 <= root < n <= arr.length`; devuelve `null` sin mutar si es inválido / Test surface (Path B): validates bounds; returns `null` without mutating if invalid |
| `EfficientSort.rbEmpty` / `rbRoot` / `rbInsert` / `rbToSequence` | `() → RedBlackTree` / `(RedBlackTree) → RedBlackNode?` / `(RedBlackTree, int) → void` / `(RedBlackTree) → List<int>` | `rbEmpty`: $O(1)$ · `rbRoot`: $O(1)$ · `rbInsert`: $O(\log(d + 1))$ · `rbToSequence`: $\Theta(n)$ | Superficie de prueba (Vía B): `rbInsert` repara y pinta la raíz de negro; `rbToSequence` emite in-order con repeticiones / Test surface (Path B): `rbInsert` repairs and blackens the root; `rbToSequence` emits in-order with repetitions |

### Fundamento teórico y ejemplos razonados / Theoretical foundation & worked examples

#### 1. `quickSort` (Hoare con pivote central / Hoare with middle pivot)

- **ES:** **Idea:** separar antes de ordenar. `partition` toma `pivot = arr[low + (high - low) ~/ 2]` y mantiene `arr[low..i-1] <= pivot` y `arr[j+1..high] >= pivot`; `i` avanza mientras `arr[i] < pivot` (tope `i < high`) y `j` retrocede mientras `arr[j] > pivot` (tope `j > low`). Los pares mal ubicados se intercambian y ambos índices avanzan también en igualdad, así los duplicados no detienen el proceso. Al cruzarse (`i >= j`) devuelve `j`, una frontera con `low <= j < high`: todo `[low, j]` es `<=` todo `[j+1, high]`. **Terminación y coste:** los subproblemas son estrictamente menores; `_quickHelp` recursa solo sobre la partición menor e itera sobre la mayor, lo que acota la pila a $O(\log n)$ sin convertir el pivote central en mediana. Una partición cuesta $O(n)$; divisiones comparables dan $O(n \log n)$ promedio, y una parte de tamaño `n - 1` repetida deja $O(n^2)$ peor caso.
  - *Ejemplo (`[2, 3, 1]`):* `low = 0`, `high = 2`, `pivot = arr[1] = 3`. `i` se detiene en `1` (`3 < 3` es falso) y `j` en `2` (`1 > 3` es falso); se intercambian → `[2, 1, 3]`, `i = 2`, `j = 1`. Como `i >= j`, `partition` devuelve `1`. El lado derecho `[2, 2]` es de longitud 1 y el izquierdo `[0, 1]` (`[2, 1]`) se particiona con `pivot = 2`, intercambiando → `[1, 2, 3]`. La frontera no es la posición final del pivote: no hay fusión; basta con que lo izquierdo no supere a lo derecho.
- **EN:** **Idea:** separate before sorting. `partition` takes `pivot = arr[low + (high - low) ~/ 2]` and keeps `arr[low..i-1] <= pivot` and `arr[j+1..high] >= pivot`; `i` advances while `arr[i] < pivot` (bounded by `i < high`) and `j` retreats while `arr[j] > pivot` (bounded by `j > low`). Misplaced pairs are swapped and both indices advance even on equality, so duplicates cannot stall. On crossing (`i >= j`) it returns `j`, a boundary with `low <= j < high`: all of `[low, j]` is `<=` all of `[j+1, high]`. **Termination & cost:** subproblems shrink strictly; `_quickHelp` recurses only on the smaller partition and loops on the larger, bounding the stack to $O(\log n)$ without turning the middle pivot into a median. A partition costs $O(n)$; comparable splits give $O(n \log n)$ average, and a repeated size-`n - 1` part leaves $O(n^2)$ worst case.
  - *Example (`[2, 3, 1]`):* `low = 0`, `high = 2`, `pivot = arr[1] = 3`. `i` stops at `1` (`3 < 3` is false) and `j` at `2` (`1 > 3` is false); they swap → `[2, 1, 3]`, `i = 2`, `j = 1`. Since `i >= j`, `partition` returns `1`. Right side `[2, 2]` has length 1 and left side `[0, 1]` (`[2, 1]`) partitions with `pivot = 2`, swapping → `[1, 2, 3]`. The boundary is not the pivot's final position: there is no merge; it suffices that the left side never exceeds the right one.

#### 2. `mergeSort` (Top-down con buffer único / Top-down with a single buffer)

- **ES:** **Idea:** dividir por tamaño hasta piezas trivialmente ordenadas y unir mitades ordenadas. `mergeSort` copia `arr` una sola vez en `result`, reserva `buf` de tamaño $n$ y `_mergeHelp` divide `[low, high]` por `mid = low + (high - low) ~/ 2`. `_mergeRuns` mantiene que `buf[low..k-1]` está ordenado y contiene exactamente lo consumido de ambas mitades; elegir `arr[i] <= arr[j]` en empate conserva la estabilidad. **Terminación y coste:** cada intervalo se reduce a la mitad hasta `low >= high` en $\lceil \log_2 n \rceil$ niveles; cada nivel recorre $O(n)$ elementos, dando $O(n \log n)$ en todos los casos, $O(n)$ de buffer y $O(\log n)$ de pila. La entrada original no se toca; `result` es otro contenedor.
  - *Ejemplo (`[4, 1, 3, 2]`):* se ordenan `[4, 1]` → `[1, 4]` y `[3, 2]` → `[2, 3]` dentro de `result`, con `buf` reutilizado; la fusión final compara cabezas: `1 < 2`, `4 > 2`, `4 > 3` y queda `4`, escribiendo `[1, 2, 3, 4]` en `buf` y copiándolo a `result`. La copia con la que la suite comparó la entrada demuestra que `arr` no cambió.
- **EN:** **Idea:** split by size down to trivially sorted pieces and join sorted halves. `mergeSort` copies `arr` once into `result`, allocates a size-$n$ `buf`, and `_mergeHelp` splits `[low, high]` at `mid = low + (high - low) ~/ 2`. `_mergeRuns` keeps `buf[low..k-1]` sorted and holding exactly what was consumed from both halves; choosing `arr[i] <= arr[j]` on ties preserves stability. **Termination & cost:** each interval halves until `low >= high` in $\lceil \log_2 n \rceil$ levels; each level scans $O(n)$ items, giving $O(n \log n)$ in all cases, $O(n)$ buffer, and $O(\log n)$ stack. The original input is untouched; `result` is a different container.
  - *Example (`[4, 1, 3, 2]`):* `[4, 1]` → `[1, 4]` and `[3, 2]` → `[2, 3]` are sorted inside `result`, reusing `buf`; the final merge compares heads: `1 < 2`, `4 > 2`, `4 > 3`, leaving `4`, writing `[1, 2, 3, 4]` into `buf` and copying it to `result`. The copy the suite compared the input against proves `arr` did not change.

#### 3. `heapSort` (Max-heap plano implícito / Implicit flat max-heap)

- **ES:** **Idea:** un árbol binario completo implícito en la lista, donde cada padre es `>=` sus hijos (`2i + 1` y `2i + 2`); por transitividad `arr[0]` es el máximo activo. Los hermanos no tienen orden obligatorio. **Pasos e invariante:** `heapBuild` recorre de `n ~/ 2 - 1` hasta `0` aplicando `_siftDown`, de modo que los subárboles hijos ya son heaps; el coste es $O(n)$, no $n \log n$. Al ordenar, `heapSort` intercambia la raíz con el último activo y llama `_siftDown(arr, i, 0)`, manteniendo «prefijo heap, sufijo ordenado y todo valor del prefijo `<=` todo valor del sufijo». **Terminación y coste:** cada `_siftDown` desciende por el hijo mayor y se detiene en una hoja o cuando `arr[cur] >= arr[largest]`, a lo sumo $\lfloor \log_2 n \rfloor$ pasos; hay $O(n)$ extracciones, así que el tiempo es $O(n \log n)$ peor caso y el espacio auxiliar $O(1)$. No se usa in-order: el heap no ordena a los hermanos.
  - *Ejemplo (`[2, 1, 3]`):* `heapBuild` parte de `i = 0`, ve que el hijo derecho `3` supera al padre `2` y los intercambia → `[3, 1, 2]`. Primera extracción: `3` y `2` se intercambian → `[2, 1 | 3]`; `_siftDown(arr, 2, 0)` deja `2 >= 1`. Segunda: `2` y `1` → `[1 | 2, 3]`; el prefijo de un elemento ya es heap. In-order sobre `[3, 1, 2]` habría dado `1, 3, 2`, que no está ordenado.
- **EN:** **Idea:** an implicit complete binary tree in the list where every parent is `>=` its children (`2i + 1` and `2i + 2`); by transitivity `arr[0]` is the active maximum. Siblings have no required order. **Steps & invariant:** `heapBuild` walks from `n ~/ 2 - 1` down to `0` applying `_siftDown`, so child subtrees are already heaps; the cost is $O(n)$, not $n \log n$. When sorting, `heapSort` swaps the root with the last active item and calls `_siftDown(arr, i, 0)`, preserving "heap prefix, sorted suffix, every prefix value `<=` every suffix value". **Termination & cost:** each `_siftDown` descends through the larger child and stops at a leaf or when `arr[cur] >= arr[largest]`, at most $\lfloor \log_2 n \rfloor$ steps; there are $O(n)$ extractions, so time is $O(n \log n)$ worst case and auxiliary space $O(1)$. In-order is not used: the heap does not order siblings.
  - *Example (`[2, 1, 3]`):* `heapBuild` starts at `i = 0`, sees right child `3` exceeds parent `2`, and swaps them → `[3, 1, 2]`. First extraction: `3` and `2` swap → `[2, 1 | 3]`; `_siftDown(arr, 2, 0)` keeps `2 >= 1`. Second: `2` and `1` → `[1 | 2, 3]`; a one-element prefix is already a heap. In-order over `[3, 1, 2]` would yield `1, 3, 2`, which is not sorted.

#### 4. `redBlackTreeSort` (LLRB 2-3 con contador / Counted LLRB 2-3)

- **ES:** **Idea:** insertar cada entero en un ABB balanceado LLRB 2-3 que agrupa duplicados con `count` en el mismo `RedBlackNode` y emitir in-order. **Pasos e invariante:** `_llrbInsert` desciende por orden estricto (`<` izquierda, `>` derecha) o incrementa `count` si `value == node.key`. Al volver aplica las tres reparaciones en orden: rotación izquierda si el enlace derecho es rojo y el izquierdo no; rotación derecha si hay dos rojos izquierdos consecutivos; cambio de colores si ambos hijos son rojos. `rbInsert` pinta la raíz negra. Las rotaciones reconstruyen los nodos del camino y comparten los subárboles intactos, conservando orden ABB estricto, ausencia de enlaces rojos derechos, ausencia de rojo-rojo e igual altura negra. **Terminación y coste:** la altura está acotada por $2 \log_2(d + 1)$; insertar $n$ valores cuesta $O(n \log(d + 1))$, `rbToSequence` emite $\Theta(n)$ con `append` amortizado $O(1)$ y viven $O(d)$ nodos.
  - *Ejemplo (`[1, 2, 3, 2]`):* insertar `1` deja raíz negra `1`; insertar `2` crea un enlace derecho rojo y la rotación izquierda normaliza a raíz negra `2` con hijo izquierdo rojo `1`; insertar `3` añade un derecho rojo y el cambio de colores deja raíz negra `2` con hijos negros `1` y `3`; reinsertar `2` incrementa su `count` a `2` sin crear nodo. `rbToSequence` emite `[1, 2, 2, 3]`: orden y multiplicidad salen del recorrido, y la suite comprueba las invariantes tras **cada** inserción, no solo al final.
- **EN:** **Idea:** insert every integer into a balanced LLRB 2-3 BST that aggregates duplicates with `count` on the same `RedBlackNode`, then emit in-order. **Steps & invariant:** `_llrbInsert` descends by strict order (`<` left, `>` right) or increments `count` when `value == node.key`. On unwind it applies the three repairs in order: left rotation when the right link is red and the left is not; right rotation on two consecutive left reds; color flip when both children are red. `rbInsert` blackens the root. Rotations rebuild the path nodes and share intact subtrees, preserving strict BST order, no right-leaning red links, no consecutive reds, and equal black height. **Termination & cost:** height is bounded by $2 \log_2(d + 1)$; inserting $n$ values costs $O(n \log(d + 1))$, `rbToSequence` emits $\Theta(n)$ with amortized $O(1)$ appends, and $O(d)$ nodes are live.
  - *Example (`[1, 2, 3, 2]`):* inserting `1` yields black root `1`; inserting `2` adds a red right link and the left rotation normalizes to black root `2` with red left child `1`; inserting `3` adds a red right child and the color flip leaves black root `2` with black children `1` and `3`; reinserting `2` increments its `count` to `2` without a new node. `rbToSequence` emits `[1, 2, 2, 3]`: order and multiplicity come from the traversal, and the suite checks the invariants after **every** insertion, not just at the end.

## 🧩 Decisiones de diseño / Design decisions

| Decisión / Decision | Alternativa considerada / Alternative | Razón / Reason |
|---|---|---|
| Reconstruir `RedBlackNode` en cada rotación, cambio de color e inserción, con campos `final` | Mutar `left`/`right`/`isRed`/`count` in-place | La reparación devuelve explícitamente la nueva raíz del subárbol, los subárboles intactos se comparten y los inspectores del test son de solo lectura sin setters añadidos / Repair explicitly returns the new subtree root, intact subtrees are shared, and test inspectors stay read-only without added setters |
| `buf` único de tamaño $n$ en `mergeSort` | Crear sublistas en cada nivel recursivo | Una sola asignación $O(n)$ en lugar de $O(n \log n)$ acumuladas, conservando la recursión top-down y la estabilidad / One $O(n)$ allocation instead of $O(n \log n)$ cumulative ones, keeping top-down recursion and stability |
| Exponer la superficie mínima de prueba (`heapBuild`, `siftDown`, `rbEmpty`, `rbRoot`, `rbInsert`, `rbToSequence`, `RedBlackTree`, `RedBlackNode`) | Ocultar todo tras un booleano `is_valid` en `lib/` | La suite verifica las invariantes por sí misma tras cada paso; la especificación lo autoriza como Vía B y no añade API de dominio / The suite checks invariants itself after each step; the specification authorises this as Path B and it adds no domain API |
| Clase `EfficientSort` con métodos `static` | Funciones de nivel superior | Forma tomada de las bases Dart del lenguaje (`Numbers`, `DataStructuresBasics`), sin cambiar el contrato / Form taken from the language's Dart references, without changing the contract |
| Entrada/salida `List<int>?` | Envoltorio etiquetado `present`/`absent` | La nulabilidad sana de Dart distingue `null` de `[]`, `[0]` y `[-1]` sin envoltorios que la Fase 1 no introduce por estilo / Dart's sound null safety distinguishes `null` from `[]`, `[0]`, and `[-1]` without wrappers Phase 1 does not introduce by style |

## 🔀 Adaptaciones idiomáticas / Idiomatic adaptations

| Especificación / Specification | Adaptación / Adaptation | Justificación / Justification |
|---|---|---|
| `absent` como ausencia conceptual | `List<int>?` que devuelve `null` | Nulabilidad sana nativa: `null` no colisiona con `[]`, `[0]` ni `[-1]`, y no se introduce `Option`/`Maybe` por preferencia / Native sound nullability: `null` cannot collide with `[]`, `[0]`, or `[-1]`, and no `Option`/`Maybe` is introduced by preference |
| `merge_sort`: `left = merge_sort(slice(...))`; `return merge(left, right)` | Copia única `result` + `_mergeHelp` recursivo con un `buf` compartido y copia de vuelta del tramo fundido | Mismo resultado, estabilidad y $O(n \log n)$, sin asignar una secuencia por nivel; la entrada sigue sin mutarse / Same result, stability, and $O(n \log n)$ without per-level sequence allocation; input stays unmodified |
| `llrb_insert` mutando `node.left`/`node.right`/`node.color` | `_llrbInsert` devuelve un nodo reconstruido; `rbInsert` asigna `tree.root` | Nodos inmutables con raíz mutable en el árbol; conserva el mismo orden, contadores y reparaciones / Immutable nodes with a mutable root holder; same order, counts, and repairs |
| `sift_down(arr, n, root)` como procedimiento interno | `siftDown` público con validación `n < 0`, `n > arr.length`, `root < 0`, `root >= n` y retorno `null` sin mutar | Superficie de prueba de la Vía B; las llamadas inválidas devuelven ausencia en vez de ocultarse como éxito / Path B test surface; invalid calls return absence rather than hiding as success |
| `snake_case` (`quick_sort`, `rb_insert`) | `lowerCamelCase` (`quickSort`, `rbInsert`) | Convención de Dart (`Effective Dart`) / Dart naming convention |
| Layout `src/efficient_sort.ext` + `test/` | `lib/src/efficient_sort_base.dart` exportado por `lib/efficient_sort.dart`, con `test/efficient_sort_test.dart` y `test/run_tests.dart` | Convención de paquete de Dart que permite `import 'package:efficient_sort/...'`; `run_tests.dart` existe aunque no sea un archivo `_test.dart` / Dart package convention enabling the package import; `run_tests.dart` exists even though it is not a `_test.dart` file |

## 🚨 Indicadores de fallo / Failure indicators

| Operación / Operation | Situación de fallo / Failure situation | Indicador / Indicator | Ejemplo / Example |
|---|---|---|---|
| `quickSort`, `mergeSort`, `heapSort`, `redBlackTreeSort` | Entrada ausente / absent input | `null` | `EfficientSort.quickSort(null)` → `null` |
| `heapBuild` | Entrada ausente / absent input | `null` | `EfficientSort.heapBuild(null)` → `null` |
| `siftDown` | `n < 0`, `n > arr.length`, `root < 0` o `root >= n` | `null` (sin mutar / without mutating) | `EfficientSort.siftDown([1, 2, 3], 4, 0)` → `null` |
| `siftDown` | Entrada ausente / absent input | `null` | `EfficientSort.siftDown(null, 0, 0)` → `null` |
| `rbToSequence` / `rbRoot` | Árbol vacío / empty tree | `[]` presente / present; raíz `null` | `EfficientSort.rbToSequence(EfficientSort.rbEmpty())` → `[]` |
| Distinción `absent` frente a presente vacío, cero y negativo | `[]`, `[0]`, `[-1]` frente a `null` | Secuencia ordenada presente / present sorted sequence | `quickSort([])` → `[]`; `quickSort([0])` → `[0]` |
| `rbInsert`, `rbToSequence`, `rbEmpty` | Árbol ausente / absent tree | No representable / Not representable | El tipo `RedBlackTree` no admite `null`; la ausencia la expresa el tipo / the type rejects `null` |

## ✅ Cobertura de pruebas / Test coverage

**ES:** Organización real en `test/efficient_sort_test.dart` (`dart test`, 56 tests en total). Una única suite agregada con tres grupos lógicos y un runner:

- **`EfficientSort sorting and ownership`** — las cuatro variantes del mismo contrato (`quickSort`, `mergeSort`, `heapSort`, `redBlackTreeSort`) comparten los 10 casos de ordenamiento + 1 caso de ausencia (`absent input`): 11 tests × 4 = **44 tests**. Cada test aísla su fixture con `List<int>.of`, comprueba salida, longitud y —según `inPlaceByAlgorithm`— identidad del contenedor para quick/heap o independencia real de la copia para merge/rojo-negro (mutar la salida no toca la entrada).
- **`EfficientSort heap inspection`** — `heapBuild` + extracciones con `siftDown` sobre un tamaño impar (`[12, 11, 13, 5, 6, 7, 1]`) y uno par (`[4, 10, 3, 5, 1, 4]`): **2 tests**; más `heapBuild` ausente, vacía/singleton y argumentos inválidos de `siftDown`: **2 tests**.
- **`EfficientSort red-black tree inspection`** — árbol vacío y las seis secuencias de referencia con invariantes tras cada inserción: **7 tests**.

`test/run_tests.dart` invoca `suiteEfficientSortTests();` y propaga el fallo al proceso; `dart test` descubre la suite principal y `dart analyze` cubre ambos archivos.

**EN:** Actual organization in `test/efficient_sort_test.dart` (`dart test`, 56 tests total). A single aggregate suite with three logical groups and one runner:

- **`EfficientSort sorting and ownership`** — the four variants of the same contract (`quickSort`, `mergeSort`, `heapSort`, `redBlackTreeSort`) share the 10 sorting cases + 1 absence case (`absent input`): 11 tests × 4 = **44 tests**. Each test isolates its fixture with `List<int>.of` and checks output, length, and —via `inPlaceByAlgorithm`— container identity for quick/heap or real copy independence for merge/red-black (mutating the output leaves the input intact).
- **`EfficientSort heap inspection`** — `heapBuild` + `siftDown` extractions on one odd-size (`[12, 11, 13, 5, 6, 7, 1]`) and one even-size (`[4, 10, 3, 5, 1, 4]`) fixture: **2 tests**; plus absent `heapBuild`, empty/singleton, and `siftDown` invalid arguments: **2 tests**.
- **`EfficientSort red-black tree inspection`** — empty tree and the six reference sequences with invariants after every insertion: **7 tests**.

`test/run_tests.dart` calls `suiteEfficientSortTests();` and propagates failures to the process; `dart test` discovers the main suite and `dart analyze` covers both files.

| Caso de la especificación / Specification case | Cubierto / Covered | Prueba / Test | Notas / Notes |
|---|---|:--:|---|
| Secuencia desordenada `[12, 11, 13, 5, 6, 7]` | Sí / Yes | `test/efficient_sort_test.dart:16` (`unordered sequence`) | Los cuatro algoritmos; orden, longitud y propiedad / all four algorithms; order, length, ownership |
| Secuencia con duplicados `[4, 10, 3, 5, 1, 4]` | Sí / Yes | `:25` (`sequence with duplicates`) | Conserva multiplicidad / preserves multiplicity |
| Todos iguales `[5, 5, 5]` | Sí / Yes | `:34` (`all equal`) | Hoare avanza en igualdad; `count` del árbol / Hoare advances on ties; tree `count` |
| Ascendente `[1, 2, 3, 4, 5]` | Sí / Yes | `:43` (`ascending`) | Caso ya ordenado / already sorted |
| Ordenada inversamente `[9, 8, 7, 6, 5, 4]` | Sí / Yes | `:52` (`reverse-ordered sequence`) | Caso inverso / reverse case |
| Tamaño impar y par `[3, 1, 2]` y `[4, 2, 1, 3]` | Sí / Yes | `:61` (`odd and even sized sequences`) | Dos pares en un caso / two pairs in one case |
| Secuencia con negativos `[0, -5, 7, -2, 3]` | Sí / Yes | `:72` (`sequence with negatives`) | Orden entero con signo / signed integer order |
| Dos elementos `[2, 1]`, `[1, 2]`, `[1, 1]` | Sí / Yes | `:81` (`two elements`) | Tres pares en un caso / three pairs in one case |
| Negativos repetidos `[-1, 0, -1]` | Sí / Yes | `:94` (`repeated negatives`) | Duplicados negativos / repeated negatives |
| Un solo elemento y vacía `[1]` y `[]` | Sí / Yes | `:103` (`single element and empty`) | Incluye contenedor nuevo en merge/rojo-negro / includes new container in merge/red-black |
| Entrada ausente `absent` | Sí / Yes | `:291` (`absent input`) | `null` distinto de `[]`, `[0]`, `[-1]` / `null` distinct from `[]`, `[0]`, `[-1]` |
| Invariantes de heap tras construir y cada extracción | Sí / Yes | `:318` (`heapBuild and extraction steps`, impar/par) | `padre >= hijos`, sufijo ordenado y prefijo `<=` sufijo / parent >= children, sorted suffix, prefix <= suffix |
| `siftDown` con argumentos inválidos | Sí / Yes | `:370` (`siftDown invalid arguments`) | `null` sin mutación para `n` y `root` fuera de rango / `null` without mutation for out-of-range `n` and `root` |
| Invariantes LLRB tras cada inserción | Sí / Yes | `:420` (seis secuencias) y `:405` (árbol vacío) | Orden ABB con límites, raíz negra, sin rojo-rojo, sin enlace derecho rojo, igual altura negra y suma de `count` / BST bounds, black root, no red-red, no red right link, equal black height, `count` sum |
| Precondiciones de rotaciones y cambio de colores | Omitido / Omitted | — | Solo se ejercitan mediante `rbInsert`, que garantiza sus precondiciones; la especificación no exige exponer rotaciones como extras, así que no hay caso de llamada inválida que probar / Only exercised through `rbInsert`, which guarantees their preconditions; the specification does not require exposing rotations as extras, so there is no invalid-call case to test |

## ⚠️ Limitaciones conocidas / Known limitations

| Limitación / Limitation | Impacto / Impact | Alternativa o plan / Workaround or plan |
|---|---|---|
| Dominio limitado a `int` de Dart (64 bits con signo en la VM) / domain limited to Dart `int` (signed 64-bit on the VM) | No ordena otros tipos ni enteros fuera de ese rango / does not sort other types or larger integers | Suficiente para el contrato de enteros de la Fase 1; genéricos o comparadores quedan para fases posteriores / enough for the Phase 1 integer contract; generics or comparators belong to later phases |
| Pivote central determinista en `quickSort` / deterministic middle pivot in `quickSort` | Existen entradas adversarias con $O(n^2)$ comparaciones / adversarial inputs reach $O(n^2)$ comparisons | La pila sigue acotada en $O(\log n)$ al recursar sobre la partición menor; pivote aleatorio o mediana de tres son alternativas del lector / stack stays $O(\log n)$ by recursing on the smaller partition; random pivot or median-of-three are reader alternatives |
| Dart no garantiza TCO / Dart does not guarantee TCO | `mergeSort` y `_llrbInsert` usan recursión de profundidad acotada; no hay versión con acumulador / both use bounded-depth recursion; there is no accumulator version | La profundidad es $O(\log n)$ y $O(\log d)$ respectivamente, sin riesgo práctico de desbordar la pila en el dominio del módulo / depth is $O(\log n)$ and $O(\log d)$, with no practical stack-overflow risk in the module's domain |

## 📝 Notas de implementación / Implementation Notes

- **Propiedad y copias / Ownership and copies:** `quickSort` y `heapSort` mutan la lista recibida y devuelven la misma instancia (`identical(output, input)`); `mergeSort` y `redBlackTreeSort` no tocan la entrada y devuelven otra lista, incluso para `[]` y `[1]`. La suite va más allá de la no-identidad: mutar la salida no altera la entrada.
- **Recursión y pila / Recursion and stack:** `_quickHelp` es recursivo solo sobre la partición menor e itera sobre la mayor (pila $O(\log n)$); `_mergeHelp` tiene profundidad $\lceil \log_2 n \rceil$; `_siftDown` y `_heapBuild` son iterativos (pila $O(1)$); `_llrbInsert` tiene profundidad acotada por la altura del árbol.
- **Memoria y GC / Memory and GC:** los `RedBlackNode` reconstruidos en las reparaciones quedan sin referencias y los recoge el GC de Dart; el árbol mantiene $O(d)$ nodos vivos y la emisión usa `List<int>` con `add` amortizado $O(1)$. `mergeSort` reserva un único `buf` de $n$ enteros; no hay buffers por nivel.
- **Nodo propio / Own node:** `RedBlackNode` declara `key`, `count`, `isRed` (el color del enlace entrante), `left` y `right`; `RedBlackTree` solo guarda `root` mutable. Ningún nodo se importa de otro módulo. El heap usa nodos implícitos en la lista, no este nodo enlazado.
- **Superficie de prueba (Vía B) / Test surface (Path B):** `heapBuild`, `siftDown`, `rbEmpty`, `rbRoot`, `rbInsert` y `rbToSequence` son ayudas de paso e inspección autorizadas por la especificación; la comprobación de invariantes (`isMaxHeap`, `expectHeapStep`, `checkNode`) vive en `test/`, nunca como booleano opaco en `lib/`.
- **Detalles del lenguaje / Language details:** `~/` es la división entera de Dart; `<`, `>` e igualdad comparan sin restar claves; no se usan excepciones para validar entradas ni truthiness para distinguir ausencia, vacío y cero.
- **Bases del lenguaje / Language references:** de `data_structures_basics` se toma el layout `lib/src` + export, los `final class` y la organización de la suite; de `numbers` se toma el runner `test/run_tests.dart` y la convención de documentar recursión y TCO.

**ES:** Este proyecto también está implementado en otros lenguajes. Explora el [repositorio principal](https://github.com/yorche3/programming_languages) para consultar las demás versiones.

**EN:** This project is also implemented in other languages. Explore the [main repository](https://github.com/yorche3/programming_languages) to see the other versions.

## 🔍 Checklist de validación / Validation checklist

- [x] **ES:** La suite nativa se ejecutó y su salida real está copiada en este README. / **EN:** The native suite ran and its real output is copied in this README.
- [x] **ES:** _Algoritmos y operaciones_ incluye explicación teórica (idea, invariantes, terminación, coste) y ejemplo razonado. / **EN:** _Algorithms & Operations_ includes theoretical explanation (idea, invariants, termination, cost) and a worked example.
- [x] **ES:** Cada caso de la especificación tiene su fila en _Cobertura de pruebas_. / **EN:** Every specification case has its row in _Test coverage_.
- [x] **ES:** Cada desviación del pseudocódigo, representación o ubicación esperada está en _Adaptaciones idiomáticas_. / **EN:** Every deviation from pseudocode, representation, or expected location is in _Idiomatic adaptations_.
- [x] **ES:** Cada operación con fallo posible y su coste real/mutabilidad están en _Indicadores de fallo_ y _Algoritmos y operaciones_. / **EN:** Every fallible operation and its actual cost/ownership are in _Failure indicators_ and _Algorithms & Operations_.
- [x] **ES:** No hay rutas absolutas del autor, credenciales ni salidas inventadas. / **EN:** No author absolute paths, credentials, or invented outputs.
- [x] **ES:** Los enlaces relativos resuelven dentro del repositorio y el documento es bilingüe. / **EN:** Relative links resolve inside the repository and the document is bilingual.
- [x] **ES:** Ninguna sección repite en bloque lo que ya dice la especificación. / **EN:** No section copies the specification verbatim.

## 📚 Referencias / References

| Tipo / Kind | Referencia / Reference |
|---|---|
| Especificación / Specification | [`08_Efficient_Sort.md`](../../../../docs/core/algorithms/08_Efficient_Sort.md) |
| Guía por familias / Family guide | [`implementations/08_Efficient_Sort.md`](../../../../docs/implementations/08_Efficient_Sort.md) |
| Primera base del lenguaje / First language reference | `data_structures_basics` — [`dart/core/algorithms/data_structures_basics/`](../data_structures_basics/README.md) |
| Segunda base del lenguaje / Second language reference | `numbers` — [`dart/core/foundations/numbers/`](../../foundations/numbers/README.md) |
| Guía de inicialización / Initialisation guide | [`core/00_Project_Initialization_Guide.md`](../../../../docs/core/00_Project_Initialization_Guide.md) |
| Adaptaciones idiomáticas / Idiomatic adaptations | [`AGENT_Template.md`](../../../../docs/AGENT_Template.md) |
| Validación de la documentación / Documentation validation | [`WORKFLOW.md`](../../../../docs/WORKFLOW.md) |
| Documentación oficial del lenguaje / Language official docs | [Dart language tour](https://dart.dev/language) |

---

*[← Volver a Algoritmos Puros](../README.md) | [↑ Volver a Core](../../README.md)*
