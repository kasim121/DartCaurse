/*
 * INTERVIEW: Collections — List, Set, Map
 *
 * Q: What are Dart's core collection types?
 * A: List (ordered, allows duplicates), Set (unordered, unique elements),
 *    Map (key-value pairs, keys are unique).
 *
 * Q: How do collection literals work?
 * A: [1, 2] → List, {1, 2} → Set, {'a': 1} → Map.
 *    Use <Type>[] or <K, V>{} when the type cannot be inferred.
 *
 * Q: What is collection-if?
 * A: Conditionally include elements inside a literal: [if (x) a, else b].
 *
 * Q: What is collection-for?
 * A: Build collection elements from an iterable inside a literal:
 *    [for (var i in items) i * 2].
 *
 * Q: Are Dart collections growable by default?
 * A: List and Set literals are growable. Use List.filled or List.generate
 *    for fixed-length lists when needed.
 */

void main() {
  // --- List: ordered, indexed, duplicates allowed ---
  final numbers = [1, 2, 3, 2];
  print('List: $numbers, first: ${numbers.first}, length: ${numbers.length}');

  // --- Set: unique elements (duplicate 2 is removed at runtime) ---
  final withDupes = [1, 2, 3, 2];
  final unique = withDupes.toSet(); // {1, 2, 3}
  print('Set (duplicates removed): $unique');

  // --- Map: key → value ---
  final scores = {'Alice': 90, 'Bob': 85};
  print('Map: $scores, Alice score: ${scores['Alice']}');

  // --- Typed empty collections ---
  final emptyList = <String>[];
  final emptySet = <int>{};
  final emptyMap = <String, int>{};
  print('Empty typed: $emptyList, $emptySet, $emptyMap');

  // --- collection-if: conditional elements ---
  const isDebug = true;
  const isProduction = !isDebug;
  final config = [
    'app',
    if (isDebug) 'verbose-logging',
    if (isProduction) 'production-mode',
  ];
  print('collection-if: $config');

  // --- collection-for: transform while building ---
  final doubled = [for (var n in numbers) n * 2];
  print('collection-for doubled: $doubled');

  // --- Combine collection-if and collection-for ---
  final evensOnly = [for (var n in numbers) if (n.isEven) n];
  print('evens only: $evensOnly');

  // --- Map literal with collection-if/for ---
  final labels = {
    for (var entry in scores.entries) entry.key: '${entry.value} pts',
  };
  print('Map from for: $labels');
}
