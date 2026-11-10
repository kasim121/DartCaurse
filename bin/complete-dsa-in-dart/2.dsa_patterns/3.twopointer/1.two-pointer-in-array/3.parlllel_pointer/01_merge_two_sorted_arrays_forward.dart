
// ===============================================================
// FILE: 01_merge_two_sorted_arrays_forward.dart
// TOPIC: Two Pointers, Merge Concepts
// DIFFICULTY: Easy
// APPROACH: Forward Two Pointers
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Given two sorted arrays, merge them into a single sorted array.
//
// IMPORTANT CONCEPT:
//
// - Both input arrays are already sorted.
// - Create a THIRD array to store the merged result.
// - Start both pointers from index 0.
// - Compare the current elements.
// - Add the smaller element to the result.
// - Move the pointer of the selected array.
// - Copy remaining elements after one array is exhausted.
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
// POINTERS:
//
// i     -> Tracks current index of nums1.
// j     -> Tracks current index of nums2.
// merged -> Stores the final sorted array.
//
// ---------------------------------------------------------------
// TIME COMPLEXITY: O(m + n)
// SPACE COMPLEXITY: O(m + n)
//
// m = nums1.length
// n = nums2.length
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

  // Continue while both arrays have unprocessed elements
  while (i < nums1.length && j < nums2.length) {

    // Compare current elements of both arrays
    if (nums1[i] < nums2[j]) {

      // nums1[i] is smaller
      // Add it to the third array
      merged.add(nums1[i]);

      // Move nums1 pointer forward
      i++;

    } else {

      // nums2[j] is smaller or equal
      // Add it to the third array
      merged.add(nums2[j]);

      // Move nums2 pointer forward
      j++;
    }
  }

  // -------------------------------------------------------------
  // STEP 2: COPY REMAINING ELEMENTS FROM nums1
  // -------------------------------------------------------------

  // If nums2 finishes first, nums1 may have elements remaining
  while (i < nums1.length) {

    // Add remaining nums1 element
    merged.add(nums1[i]);

    // Move nums1 pointer forward
    i++;
  }

  // -------------------------------------------------------------
  // STEP 3: COPY REMAINING ELEMENTS FROM nums2
  // -------------------------------------------------------------

  // If nums1 finishes first, nums2 may have elements remaining
  while (j < nums2.length) {

    // Add remaining nums2 element
    merged.add(nums2[j]);

    // Move nums2 pointer forward
    j++;
  }

  // Return the third array
  return merged;
}

// ===============================================================
// END OF FILE
// ===============================================================
