# FILE: selection_sort.dart
# TOPIC: Arrays, Sorting
# ALGORITHM: Selection Sort
# DIFFICULTY: Easy

```dart
// ===============================================================
// FILE: selection_sort.dart
// TOPIC: Arrays, Sorting
// ALGORITHM: Selection Sort
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Given an unsorted integer array, sort its elements
// in ascending order using Selection Sort.
//
// Input:  [5, 3, 8, 1, 2]
// Output: [1, 2, 3, 5, 8]
//
// ===============================================================
// HOW SELECTION SORT WORKS
// ===============================================================
//
// 1. Assume the first element is the minimum.
// 2. Search the remaining unsorted elements.
// 3. Find the actual minimum element.
// 4. Swap it with the first unsorted element.
// 5. Move the boundary of the sorted portion forward.
// 6. Repeat until the array is sorted.
//
// IMPORTANT:
//
// Sorted portion   | Unsorted portion
// [1, 2, 3]        | [8, 5]
//
// ===============================================================
// SOLUTION 1: BASIC SELECTION SORT
// ===============================================================
//
// LOGIC:
//
// Outer loop:
// Selects the position where the minimum belongs.
//
// Inner loop:
// Searches for the minimum element.
//
// minIndex:
// Stores the index of the smallest element found.
//
// TIME COMPLEXITY:
// Best:    O(n²)
// Average: O(n²)
// Worst:   O(n²)
//
// SPACE COMPLEXITY: O(1) auxiliary space.
// The copied result list requires O(n) space.
//
// ===============================================================

List<int> selectionSort(List<int> nums) {
  List<int> result = [...nums];

  int n = result.length;

  for (int i = 0; i < n - 1; i++) {
    int minIndex = i;

    for (int j = i + 1; j < n; j++) {
      if (result[j] < result[minIndex]) {
        minIndex = j;
      }
    }

    // Swap current element with minimum element.
    int temp = result[i];
    result[i] = result[minIndex];
    result[minIndex] = temp;
  }

  return result;
}

// ===============================================================
// SOLUTION 2: OPTIMIZED SELECTION SORT
// ===============================================================
//
// IMPROVEMENT:
//
// Avoid swapping when the minimum element is already
// at the current position.
//
// IMPORTANT:
//
// This optimization reduces unnecessary swaps.
// It does NOT improve the asymptotic time complexity.
//
// TIME COMPLEXITY:
// Best:    O(n²)
// Average: O(n²)
// Worst:   O(n²)
//
// SPACE COMPLEXITY: O(1) auxiliary space.
// The copied result list requires O(n) space.
//
// ===============================================================

List<int> selectionSortOptimized(List<int> nums) {
  List<int> result = [...nums];

  int n = result.length;

  for (int i = 0; i < n - 1; i++) {
    int minIndex = i;

    for (int j = i + 1; j < n; j++) {
      if (result[j] < result[minIndex]) {
        minIndex = j;
      }
    }

    // Swap only if minimum is at a different position.
    if (minIndex != i) {
      int temp = result[i];
      result[i] = result[minIndex];
      result[minIndex] = temp;
    }
  }

  return result;
}

// ===============================================================
// DRY RUN: OPTIMIZED SELECTION SORT
// ===============================================================
//
// Input: [5, 3, 8, 1, 2]
//
// ---------------------------------------------------------------
// PASS 1:
// ---------------------------------------------------------------
//
// i = 0
// minIndex = 0
//
// j = 1: 3 < 5 -> true
// minIndex = 1
//
// j = 2: 8 < 3 -> false
//
// j = 3: 1 < 3 -> true
// minIndex = 3
//
// j = 4: 2 < 1 -> false
//
// Minimum = 1
// Swap result[0] and result[3]
//
// Array = [1, 3, 8, 5, 2]
//
// ---------------------------------------------------------------
// PASS 2:
// ---------------------------------------------------------------
//
// i = 1
// minIndex = 1
//
// j = 2: 8 < 3 -> false
//
// j = 3: 5 < 3 -> false
//
// j = 4: 2 < 3 -> true
// minIndex = 4
//
// Minimum = 2
// Swap result[1] and result[4]
//
// Array = [1, 2, 8, 5, 3]
//
// ---------------------------------------------------------------
// PASS 3:
// ---------------------------------------------------------------
//
// i = 2
// minIndex = 2
//
// j = 3: 5 < 8 -> true
// minIndex = 3
//
// j = 4: 3 < 5 -> true
// minIndex = 4
//
// Minimum = 3
// Swap result[2] and result[4]
//
// Array = [1, 2, 3, 5, 8]
//
// ---------------------------------------------------------------
// PASS 4:
// ---------------------------------------------------------------
//
// i = 3
// minIndex = 3
//
// j = 4: 8 < 5 -> false
//
// Minimum = 5
// minIndex == i
//
// No swap required.
//
// Array = [1, 2, 3, 5, 8]
//
// ---------------------------------------------------------------
// FINAL OUTPUT:
//
// [1, 2, 3, 5, 8]
//
// ===============================================================
// EDGE CASES
// ===============================================================
//
// Input:  []
// Output: []
//
// Input:  [5]
// Output: [5]
//
// Input:  [1, 2, 3, 4]
// Output: [1, 2, 3, 4]
//
// Input:  [4, 3, 2, 1]
// Output: [1, 2, 3, 4]
//
// Input:  [4, 2, 4, 1, 2]
// Output: [1, 2, 2, 4, 4]
//
// Input:  [-5, 3, -1, 0, 2]
// Output: [-5, -1, 0, 2, 3]
//
// ===============================================================
// COMPLEXITY ANALYSIS
// ===============================================================
//
// OUTER LOOP:
// Runs n - 1 times.
//
// INNER LOOP:
// Performs comparisons on the remaining unsorted elements.
//
// Total comparisons:
// (n - 1) + (n - 2) + ... + 1
//
// = n * (n - 1) / 2
//
// = O(n²)
//
// Swaps:
// At most n - 1 swaps.
//
// Selection Sort is NOT stable in its usual swapping form.
//
// ===============================================================
// MAIN: TEST CASES
// ===============================================================

void main() {
  // Normal unsorted array.
  List<int> nums1 = [5, 3, 8, 1, 2];

  final basicResult1 = selectionSort(nums1);
  final optimizedResult1 = selectionSortOptimized(nums1);

  // Both outputs: [1, 2, 3, 5, 8]


  // Already sorted array.
  List<int> nums2 = [1, 2, 3, 4];

  final basicResult2 = selectionSort(nums2);
  final optimizedResult2 = selectionSortOptimized(nums2);

  // Both outputs: [1, 2, 3, 4]


  // Duplicate elements.
  List<int> nums3 = [4, 2, 4, 1, 2];

  final basicResult3 = selectionSort(nums3);
  final optimizedResult3 = selectionSortOptimized(nums3);

  // Both outputs: [1, 2, 2, 4, 4]


  // Negative and positive elements.
  List<int> nums4 = [-5, 3, -1, 0, 2];

  final basicResult4 = selectionSort(nums4);
  final optimizedResult4 = selectionSortOptimized(nums4);

  // Both outputs: [-5, -1, 0, 2, 3]
}
```

