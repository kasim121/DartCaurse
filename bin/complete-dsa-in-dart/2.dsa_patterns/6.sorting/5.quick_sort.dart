
import 'dart:math';

// ===============================================================
// FILE: quick_sort.dart
// TOPIC: Arrays, Sorting, Recursion
// ALGORITHM: Quick Sort
// TECHNIQUE: Divide and Conquer
// DIFFICULTY: Medium
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Sort an array in ascending order using Quick Sort.
//
// Input:  [10, 7, 8, 9, 1, 5]
// Output: [1, 5, 7, 8, 9, 10]
//
// ===============================================================


// ---------------------------------------------------------------
// 1. BASIC QUICK SORT
// ---------------------------------------------------------------
//
// Logic:
// 1. Select the last element as pivot.
// 2. Partition the array around the pivot.
// 3. Recursively sort the left partition.
// 4. Recursively sort the right partition.
//
// Pivot strategy: Last element
// Time Complexity:
// Best/Average: O(n log n)
// Worst: O(n²)
//
// ---------------------------------------------------------------

List<int> quickSortBasic(List<int> nums) {
  List<int> arr = List.from(nums);

  void sort(int low, int high) {
    if (low < high) {
      int pivotIndex = partitionBasic(arr, low, high);

      // Sort left partition.
      sort(low, pivotIndex - 1);

      // Sort right partition.
      sort(pivotIndex + 1, high);
    }
  }

  sort(0, arr.length - 1);

  return arr;
}


// ---------------------------------------------------------------
// PARTITION FUNCTION (LOMUTO PARTITION SCHEME)
// ---------------------------------------------------------------

int partitionBasic(List<int> arr, int low, int high) {
  int pivot = arr[high];

  int i = low - 1;

  for (int j = low; j < high; j++) {
    if (arr[j] <= pivot) {
      i++;

      int temp = arr[i];
      arr[i] = arr[j];
      arr[j] = temp;
    }
  }

  // Place pivot at its correct sorted position.
  int temp = arr[i + 1];
  arr[i + 1] = arr[high];
  arr[high] = temp;

  return i + 1;
}


// ---------------------------------------------------------------
// 2. OPTIMIZED QUICK SORT
// ---------------------------------------------------------------
//
// Optimization:
// Randomized pivot selection.
//
// Why?
// Selecting the last element every time can cause
// unbalanced partitions on certain input arrays.
//
// Random pivot selection reduces the probability
// of repeatedly creating unbalanced partitions.
//
// Time Complexity:
// Expected: O(n log n)
// Worst: O(n²)
//
// ---------------------------------------------------------------

List<int> quickSortOptimized(List<int> nums) {
  List<int> arr = List.from(nums);

  final random = Random();

  void sort(int low, int high) {
    if (low < high) {
      // Select a random pivot index.
      int randomIndex = low + random.nextInt(high - low + 1);

      // Move random pivot to the last position.
      int temp = arr[randomIndex];
      arr[randomIndex] = arr[high];
      arr[high] = temp;

      // Partition using the same Lomuto partition.
      int pivotIndex = partitionBasic(arr, low, high);

      // Sort left partition.
      sort(low, pivotIndex - 1);

      // Sort right partition.
      sort(pivotIndex + 1, high);
    }
  }

  sort(0, arr.length - 1);

  return arr;
}


// ---------------------------------------------------------------
// 3. MAIN METHOD
// ---------------------------------------------------------------

void main() {
  List<int> nums = [10, 7, 8, 9, 1, 5];

  print("Original Array: $nums");

  print("Basic Quick Sort: ${quickSortBasic(nums)}");

  print("Optimized Quick Sort: ${quickSortOptimized(nums)}");
}


// ===============================================================
// EXPECTED OUTPUT
// ===============================================================
//
// Original Array: [10, 7, 8, 9, 1, 5]
// Basic Quick Sort: [1, 5, 7, 8, 9, 10]
// Optimized Quick Sort: [1, 5, 7, 8, 9, 10]
//
// ===============================================================
