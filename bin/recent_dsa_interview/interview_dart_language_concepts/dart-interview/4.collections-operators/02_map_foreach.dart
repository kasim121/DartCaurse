/*
 * INTERVIEW: Map.forEach & Iterating Collections
 *
 * Q: How does Map.forEach work?
 * A: Takes a function (key, value) => void. Iterates all entries.
 *    You cannot break/return early from forEach — use a for-in loop instead.
 *
 * Q: How do you iterate a Map in Dart?
 * A: map.entries (for-in), map.forEach, map.keys, map.values,
 *    or for (var e in map.entries) { e.key; e.value; }.
 *
 * Q: How do you iterate a List?
 * A: for (var item in list), list.forEach((item) {}),
 *    indexed: for (var i = 0; i < list.length; i++), or list.asMap().
 *
 * Q: forEach vs for-in — interview tip?
 * A: for-in supports break/continue. forEach is functional style but
 *    cannot short-circuit. Prefer for-in when you need control flow.
 */

void main() {
  final scores = {'Alice': 90, 'Bob': 85, 'Charlie': 92};

  // --- Map.forEach: (key, value) callback ---
  print('--- Map.forEach ---');
  scores.forEach((name, score) {
    print('$name → $score');
  });

  // --- for-in over entries (preferred when you need break/continue) ---
  print('--- for-in entries ---');
  for (final entry in scores.entries) {
    print('${entry.key}: ${entry.value}');
  }

  // --- keys and values separately ---
  print('Keys: ${scores.keys.toList()}');
  print('Values: ${scores.values.toList()}');

  // --- List iteration ---
  final fruits = ['apple', 'banana', 'cherry'];

  print('--- List.forEach ---');
  fruits.forEach((fruit) => print('fruit: $fruit'));

  print('--- for-in with index via asMap ---');
  for (final entry in fruits.asMap().entries) {
    print('${entry.key}: ${entry.value}');
  }

  // --- Transform while iterating (functional style) ---
  final upper = fruits.map((f) => f.toUpperCase()).toList();
  print('Mapped list: $upper');

  // --- Nested: iterate map of lists ---
  final groups = {
    'A': [1, 2],
    'B': [3, 4],
  };
  for (final group in groups.entries) {
    print('Group ${group.key}:');
    for (final n in group.value) {
      print('  - $n');
    }
  }
}
