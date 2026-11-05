# FILE: merge_sort.dart
# TOPIC: Sorting, Recursion, Divide and Conquer
# ALGORITHM: Merge Sort
# DIFFICULTY: Medium

```dart
// ===============================================================
// FILE: merge_sort.dart
// TOPIC: Sorting, Recursion, Divide and Conquer
// ALGORITHM: Merge Sort
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Given an unsorted integer array, sort the elements
// in ascending order using the Merge Sort algorithm.
//
// Input:  [8, 3, 5, 4, 7, 6, 1, 2]
// Output: [1, 2, 3, 4, 5, 6, 7, 8]
//
// ===============================================================
// WHAT IS MERGE SORT?
// ===============================================================
//
// Merge Sort follows the Divide and Conquer technique.
//
// DIVIDE:
// Divide the array into two halves.
//
// CONQUER:
// Recursively sort both halves.
//
// COMBINE:
// Merge both sorted halves into one sorted array.
//
// IMPORTANT CONCEPT:
//
// An array containing one element is already sorted.
// Therefore, recursion stops when left >= right.
//
// ===============================================================
// STEP 1: MAIN MERGE SORT FUNCTION
// ===============================================================
//
// Logic:
//
// 1. Create a copy of the input array.
// 2. Create a temporary array for merging.
// 3. Call the recursive sorting function.
// 4. Return the sorted copy.
//
// TIME COMPLEXITY: O(n log n)
// SPACE COMPLEXITY: O(n)

List<int> mergeSort(List<int> nums) {
  List<int> result = [...nums];

  if (result.length <= 1) {
    return result;
  }

  List<int> temp = List.filled(result.length, 0);

  mergeSortRange(result, temp, 0, result.length - 1);

  return result;
}

// ===============================================================
// STEP 2: RECURSIVE DIVISION
// ===============================================================
//
// Parameters:
//
// nums  = Array being sorted
// temp  = Temporary array used during merging
// left  = Starting index
// right = Ending index
//
// Logic:
//
// 1. Find the middle index.
// 2. Sort the left half recursively.
// 3. Sort the right half recursively.
// 4. Merge both sorted halves.
//
// Example:
//
// [8, 3, 5, 4]
//
// Divide:
//
// [8, 3]       [5, 4]
//
// Further divide:
//
// [8] [3]      [5] [4]
//
// Now merge the individual elements.

void mergeSortRange(
  List<int> nums,
  List<int> temp,
  int left,
  int right,
) {
  // Base condition: only one element remains.
  if (left >= right) {
    return;
  }

  // Find middle index.
  int mid = left + (right - left) ~/ 2;

  // Sort left half.
  mergeSortRange(nums, temp, left, mid);

  // Sort right half.
  mergeSortRange(nums, temp, mid + 1, right);

  // Merge both sorted halves.
  merge(nums, temp, left, mid, right);
}

// ===============================================================
// STEP 3: MERGE TWO SORTED HALVES
// ===============================================================
//
// Parameters:
//
// left  = Starting index of left half
// mid   = Ending index of left half
// right = Ending index of right half
//
// Left half : left ... mid
// Right half: mid + 1 ... right
//
// Logic:
//
// 1. Compare elements from both halves.
// 2. Put the smaller element into temp.
// 3. Move the corresponding pointer.
// 4. Copy any remaining elements.
// 5. Copy the merged elements back into nums.
//
// IMPORTANT:
//
// i = Pointer for left half.
// j = Pointer for right half.
// k = Pointer for temporary array.
//
// ===============================================================

void merge(
  List<int> nums,
  List<int> temp,
  int left,
  int mid,
  int right,
) {
  int i = left;
  int j = mid + 1;
  int k = left;

  // Compare both halves and select smaller element.
  while (i <= mid && j <= right) {
    if (nums[i] <= nums[j]) {
      temp[k] = nums[i];
      i++;
    } else {
      temp[k] = nums[j];
      j++;
    }

    k++;
  }

  // Copy remaining elements from left half.
  while (i <= mid) {
    temp[k] = nums[i];
    i++;
    k++;
  }

  // Copy remaining elements from right half.
  while (j <= right) {
    temp[k] = nums[j];
    j++;
    k++;
  }

  // Copy merged elements back into original array.
  for (int index = left; index <= right; index++) {
    nums[index] = temp[index];
  }
}

// ===============================================================
// DRY RUN: MERGE SORT
// ===============================================================
//
// Input:
//
// [8, 3, 5, 4]
//
// ---------------------------------------------------------------
// PHASE 1: DIVISION
// ---------------------------------------------------------------
//
//                    [8, 3, 5, 4]
//                    /         \
//                [8, 3]       [5, 4]
//                /   \         /   \
//              [8]   [3]     [5]   [4]
//
// Stop condition:
//
// Each subarray has one element.
// Each single-element array is already sorted.
//
// ---------------------------------------------------------------
// PHASE 2: MERGING
// ---------------------------------------------------------------
//
// MERGE 1:
//
// Left  = [8]
// Right = [3]
//
// Compare:
// 8 <= 3 -> false
// Take 3.
//
// Remaining left element = 8
//
// Result = [3, 8]
//
// ---------------------------------------------------------------
// MERGE 2:
//
// Left  = [5]
// Right = [4]
//
// Compare:
// 5 <= 4 -> false
// Take 4.
//
// Remaining left element = 5
//
// Result = [4, 5]
//
// ---------------------------------------------------------------
// MERGE 3:
//
// Left  = [3, 8]
// Right = [4, 5]
//
// Compare:
//
// 3 <= 4 -> true
// Take 3.
//
// 8 <= 4 -> false
// Take 4.
//
// 8 <= 5 -> false
// Take 5.
//
// Remaining left element = 8
//
// Result = [3, 4, 5, 8]
//
// ---------------------------------------------------------------
// FINAL OUTPUT:
//
// [3, 4, 5, 8]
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
// Input:  [5, 4, 3, 2, 1]
// Output: [1, 2, 3, 4, 5]
//
// Input:  [1, 2, 3, 4, 5]
// Output: [1, 2, 3, 4, 5]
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
// TIME COMPLEXITY:
//
// Best Case    : O(n log n)
// Average Case : O(n log n)
// Worst Case   : O(n log n)
//
// Reason:
// The array is divided into log n levels.
// At every level, merging processes n elements.
//
// Total = O(n log n)
//
// SPACE COMPLEXITY:
//
// O(n) for the temporary array and copied result.
// O(log n) for recursive call stack.
//
// Overall auxiliary space: O(n).
//
// ===============================================================
// MAIN: TEST CASES
// ===============================================================

void main() {
  // Normal unsorted array.
  List<int> nums1 = [8, 3, 5, 4, 7, 6, 1, 2];

  final result1 = mergeSort(nums1);

  // result1 = [1, 2, 3, 4, 5, 6, 7, 8]


  // Negative and positive numbers.
  List<int> nums2 = [-5, 3, -1, 0, 2];

  final result2 = mergeSort(nums2);

  // result2 = [-5, -1, 0, 2, 3]


  // Duplicate elements.
  List<int> nums3 = [4, 2, 4, 1, 2];

  final result3 = mergeSort(nums3);

  // result3 = [1, 2, 2, 4, 4]


  // Already sorted array.
  List<int> nums4 = [1, 2, 3, 4, 5];

  final result4 = mergeSort(nums4);

  // result4 = [1, 2, 3, 4, 5]


  // Empty array.
  List<int> nums5 = [];

  final result5 = mergeSort(nums5);

  // result5 = []


  // Single element.
  List<int> nums6 = [5];

  final result6 = mergeSort(nums6);

  // result6 = [5]
}
```

