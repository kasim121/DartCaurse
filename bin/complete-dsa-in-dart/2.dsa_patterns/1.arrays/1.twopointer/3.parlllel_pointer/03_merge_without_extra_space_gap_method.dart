
// ===============================================================
// FILE: 03_merge_without_extra_space_gap_method.dart
// PLATFORM: GeeksforGeeks
// PROBLEM: Merge Without Extra Space
// TOPIC: Arrays, Two Pointers, Sorting
// DIFFICULTY: Medium
// APPROACH: Gap Method (Shell Sort Technique)
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Given two sorted arrays a[] and b[] of sizes n and m
// respectively, merge them in sorted order without using
// any extra space.
//
// Modify a[] so that it contains the first n smallest
// elements and modify b[] so that it contains the remaining
// m largest elements.
//
// Both arrays must remain sorted in non-decreasing order.
//
// ---------------------------------------------------------------
// EXAMPLE 1:
//
// Input:
// a = [2, 4, 7, 10]
// b = [2, 3]
//
// Output:
// a = [2, 2, 3, 4]
// b = [7, 10]
//
// Explanation:
// Combined sorted array:
// [2, 2, 3, 4, 7, 10]
//
// ---------------------------------------------------------------
// EXAMPLE 2:
//
// Input:
// a = [1, 5, 9, 10, 15, 20]
// b = [2, 3, 8, 13]
//
// Output:
// a = [1, 2, 3, 5, 8, 9]
// b = [10, 13, 15, 20]
//
// Explanation:
// Combined sorted array:
// [1, 2, 3, 5, 8, 9, 10, 13, 15, 20]
//
// ---------------------------------------------------------------
// EXAMPLE 3:
//
// Input:
// a = [0, 1]
// b = [2, 3]
//
// Output:
// a = [0, 1]
// b = [2, 3]
//
// Explanation:
// Combined sorted array:
// [0, 1, 2, 3]
//
// ---------------------------------------------------------------
// CONSTRAINTS:
//
// 1 <= a.length, b.length <= 10^5
// 0 <= a[i], b[i] <= 10^7
//
// ---------------------------------------------------------------
// IMPORTANT:
//
// - Do not create a third array.
// - Do not use extra sorting storage.
// - Modify the original arrays.
// - Keep both arrays sorted.
// - The first array must contain the n smallest elements.
// - The second array must contain the remaining m elements.
//
// ---------------------------------------------------------------
// GAP METHOD CONCEPT:
//
// 1. Consider both arrays as one virtual combined array.
// 2. Calculate the initial gap = ceil((n + m) / 2).
// 3. Compare elements separated by the gap.
// 4. Swap them if they are in the wrong order.
// 5. Reduce the gap using ceil(gap / 2).
// 6. Continue until the gap becomes zero.
//
// ---------------------------------------------------------------
// POINTERS:
//
// i   -> First element being compared.
// j   -> Second element being compared (i + gap).
// gap -> Distance between the two pointers.
//
// ---------------------------------------------------------------
// TIME COMPLEXITY:
// O((n + m) * log(n + m))
//
// AUXILIARY SPACE:
// O(1)
//
// ===============================================================

void main() {

  // Example 1
  List<int> a = [2, 4, 7, 10];
  List<int> b = [2, 3];

  print("Before merging:");
  print("a = $a");
  print("b = $b");

  mergeWithoutExtraSpace(a, b);

  print("\nAfter merging:");
  print("a = $a");
  print("b = $b");

}

// ===============================================================
// APPROACH: GAP METHOD
// ===============================================================

void mergeWithoutExtraSpace(List<int> a, List<int> b) {

  int n = a.length;
  int m = b.length;

  int totalLength = n + m;

  // -------------------------------------------------------------
  // STEP 1: INITIALIZE GAP
  // -------------------------------------------------------------

  // Initial gap = ceil(totalLength / 2)
  int gap = (totalLength + 1) ~/ 2;

  // -------------------------------------------------------------
  // STEP 2: PROCESS ELEMENTS WHILE GAP IS GREATER THAN ZERO
  // -------------------------------------------------------------

  while (gap > 0) {

    // First pointer
    int i = 0;

    // Second pointer
    int j = gap;

    // -----------------------------------------------------------
    // STEP 3: COMPARE ELEMENTS SEPARATED BY GAP
    // -----------------------------------------------------------

    while (j < totalLength) {

      // CASE 1: BOTH POINTERS ARE IN ARRAY a
      if (i < n && j < n) {

        if (a[i] > a[j]) {

          int temp = a[i];
          a[i] = a[j];
          a[j] = temp;

        }

      }

      // CASE 2: FIRST POINTER IN a, SECOND POINTER IN b
      else if (i < n && j >= n) {

        if (a[i] > b[j - n]) {

          int temp = a[i];
          a[i] = b[j - n];
          b[j - n] = temp;

        }

      }

      // CASE 3: BOTH POINTERS ARE IN ARRAY b
      else {

        if (b[i - n] > b[j - n]) {

          int temp = b[i - n];
          b[i - n] = b[j - n];
          b[j - n] = temp;

        }

      }

      // Move both pointers forward
      i++;
      j++;

    }

    // -----------------------------------------------------------
    // STEP 4: REDUCE GAP
    // -----------------------------------------------------------

    if (gap == 1) {

      gap = 0;

    } else {

      // Next gap = ceil(gap / 2)
      gap = (gap + 1) ~/ 2;

    }

  }

}

// ===============================================================
// END OF FILE
// ===============================================================
