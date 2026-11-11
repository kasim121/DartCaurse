
// ===============================================================
// FILE: 02_merge_sorted_array_in_place_backward.dart
// PLATFORM: LeetCode
// PROBLEM: 88. Merge Sorted Array
// TOPIC: Arrays, Two Pointers, Merge
// DIFFICULTY: Easy
// APPROACH: Backward Two Pointers (In-Place)
// ===============================================================
//
// PROBLEM STATEMENT:
//
// You are given two integer arrays nums1 and nums2, sorted in
// non-decreasing order, and two integers m and n, representing
// the number of elements in nums1 and nums2 respectively.
//
// Merge nums1 and nums2 into a single array sorted in
// non-decreasing order.
//
// The final sorted array should NOT be returned.
// Instead, it should be stored inside nums1.
//
// To accommodate this:
//
// - nums1 has a length of m + n.
// - The first m elements of nums1 are valid.
// - The last n elements are set to 0 and should be ignored.
// - nums2 contains n valid elements.
//
// ---------------------------------------------------------------
// EXAMPLE 1:
//
// Input:
// nums1 = [1, 2, 3, 0, 0, 0]
// m = 3
// nums2 = [2, 5, 6]
// n = 3
//
// Output:
// [1, 2, 2, 3, 5, 6]
//
// ---------------------------------------------------------------
// EXAMPLE 2:
//
// Input:
// nums1 = [1]
// m = 1
// nums2 = []
// n = 0
//
// Output:
// [1]
//
// ---------------------------------------------------------------
// EXAMPLE 3:
//
// Input:
// nums1 = [0]
// m = 0
// nums2 = [1]
// n = 1
//
// Output:
// [1]
//
// ---------------------------------------------------------------
// CONSTRAINTS:
//
// nums1.length == m + n
// nums2.length == n
// 0 <= m, n <= 200
// 1 <= m + n <= 200
// -10^9 <= nums1[i], nums2[j] <= 10^9
//
// ---------------------------------------------------------------
// POINTERS:
//
// i     -> Last valid element of nums1.
// j     -> Last element of nums2.
// write -> Last available position in nums1.
//
// INITIALIZATION:
//
// i     = m - 1
// j     = n - 1
// write = m + n - 1
//
// ---------------------------------------------------------------
// WHY START FROM THE BACK?
//
// Writing from the front can overwrite unprocessed elements
// of nums1.
//
// Therefore, compare the largest remaining elements and
// place the larger element at the back.
//
// ---------------------------------------------------------------
// TIME COMPLEXITY: O(m + n)
// AUXILIARY SPACE: O(1)
//
// ===============================================================

void main() {

  List<int> nums1 = [1, 2, 3, 0, 0, 0];
  List<int> nums2 = [2, 5, 6];

  int m = 3;
  int n = 3;

  print("Input  : nums1 = $nums1 , m = $m");
  print("         nums2 = $nums2 , n = $n");

  mergeInPlace(nums1, m, nums2, n);

  print("Output : $nums1");

}

// ===============================================================
// APPROACH: BACKWARD TWO POINTERS
// ===============================================================

void mergeInPlace(
  List<int> nums1,
  int m,
  List<int> nums2,
  int n,
) {

  // Last valid element of nums1
  int i = m - 1;

  // Last element of nums2
  int j = n - 1;

  // Last available position in nums1
  int write = m + n - 1;

  // -------------------------------------------------------------
  // STEP 1: COMPARE BOTH ARRAYS FROM THE BACK
  // -------------------------------------------------------------

  while (i >= 0 && j >= 0) {

    if (nums1[i] > nums2[j]) {

      nums1[write] = nums1[i];

      i--;

    } else {

      nums1[write] = nums2[j];

      j--;

    }

    write--;

  }

  // -------------------------------------------------------------
  // STEP 2: COPY REMAINING ELEMENTS FROM nums2
  // -------------------------------------------------------------

  while (j >= 0) {

    nums1[write] = nums2[j];

    j--;

    write--;

  }

  // -------------------------------------------------------------
  // STEP 3: NO NEED TO COPY REMAINING nums1 ELEMENTS
  // -------------------------------------------------------------

  // Remaining nums1 elements are already in their correct
  // positions.

}

// ===============================================================
// END OF FILE
// ===============================================================
