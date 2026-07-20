/*
 * INTERVIEW: typedef — Function Type Aliases
 *
 * Q: What is typedef in Dart?
 * A: Creates an alias for a function signature (or other types).
 *    Makes code readable and reusable: CompareFn instead of int Function(int, int).
 *
 * Q: typedef vs Function?
 * A: typedef names a SPECIFIC signature. Raw Function loses parameter/return types.
 *
 * Q: typedef for generics?
 * A: Yes. typedef Mapper<T, R> = R Function(T);
 *
 * Q: Dart 3 note — alias vs function typedef?
 * A: `typedef Name = Type;` is a general type alias.
 *    `typedef Name(params) => Return;` (legacy) still works for function types.
 *    Prefer: typedef JsonParser = Map<String, dynamic> Function(String);
 */

// Function type aliases — interview-friendly names
typedef CompareFn = int Function(int a, int b);
typedef JsonParser = Map<String, dynamic> Function(String raw);
typedef EventHandler = void Function(String event);

int sortAsc(int a, int b) => a.compareTo(b);
int sortDesc(int a, int b) => b.compareTo(a);

List<int> sortWith(List<int> data, CompareFn compare) {
  final copy = List<int>.from(data);
  copy.sort(compare);
  return copy;
}

void main() {
  final nums = [3, 1, 4, 1, 5];

  print(sortWith(nums, sortAsc));  // [1, 1, 3, 4, 5]
  print(sortWith(nums, sortDesc)); // [5, 4, 3, 1, 1]

  // Inline alias usage
  CompareFn absCompare = (a, b) => a.abs().compareTo(b.abs());
  print(sortWith([-3, 2, -1], absCompare)); // [-1, 2, -3] sorted by abs? [-1, 2, -3] -> [-1, 2, -3] abs: 1,2,3

  // Generic typedef
  final lengths = mapList(['a', 'bb', 'ccc'], (s) => s.length);
  print(lengths); // [1, 2, 3]

  // Callback alias
  EventHandler logger = (event) => print('[LOG] $event');
  logger('app_start');
}

typedef Mapper<T, R> = R Function(T);

List<R> mapList<T, R>(List<T> items, Mapper<T, R> mapper) {
  return items.map(mapper).toList();
}
