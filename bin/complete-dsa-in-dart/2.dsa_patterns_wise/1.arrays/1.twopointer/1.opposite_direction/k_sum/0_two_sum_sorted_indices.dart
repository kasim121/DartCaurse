// ===============================================================
// FILE 01 — 01_two_sum_sorted_indices.dart
// Pattern: Two Pointers — Opposite Directions
// ===============================================================
//
// Understand NUMBERS vs INDICES vs BOOL:
//
//   Array     : [2, 7, 11, 15]
//   Positions :  1  2   3   4
//   Target    : 9
//
//   NUMBERS : [2, 7]
//   INDICES : [1, 2]  ← THIS FILE
//   BOOL    : true
//
// ===============================================================
// 1. LeetCode 167 — Two Sum II - Input Array Is Sorted
// Difficulty: Medium
// ===============================================================
//
// Statement:
//   Given a 1-indexed integer array numbers that is already
//   sorted in non-decreasing order, find two numbers whose
//   sum equals the target.
//
//   Return their 1-based indices [index1, index2].
//
// Constraints:
//   - Array is already sorted.
//   - Exactly one solution is guaranteed.
//   - Cannot use the same element twice.
//   - Must use constant extra space.
//
// Example 1:
//   Input  : numbers = [2, 7, 11, 15], target = 9
//   Output : [1, 2]
//
// Example 2:
//   Input  : numbers = [2, 3, 4], target = 6
//   Output : [1, 3]
//
// Example 3:
//   Input  : numbers = [-1, 0], target = -1
//   Output : [1, 2]
//
// ===============================================================
// 2. GFG — Two Sum - Pair Sum in Sorted Array
// Custom indices-based variation of the boolean problem
// ===============================================================
//
// Statement:
//   Given a sorted integer array and a target, find two
//   elements whose sum equals the target.
//
//   Return their 1-based indices.
//   If no pair exists, return [-1, -1].
//
// Example 1:
//   Input  : arr = [2, 7, 11, 15], target = 9
//   Output : [1, 2]
//
// Example 2:
//   Input  : arr = [1, 3, 4, 6, 8, 11], target = 10
//   Output : [3, 4]
//
// Example 3:
//   Input  : arr = [1, 2, 3], target = 10
//   Output : [-1, -1]
//
// ===============================================================
// COMPARISON
// ===============================================================
//
// SAME:
//   - Sorted array
//   - Return 1-based indices
//   - Cannot use the same element twice
//   - Same brute-force approach
//   - Same optimal two-pointer approach
//
// DIFFERENCE:
//   LeetCode 167 : Exactly one solution guaranteed.
//   Custom GFG   : Pair may not exist.
//
// ===============================================================
// WHY TWO POINTERS?
// ===============================================================
//
// Array is already sorted.
//
//   sum == target → Return indices.
//   sum < target  → left++
//   sum > target  → right--
//
// Return 1-based indices:
//   [left + 1, right + 1]
//
// If array is unsorted:
//   Sorting changes the original indices.
//
//   Return numbers / bool:
//     Sorting + Two Pointers is acceptable.
//
//   Return original indices:
//     Prefer HashMap (LeetCode 1).
//
// ===============================================================

void main() {
  List<List<dynamic>> tests = [
    // LeetCode 167 examples
    [
      [2, 7, 11, 15],
      9,
    ],
    [
      [2, 3, 4],
      6,
    ],
    [
      [-1, 0],
      -1,
    ],

    // Custom GFG examples
    [
      [1, 3, 4, 6, 8, 11],
      10,
    ],
    [
      [1, 2, 3],
      10,
    ],
  ];

  for (var test in tests) {
    List<int> arr = List<int>.from(test[0] as List);
    int target = test[1] as int;

    print("Input       : $arr, target = $target");
    print("Brute Force : ${bruteForce(arr, target)}");
    print("Optimal     : ${optimal(arr, target)}");
    print("");
  }
}

// ===============================================================
// APPROACH 1 — BRUTE FORCE
// Applicable to both problem variations.
//
// Time Complexity  : O(n²)
// Space Complexity : O(1)
//
// Works on sorted and unsorted arrays.
// ===============================================================

List<int> bruteForce(List<int> arr, int target) {
  int n = arr.length;

  for (int i = 0; i < n; i++) {
    for (int j = i + 1; j < n; j++) {
      int sum = arr[i] + arr[j];

      if (sum == target) {
        return [i + 1, j + 1];
      }
    }
  }

  return [-1, -1];
}

// ===============================================================
// APPROACH 2 — OPTIMAL (TWO POINTERS)
// Applicable to both problem variations.
//
// Time Complexity  : O(n)
// Space Complexity : O(1)
//
// Requires a sorted array.
// ===============================================================

List<int> optimal(List<int> arr, int target) {
  int left = 0;
  int right = arr.length - 1;

  while (left < right) {
    int sum = arr[left] + arr[right];

    if (sum == target) {
      return [left + 1, right + 1];
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return [-1, -1];
}

// ===============================================================
// RELATED PROBLEM VARIATIONS
// ===============================================================
//
// FILE 02 — 02_two_sum_unsorted_bool.dart
//           Return true / false.
//
// FILE 03 — 03_two_sum_unsorted_numbers.dart
//           Return actual numbers.
//
// HASHMAP — 01_two_sum_unsorted_indices.dart
//           LeetCode 1 — Two Sum.
//           Return original 0-based indices.
//
// ===============================================================
