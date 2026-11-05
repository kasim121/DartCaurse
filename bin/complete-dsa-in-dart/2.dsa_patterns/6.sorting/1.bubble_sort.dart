# FILE: bubble_sort.dart
# TOPIC: Arrays, Sorting
# ALGORITHM: Bubble Sort
# DIFFICULTY: Easy

```dart
// ===============================================================
// FILE: bubble_sort.dart
// PLATFORM: DSA Practice
// TOPIC: Arrays, Sorting
// ALGORITHM: Bubble Sort
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Given an unsorted integer array, sort its elements
// in ascending order using Bubble Sort.
//
// Input:  [5, 3, 8, 1, 2]
// Output: [1, 2, 3, 5, 8]
//
// ===============================================================
// HOW BUBBLE SORT WORKS
// ===============================================================
//
// 1. Compare two adjacent elements.
// 2. If the left element is greater than the right,
//    swap them.
// 3. Continue until the end of the unsorted portion.
// 4. After each pass, the largest unsorted element
//    reaches its correct position.
// 5. Repeat until the array is sorted.
//
// ===============================================================
// SOLUTION 1: BASIC BUBBLE SORT
// ===============================================================
//
// LOGIC:
//
// Outer loop:
// Controls the number of passes.
//
// Inner loop:
// Compares adjacent elements.
//
// if nums[j] > nums[j + 1]:
// Swap the elements.
//
// TIME COMPLEXITY:
// Best:    O(n²)
// Average: O(n²)
// Worst:   O(n²)
//
// SPACE COMPLEXITY: O(1)
//
// ===============================================================

List<int> bubbleSort(List<int> nums) {
  List<int> result = [...nums];

  int n = result.length;

  for (int i = 0; i < n - 1; i++) {
    for (int j = 0; j < n - 1 - i; j++) {
      if (result[j] > result[j + 1]) {
        int temp = result[j];
        result[j] = result[j + 1];
        result[j + 1] = temp;
      }
    }
  }

  return result;
}

// ===============================================================
// SOLUTION 2: OPTIMIZED BUBBLE SORT
// ===============================================================
//
// IMPROVEMENT:
//
// If no swapping happens during a complete pass,
// the array is already sorted.
//
// In that case, stop early using the swapped flag.
//
// TIME COMPLEXITY:
// Best:    O(n)     - Already sorted
// Average: O(n²)
// Worst:   O(n²)
//
// SPACE COMPLEXITY: O(1)
//
// ===============================================================

List<int> bubbleSortOptimized(List<int> nums) {
  List<int> result = [...nums];

  int n = result.length;

  for (int i = 0; i < n - 1; i++) {
    bool swapped = false;

    for (int j = 0; j < n - 1 - i; j++) {
      if (result[j] > result[j + 1]) {
        int temp = result[j];
        result[j] = result[j + 1];
        result[j + 1] = temp;

        swapped = true;
      }
    }

    // No swaps means the array is already sorted.
    if (!swapped) {
      break;
    }
  }

  return result;
}

// ===============================================================
// DRY RUN: OPTIMIZED BUBBLE SORT
// ===============================================================
//
// Input: [5, 3, 8, 1, 2]
//
// PASS 1:
// ---------------------------------------------------------------
//
// j = 0: 5 > 3 -> true
// Swap 5 and 3
// [3, 5, 8, 1, 2]
//
// j = 1: 5 > 8 -> false
// No swap
//
// j = 2: 8 > 1 -> true
// Swap 8 and 1
// [3, 5, 1, 8, 2]
//
// j = 3: 8 > 2 -> true
// Swap 8 and 2
// [3, 5, 1, 2, 8]
//
// Largest element 8 is now at its correct position.
//
// PASS 2:
// ---------------------------------------------------------------
//
// j = 0: 3 > 5 -> false
// No swap
//
// j = 1: 5 > 1 -> true
// Swap 5 and 1
// [3, 1, 5, 2, 8]
//
// j = 2: 5 > 2 -> true
// Swap 5 and 2
// [3, 1, 2, 5, 8]
//
// Element 5 is now at its correct position.
//
// PASS 3:
// ---------------------------------------------------------------
//
// j = 0: 3 > 1 -> true
// Swap 3 and 1
// [1, 3, 2, 5, 8]
//
// j = 1: 3 > 2 -> true
// Swap 3 and 2
// [1, 2, 3, 5, 8]
//
// PASS 4:
// ---------------------------------------------------------------
//
// j = 0: 1 > 2 -> false
// No swap.
//
// swapped = false
// Break the outer loop.
//
// FINAL OUTPUT:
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
// MAIN: TEST CASES
// ===============================================================

void main() {
  List<int> nums1 = [5, 3, 8, 1, 2];

  final basicResult1 = bubbleSort(nums1);
  final optimizedResult1 = bubbleSortOptimized(nums1);

  // Both outputs: [1, 2, 3, 5, 8]


  List<int> nums2 = [1, 2, 3, 4];

  final basicResult2 = bubbleSort(nums2);
  final optimizedResult2 = bubbleSortOptimized(nums2);

  // Both outputs: [1, 2, 3, 4]


  List<int> nums3 = [4, 2, 4, 1, 2];

  final basicResult3 = bubbleSort(nums3);
  final optimizedResult3 = bubbleSortOptimized(nums3);

  // Both outputs: [1, 2, 2, 4, 4]


  List<int> nums4 = [-5, 3, -1, 0, 2];

  final basicResult4 = bubbleSort(nums4);
  final optimizedResult4 = bubbleSortOptimized(nums4);

  // Both outputs: [-5, -1, 0, 2, 3]
}
```

