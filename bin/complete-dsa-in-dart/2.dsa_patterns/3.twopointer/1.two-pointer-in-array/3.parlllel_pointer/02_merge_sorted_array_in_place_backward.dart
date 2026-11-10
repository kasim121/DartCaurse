
// ===============================================================
// FILE: 02_merge_sorted_array_in_place_backward.dart
// PLATFORM: LeetCode
// PROBLEM: 88. Merge Sorted Array
// TOPIC: Two Pointers, Merge Concepts
// DIFFICULTY: Easy
// APPROACH: Backward Two Pointers (In-Place)
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Given two sorted arrays nums1 and nums2,
// merge nums2 into nums1 as one sorted array.
//
// IMPORTANT:
//
// - nums1 has enough extra capacity at the end.
// - First m elements of nums1 are valid.
// - Remaining positions in nums1 are empty space (represented by 0).
// - nums2 contains n valid elements.
// - Do NOT create a third result array.
// - Modify nums1 directly.
//
// ---------------------------------------------------------------
// EXAMPLE 1:
//
// Input:
// nums1 = [1, 2, 3, 0, 0, 0], m = 3
// nums2 = [2, 5, 6],          n = 3
//
// Output:
// nums1 = [1, 2, 2, 3, 5, 6]
//
// ---------------------------------------------------------------
// EXAMPLE 2:
//
// Input:
// nums1 = [1], m = 1
// nums2 = [],  n = 0
//
// Output:
// nums1 = [1]
//
// ---------------------------------------------------------------
// POINTERS:
//
// i     -> Last valid element of nums1.
// j     -> Last element of nums2.
// write -> Last available position in nums1.
//
// ---------------------------------------------------------------
// WHY START FROM THE BACK?
//
// nums1 already contains valid elements at the beginning.
// If we write from the front, we may overwrite elements
// that we still need to compare.
//
// Therefore:
// - Compare the largest remaining elements.
// - Write the larger element at the back.
// - Move pointers backward.
//
// ---------------------------------------------------------------
// TIME COMPLEXITY: O(m + n)
// SPACE COMPLEXITY: O(1) auxiliary space
//
// ===============================================================

void main() {
  List<int> nums1 = [1, 2, 3, 0, 0, 0];
  List<int> nums2 = [2, 5, 6];

  print("Input  : nums1 = $nums1 , nums2 = $nums2");

  mergeInPlace(nums1, 3, nums2, 3);

  print("Output : $nums1");
}

// ===============================================================
// APPROACH: BACKWARD TWO POINTERS
// ===============================================================

void mergeInPlace(List<int> nums1, int m, List<int> nums2, int n) {

  // Pointer at the last VALID element of nums1
  int i = m - 1;

  // Pointer at the last element of nums2
  int j = n - 1;

  // Pointer at the last available position of nums1
  int write = m + n - 1;

  // -------------------------------------------------------------
  // STEP 1: COMPARE BOTH ARRAYS FROM THE BACK
  // -------------------------------------------------------------

  // Continue while both arrays have unprocessed elements
  while (i >= 0 && j >= 0) {

    // Compare the largest remaining elements
    if (nums1[i] > nums2[j]) {

      // nums1[i] is larger
      // Write it at the last available position
      nums1[write] = nums1[i];

      // Move nums1 pointer backward
      i--;

    } else {

      // nums2[j] is larger or equal
      // Write it at the last available position
      nums1[write] = nums2[j];

      // Move nums2 pointer backward
      j--;
    }

    // Move write pointer backward
    write--;
  }

  // -------------------------------------------------------------
  // STEP 2: COPY REMAINING ELEMENTS FROM nums2
  // -------------------------------------------------------------

  // If nums1 finishes first, nums2 may have elements remaining
  while (j >= 0) {

    // Copy remaining nums2 element into nums1
    nums1[write] = nums2[j];

    // Move nums2 pointer backward
    j--;

    // Move write pointer backward
    write--;
  }

  // -------------------------------------------------------------
  // STEP 3: NO NEED TO COPY REMAINING nums1 ELEMENTS
  // -------------------------------------------------------------

  // If nums2 finishes first:
  // Remaining nums1 elements are already in their correct positions.
  //
  // Therefore, no additional loop is required.

  // nums1 now contains the complete sorted array.
}

// ===============================================================
// END OF FILE
// ===============================================================
