
// ===============================================================
// FILE: minimum_window_sort.dart
// SOURCE: iDeserve
// PROBLEM: Minimum Length Subarray Sorting Which Results
//          in Sorted Array
// TOPIC: Arrays, Two Pointers
// PATTERN: Boundary Detection + Min/Max Tracking
// DIFFICULTY: Medium
// APPROACH: Two Pointers (Two Directional Scans)
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Given an unsorted integer array, find the shortest continuous
// subarray such that sorting ONLY that subarray makes the
// entire array sorted in non-decreasing order.
//
// Return the STARTING and ENDING indices of that subarray.
//
// If the array is already sorted, return [0, 0].
//
// ---------------------------------------------------------------
// EXAMPLE 1:
//
// Input  : [0, 1, 15, 25, 6, 7, 30, 40, 50]
// Output : [2, 5]
//
// Subarray:
// [15, 25, 6, 7]
//
// After sorting:
// [0, 1, 6, 7, 15, 25, 30, 40, 50]
//
// ---------------------------------------------------------------
// EXAMPLE 2:
//
// Input  : [10, 12, 20, 30, 25, 40, 32, 31, 35, 50, 60]
// Output : [3, 8]
//
// Subarray:
// [30, 25, 40, 32, 31, 35]
//
// After sorting:
// [10, 12, 20, 25, 30, 31, 32, 35, 40, 50, 60]
//
// ---------------------------------------------------------------
// EXAMPLE 3:
//
// Input  : [1, 2, 3, 4]
// Output : [0, 0]
//
// Explanation:
// Array is already sorted.
//
// ---------------------------------------------------------------
// POINTERS AND VARIABLES:
//
// left     -> Starting boundary of unsorted subarray.
// right    -> Ending boundary of unsorted subarray.
// minValue -> Minimum element inside candidate subarray.
// maxValue -> Maximum element inside candidate subarray.
//
// ---------------------------------------------------------------
// ALGORITHM:
//
// STEP 1: Find first out-of-order position from LEFT to RIGHT.
//
// STEP 2: Find first out-of-order position from RIGHT to LEFT.
//
// STEP 3: Find minimum and maximum inside these boundaries.
//
// STEP 4: Expand LEFT if an earlier element is greater than min.
//
// STEP 5: Expand RIGHT if a later element is smaller than max.
//
// STEP 6: Return [left, right].
//
// ---------------------------------------------------------------
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1) auxiliary space
//
// ===============================================================

void main() {

  // EXAMPLE 1
  List<int> nums1 = [0, 1, 15, 25, 6, 7, 30, 40, 50];

  var result1 = minimumWindowSort(nums1);

  print("Example 1:");
  print("Input  : $nums1");
  print("Output : $result1");
  print("Subarray: ${nums1.sublist(result1[0], result1[1] + 1)}");

  print("");

  // EXAMPLE 2
  List<int> nums2 = [10, 12, 20, 30, 25, 40, 32, 31, 35, 50, 60];

  var result2 = minimumWindowSort(nums2);

  print("Example 2:");
  print("Input  : $nums2");
  print("Output : $result2");
  print("Subarray: ${nums2.sublist(result2[0], result2[1] + 1)}");

  print("");

  // EXAMPLE 3
  List<int> nums3 = [1, 2, 3, 4];

  var result3 = minimumWindowSort(nums3);

  print("Example 3:");
  print("Input  : $nums3");
  print("Output : $result3");
}

// ===============================================================
// SOLUTION: MINIMUM WINDOW SORT
// ===============================================================

List<int> minimumWindowSort(List<int> nums) {

  int n = nums.length;

  // -------------------------------------------------------------
  // STEP 1: FIND LEFT BOUNDARY
  // -------------------------------------------------------------

  // Initially, no unsorted position is found.
  int left = -1;

  // Traverse from LEFT to RIGHT.
  for (int i = 0; i < n - 1; i++) {

    // Check whether current element is greater than next element.
    if (nums[i] > nums[i + 1]) {

      // Found the first out-of-order position.
      left = i;

      // Stop searching.
      break;
    }
  }

  // If no out-of-order position exists,
  // the entire array is already sorted.
  if (left == -1) {
    return [0, 0];
  }

  // -------------------------------------------------------------
  // STEP 2: FIND RIGHT BOUNDARY
  // -------------------------------------------------------------

  // Initially, no ending position is found.
  int right = -1;

  // Traverse from RIGHT to LEFT.
  for (int i = n - 1; i > 0; i--) {

    // Check whether current element is smaller
    // than the previous element.
    if (nums[i] < nums[i - 1]) {

      // Found the first out-of-order position from the right.
      right = i;

      // Stop searching.
      break;
    }
  }

  // -------------------------------------------------------------
  // STEP 3: FIND MINIMUM AND MAXIMUM
  // -------------------------------------------------------------

  // Initialize minimum and maximum using nums[left].
  int minValue = nums[left];
  int maxValue = nums[left];

  // Traverse the candidate unsorted subarray.
  for (int i = left + 1; i <= right; i++) {

    // Update minimum value.
    if (nums[i] < minValue) {
      minValue = nums[i];
    }

    // Update maximum value.
    if (nums[i] > maxValue) {
      maxValue = nums[i];
    }
  }

  // -------------------------------------------------------------
  // STEP 4: EXPAND LEFT BOUNDARY
  // -------------------------------------------------------------

  // Check elements before the candidate subarray.
  for (int i = 0; i < left; i++) {

    // If an earlier element is greater than minValue,
    // it must also be included in the sorting window.
    if (nums[i] > minValue) {

      // Move left boundary to this index.
      left = i;

      // Stop after finding the first such element.
      break;
    }
  }

  // -------------------------------------------------------------
  // STEP 5: EXPAND RIGHT BOUNDARY
  // -------------------------------------------------------------

  // Check elements after the candidate subarray,
  // starting from the rightmost index.
  for (int i = n - 1; i > right; i--) {

    // If a later element is smaller than maxValue,
    // it must also be included in the sorting window.
    if (nums[i] < maxValue) {

      // Move right boundary to this index.
      right = i;

      // Stop after finding the first such element.
      break;
    }
  }

  // -------------------------------------------------------------
  // STEP 6: RETURN FINAL BOUNDARIES
  // -------------------------------------------------------------

  return [left, right];
}

// ===============================================================
// END OF FILE
// ===============================================================
