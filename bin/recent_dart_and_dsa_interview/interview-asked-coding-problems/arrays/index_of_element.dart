// ============================================================
// FILE: index_of_element.dart
// TOPIC: Find the Index of an Element in Dart
// ============================================================

// DEFINITION:
// indexOf() is a List method that returns the index of the
// first occurrence of a specified element.
//
// If the element is not found, it returns -1.
//
// IMPORTANT:
// Dart list indexing starts from 0.

// ------------------------------------------------------------
// EXAMPLE 1: Element Exists
// ------------------------------------------------------------

void main() {
  List<int> numbers = [10, 20, 30, 40, 50];

  int index = numbers.indexOf(30);

  print(index); // Output: 2

  // Explanation:
  // 10 -> Index 0
  // 20 -> Index 1
  // 30 -> Index 2
  // 40 -> Index 3
  // 50 -> Index 4

  // ----------------------------------------------------------
  // EXAMPLE 2: Element Does Not Exist
  // ----------------------------------------------------------

  int missingIndex = numbers.indexOf(100);

  print(missingIndex); // Output: -1

  // ----------------------------------------------------------
  // EXAMPLE 3: Duplicate Elements
  // ----------------------------------------------------------

  List<int> values = [10, 20, 30, 20, 40];

  int firstIndex = values.indexOf(20);

  print(firstIndex); // Output: 1

  // indexOf() returns the first matching index.

  // ----------------------------------------------------------
  // EXAMPLE 4: Check Before Using an Index
  // ----------------------------------------------------------

  int searchIndex = numbers.indexOf(40);

  if (searchIndex != -1) {
    print('Element found at index $searchIndex');
  } else {
    print('Element not found');
  }

  // Output: Element found at index 3

  // ----------------------------------------------------------
  // EXAMPLE 5: Search from a Specific Index
  // ----------------------------------------------------------

  List<int> duplicateNumbers = [10, 20, 30, 20, 40];

  int nextIndex = duplicateNumbers.indexOf(20, 2);

  print(nextIndex); // Output: 3

  // The search starts at index 2.
  // Therefore, the first 20 at index 1 is skipped.
}
