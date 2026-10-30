```dart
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
// Explanation:
// Largest element = 20
// Second-largest distinct element = 10
//
// IMPORTANT:
// The second-largest element must be different from the largest.
//
// Example:
// Input:  [10, 10, 5]
// Output: 5
//
// Input:  [10, 10, 10]
// Output:  No second-largest distinct element exists.
//
// ============================================================
// APPROACH 1: BRUTE FORCE
// ============================================================
//
// LOGIC:
// 1. Sort the list in ascending order.
// 2. The largest element will be at the last index.
// 3. Traverse backward to find the first element smaller
//    than the largest element.
// 4. That element is the second-largest distinct element.
//
// TIME COMPLEXITY: O(n log n)
// SPACE COMPLEXITY: Depends on the sorting implementation.
//
// NOTE:
// Sorting changes the order of the original list.

int? secondLargestBruteForce(List<int> numbers) {
  if (numbers.length < 2) {
    return null;
  }

  // Create a copy so the original list remains unchanged.
  List<int> sortedNumbers = List.from(numbers);

  // Sort in ascending order.
  sortedNumbers.sort();

  // The last element is the largest.
  int largest = sortedNumbers[sortedNumbers.length - 1];

  // Traverse backward to find a distinct second-largest element.
  for (int i = sortedNumbers.length - 2; i >= 0; i--) {
    if (sortedNumbers[i] < largest) {
      return sortedNumbers[i];
    }
  }

  // No distinct second-largest element exists.
  return null;
}

// ============================================================
// APPROACH 2: OPTIMIZED — SINGLE PASS
// ============================================================
//
// LOGIC:
// 1. Maintain two variables:
//    largest       = largest element found so far.
//    secondLargest = second-largest distinct element found so far.
//
// 2. For each number:
//    - If number > largest:
//        Move largest into secondLargest.
//        Update largest.
//
//    - Otherwise, if number < largest AND
//      number > secondLargest:
//        Update secondLargest.
//
// 3. Return secondLargest if it exists.
//
// WHY CHECK number < largest?
// Because duplicate largest values must not become the
// second-largest distinct element.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1)
//
// This is the recommended approach.

int? secondLargestOptimized(List<int> numbers) {
  if (numbers.length < 2) {
    return null;
  }

  int largest = numbers[0];
  int? secondLargest;

  for (int i = 1; i < numbers.length; i++) {
    int current = numbers[i];

    if (current > largest) {
      // The old largest becomes the second-largest.
      secondLargest = largest;

      // Update the largest element.
      largest = current;
    } else if (current < largest &&
        (secondLargest == null || current > secondLargest)) {
      // Update secondLargest only when current is distinct
      // from largest and greater than the previous second-largest.
      secondLargest = current;
    }
  }

  return secondLargest;
}

// ============================================================
// MAIN FUNCTION — TEST BOTH APPROACHES
// ============================================================

void main() {
  List<int> numbers = [10, 5, 20, 8, 20];

  print("Input: $numbers");

  print(
    "Brute Force: ${secondLargestBruteForce(numbers) ?? 'No second-largest element'}",
  );

  print(
    "Optimized: ${secondLargestOptimized(numbers) ?? 'No second-largest element'}",
  );
}

// ============================================================
// COMPLETE TRACE: OPTIMIZED APPROACH
// ============================================================
//
// Input:
// [10, 5, 20, 8, 20]
//
// INITIALIZATION:
// largest = 10
// secondLargest = null
//
// ITERATION 1:
// current = 5
//
// Check: current > largest
//        5 > 10 → false
//
// Check: current < largest
//        5 < 10 → true
//
// Check: secondLargest == null
//        true
//
// Update:
// secondLargest = 5
//
// State:
// largest = 10
// secondLargest = 5
//
// ------------------------------------------------------------
//
// ITERATION 2:
// current = 20
//
// Check: current > largest
//        20 > 10 → true
//
// First:
// secondLargest = largest
// secondLargest = 10
//
// Then:
// largest = current
// largest = 20
//
// State:
// largest = 20
// secondLargest = 10
//
// ------------------------------------------------------------
//
// ITERATION 3:
// current = 8
//
// Check: current > largest
//        8 > 20 → false
//
// Check: current < largest
//        8 < 20 → true
//
// Check: current > secondLargest
//        8 > 10 → false
//
// No update.
//
// State:
// largest = 20
// secondLargest = 10
//
// ------------------------------------------------------------
//
// ITERATION 4:
// current = 20
//
// Check: current > largest
//        20 > 20 → false
//
// Check: current < largest
//        20 < 20 → false
//
// No update.
//
// Why?
// 20 is a duplicate of the largest element.
// It cannot be the second-largest DISTINCT element.
//
// FINAL RESULT:
// largest = 20
// secondLargest = 10
//
// Output:
// 10
//
// ============================================================
// EDGE CASES TO TEST
// ============================================================
//
//
