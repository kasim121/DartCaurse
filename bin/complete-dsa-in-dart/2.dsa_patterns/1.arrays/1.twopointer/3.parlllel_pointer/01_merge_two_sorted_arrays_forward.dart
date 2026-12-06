
// ===============================================================
// FILE: 01_merge_two_sorted_arrays_forward.dart
// PLATFORM: Standard DSA Practice
// PROBLEM: Merge Two Sorted Arrays
// TOPIC: Arrays, Two Pointers, Merge
// DIFFICULTY: Easy
// APPROACH: Forward Two Pointers + Third Array
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Given two integer arrays nums1 and nums2, both sorted in
// non-decreasing order, merge them into a single sorted array.
//
// Store the merged result in a NEW third array.
// Do not modify the original input arrays.
//
// ---------------------------------------------------------------
// EXAMPLE 1:
//
// Input:
// nums1 = [1, 3, 5]
// nums2 = [2, 4, 6]
//
// Output:
// [1, 2, 3, 4, 5, 6]
//
// ---------------------------------------------------------------
// EXAMPLE 2:
//
// Input:
// nums1 = [1, 2]
// nums2 = [3, 4, 5]
//
// Output:
// [1, 2, 3, 4, 5]
//
// ---------------------------------------------------------------
// EXAMPLE 3:
//
// Input:
// nums1 = [2, 4, 7, 10]
// nums2 = [2, 3]
//
// Output:
// [2, 2, 3, 4, 7, 10]
//
// ---------------------------------------------------------------
// POINTERS:
//
// i      -> Tracks current index of nums1.
// j      -> Tracks current index of nums2.
// merged -> Stores the final sorted array.
//
// ---------------------------------------------------------------
// TIME COMPLEXITY: O(n + m)
// AUXILIARY SPACE: O(n + m)
//
// n = nums1.length
// m = nums2.length
//
// ===============================================================

void main() {

  List<int> nums1 = [1, 3, 5];
  List<int> nums2 = [2, 4, 6];

  var result = mergeSortedArrays(nums1, nums2);

  print("Input  : nums1 = $nums1 , nums2 = $nums2");
  print("Output : $result");

}

// ===============================================================
// APPROACH: FORWARD TWO POINTERS
// ===============================================================

List<int> mergeSortedArrays(List<int> nums1, List<int> nums2) {

  // Pointer for nums1
  int i = 0;

  // Pointer for nums2
  int j = 0;

  // THIRD ARRAY: Stores merged elements
  List<int> merged = [];

  // -------------------------------------------------------------
  // STEP 1: COMPARE BOTH ARRAYS
  // -------------------------------------------------------------

  while (i < nums1.length && j < nums2.length) {

    if (nums1[i] < nums2[j]) {

      merged.add(nums1[i]);

      i++;

    } else {

      merged.add(nums2[j]);

      j++;

    }
  }

  // -------------------------------------------------------------
  // STEP 2: COPY REMAINING ELEMENTS FROM nums1
  // -------------------------------------------------------------

  while (i < nums1.length) {

    merged.add(nums1[i]);

    i++;

  }

  // -------------------------------------------------------------
  // STEP 3: COPY REMAINING ELEMENTS FROM nums2
  // -------------------------------------------------------------

  while (j < nums2.length) {

    merged.add(nums2[j]);

    j++;

  }

  return merged;
}

// ===============================================================
// END OF FILE
// ===============================================================
