
// ============================================================
// FILE: second_largest.dart
// TOPIC: Arrays, Loops, Conditional Statements
// PROBLEM: Find the Second Largest Distinct Element
// ============================================================
//
// PROBLEM STATEMENT:
// Given an integer list, find the second-largest DISTINCT element.
//
// Example:
// Input:  [10, 5, 20, 8, 20]
// Output: 10
//
// Input:  [10, 10, 5]
// Output: 5
//
// Input:  [10, 10, 10]
// Output:  null (No second-largest distinct element)
//
// ============================================================
// APPROACH: OPTIMIZED — SINGLE PASS
// ============================================================
//
// LOGIC:
// 1. Initialize largest with the first element.
// 2. Initialize secondLargest as null.
// 3. Traverse the remaining elements.
// 4. If current > largest:
//      - Move largest into secondLargest.
//      - Update largest.
// 5. Else if current < largest AND
//      (secondLargest is null OR current > secondLargest):
//      - Update secondLargest.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1)
//
// ============================================================

int? secondLargestOptimized(List<int> numbers) {
  if (numbers.length < 2) {
    return null;
  }

  int largest = numbers[0];
  int? secondLargest;

  for (int i = 1; i < numbers.length; i++) {
    int current = numbers[i];

    if (current > largest) {
      // Previous largest becomes second-largest.
      secondLargest = largest;

      // Update largest.
      largest = current;
    } else if (current < largest &&
        (secondLargest == null || current > secondLargest)) {
      // Update second-largest distinct element.
      secondLargest = current;
    }
  }

  return secondLargest;
}

// ============================================================
// MAIN FUNCTION
// ============================================================

void main() {
  List<int> numbers = [10, 5, 20, 8, 20];

  print("Input: $numbers");

  int? result = secondLargestOptimized(numbers);

  print(
    "Second Largest: ${result ?? 'No second-largest element'}",
  );
}

// ============================================================
// COMPLETE TRACE
// ============================================================
//
// INPUT: [10, 5, 20, 8, 20]
//
// INITIALIZATION:
// largest = 10
// secondLargest = null
//
// ------------------------------------------------------------
// ITERATION 1:
// current = 5
//
// 5 > 10  -> false
// 5 < 10  -> true
// secondLargest == null -> true
//
// Update:
// secondLargest = 5
//
// State:
// largest = 10
// secondLargest = 5
//
// ------------------------------------------------------------
// ITERATION 2:
// current = 20
//
// 20 > 10 -> true
//
// Update:
// secondLargest = largest -> 10
// largest = current -> 20
//
// State:
// largest = 20
// secondLargest = 10
//
// ------------------------------------------------------------
// ITERATION 3:
// current = 8
//
// 8 > 20  -> false
// 8 < 20  -> true
// 8 > 10  -> false
//
// No update.
//
// State:
// largest = 20
// secondLargest = 10
//
// ------------------------------------------------------------
// ITERATION 4:
// current = 20
//
// 20 > 20 -> false
// 20 < 20 -> false
//
// No update.
//
// Reason:
// Duplicate largest values are ignored.
//
// ------------------------------------------------------------
// FINAL RESULT:
//
// largest = 20
// secondLargest = 10
//
// OUTPUT:
// Second Largest: 10
//
// ============================================================
// EDGE CASES
// ============================================================
//
// [10, 5, 20, 8, 20] -> 10
// [10, 10, 5]        -> 5
// [10, 10, 10]       -> null
// [5, 4]             -> 4
// [5]                -> null
// [-5, -2, -10]      -> -5
// [1, 2, 3, 4, 5]    -> 4
//
// ============================================================
