// ===============================================================
// FILE 01 — 01_two_sum_sorted.dart
// Pattern: Two Pointers — Opposite Directions
// ===============================================================
//
// Understand NUMBERS vs INDICES vs BOOL vs COUNT:
//
//   Array     : [2, 7, 11, 15]
//   Positions :  1  2   3   4
//   Target    : 9
//
//   NUMBERS : [2, 7]
//   INDICES : [1, 2]
//   BOOL    : true
//   COUNT   : 1
//
// This file covers INDICES and COUNT.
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
// 3. GFG — Count Pairs with Given Sum in Sorted Array
// ===============================================================
//
// Statement:
//   Given an integer target and a sorted integer array arr[],
//   find the number of pairs whose sum equals the target.
//
// Note:
//   - Pairs must have elements at distinct indices.
//   - Duplicate values at different indices are allowed.
//   - Return the total number of valid pairs.
//   - If no pair exists, return 0.
//
// Constraints:
//   2 <= arr.length <= 10^5
//   -10^5 <= arr[i], target <= 10^5
//
// Example 1:
//   Input  : arr = [-1, 1, 5, 5, 7], target = 6
//   Output : 3
//
//   Explanation:
//     -1 + 7 = 6
//      1 + 5 = 6
//      1 + 5 = 6
//
// Example 2:
//   Input  : arr = [1, 1, 1, 1], target = 2
//   Output : 6
//
//   Explanation:
//     Valid index pairs:
//     (0, 1), (0, 2), (0, 3)
//     (1, 2), (1, 3)
//     (2, 3)
//
// Example 3:
//   Input  : arr = [-1, 10, 10, 12, 15], target = 125
//   Output : 0
//
// Example 4:
//   Input  : arr = [1, 1, 5, 5, 5], target = 6
//   Output : 6
//
//   Explanation:
//     Occurrences of 1 = 2
//     Occurrences of 5 = 3
//     Total pairs = 2 * 3 = 6
//
// ===============================================================
// COMPARISON
// ===============================================================
//
// SAME:
//   - Array is already sorted.
//   - Cannot use the same index twice.
//   - Brute force uses nested loops.
//   - Optimal approach uses two pointers.
//
// DIFFERENCE:
//
//   LeetCode 167:
//     Return 1-based indices.
//     Exactly one solution guaranteed.
//
//   Custom GFG:
//     Return 1-based indices.
//     No pair -> [-1, -1].
//
//   GFG Count Pairs:
//     Return total count of valid pairs.
//     Duplicate pairs at distinct indices must be counted.
//     No pair -> 0.
//
// ===============================================================
// WHY TWO POINTERS?
// ===============================================================
//
// Array is already sorted.
//
//   sum < target -> left++
//   sum > target -> right--
//
//   sum == target:
//
//     INDICES -> Return indices.
//     COUNT   -> Count matching pairs and continue.
//
// If array is unsorted:
//   Sorting changes the original indices.
//
//   Return numbers / bool / count:
//     Sorting + Two Pointers is acceptable.
//
//   Return original indices:
//     Prefer HashMap (LeetCode 1).
//
// ===============================================================

void main() {
  // =============================================================
  // TEST CASES — RETURN INDICES
  // =============================================================

  List<List<dynamic>> indicesTests = [
    [[2, 7, 11, 15], 9],
    [[2, 3, 4], 6],
    [[-1, 0], -1],
    [[1, 3, 4, 6, 8, 11], 10],
    [[1, 2, 3], 10],
  ];

  print("========== RETURN INDICES ==========\n");

  for (var test in indicesTests) {
    List<int> arr = List<int>.from(test[0] as List);
    int target = test[1] as int;

    print("Input       : $arr, target = $target");
    print("Brute Force : ${bruteForceIndices(arr, target)}");
    print("Optimal     : ${optimalIndices(arr, target)}");
    print("");
  }

  // =============================================================
  // TEST CASES — COUNT PAIRS
  // =============================================================

  List<List<dynamic>> countTests = [
    [[-1, 1, 5, 5, 7], 6],
    [[1, 1, 1, 1], 2],
    [[-1, 10, 10, 12, 15], 125],
    [[1, 1, 5, 5, 5], 6],
  ];

  print("========== COUNT PAIRS ==========\n");

  for (var test in countTests) {
    List<int> arr = List<int>.from(test[0] as List);
    int target = test[1] as int;

    print("Input       : $arr, target = $target");
    print("Brute Force : ${bruteForceCountPairs(arr, target)}");
    print("Optimal     : ${optimalCountPairs(arr, target)}");
    print("");
  }
}

// ===============================================================
// PROBLEM 1 & 2 — RETURN INDICES
// LeetCode 167 + Custom GFG
// ===============================================================

// ===============================================================
// APPROACH 1 — BRUTE FORCE
//
// Time Complexity  : O(n²)
// Space Complexity : O(1)
//
// Works on sorted and unsorted arrays.
// ===============================================================

List<int> bruteForceIndices(List<int> arr, int target) {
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
//
// Time Complexity  : O(n)
// Space Complexity : O(1)
//
// Requires a sorted array.
// ===============================================================

List<int> optimalIndices(List<int> arr, int target) {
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
// PROBLEM 3 — COUNT PAIRS
// GFG — Count Pairs with Given Sum in Sorted Array
// ===============================================================

// ===============================================================
// APPROACH 1 — BRUTE FORCE
//
// Time Complexity  : O(n²)
// Space Complexity : O(1)
//
// Works on sorted and unsorted arrays.
//
// Instead of returning indices, increment count and continue.
// ===============================================================

int bruteForceCountPairs(List<int> arr, int target) {
  int n = arr.length;
  int count = 0;

  for (int i = 0; i < n; i++) {
    for (int j = i + 1; j < n; j++) {
      int sum = arr[i] + arr[j];

      if (sum == target) {
        count++;
      }
    }
  }

  return count;
}

// ===============================================================
// APPROACH 2 — OPTIMAL (TWO POINTERS)
//
// Time Complexity  : O(n)
// Space Complexity : O(1)
//
// Requires a sorted array.
//
// When sum == target, handle two cases:
//
// CASE 1: Both values are equal.
//
//   arr = [1, 1, 1, 1], target = 2
//
//   n = right - left + 1
//   n = 4
//
//   Total pairs = n * (n - 1) ~/ 2
//               = 4 * 3 ~/ 2
//               = 6
//
// CASE 2: Both values are different.
//
//   arr = [1, 1, 5, 5, 5], target = 6
//
//   leftCount  = 2
//   rightCount = 3
//
//   Total pairs = leftCount * rightCount
//               = 2 * 3
//               = 6
//
// ===============================================================

int optimalCountPairs(List<int> arr, int target) {
  int count = 0;
  int left = 0;
  int right = arr.length - 1;

  while (left < right) {
    int sum = arr[left] + arr[right];

    if (sum == target) {
      // CASE 1: Both values are equal.

      if (arr[left] == arr[right]) {
        int n = right - left + 1;

        count += n * (n - 1) ~/ 2;

        break;
      }

      // CASE 2: Both values are different.

      int leftValue = arr[left];
      int rightValue = arr[right];

      int leftCount = 0;
      int rightCount = 0;

      // Count duplicate values on the left.

      while (left <= right && arr[left] == leftValue) {
        leftCount++;
        left++;
      }

      // Count duplicate values on the right.

      while (right >= left && arr[right] == rightValue) {
        rightCount++;
        right--;
      }

      // Count all possible matching pairs.

      count += leftCount * rightCount;
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return count;
}

// ===============================================================
// OPTIMAL COUNT PAIRS — TRACE
// ===============================================================
//
// Input  : [-1, 1, 5, 5, 7]
// Target : 6
//
// Index  :   0  1  2  3  4
// Values :  -1  1  5  5  7
//
// Initial:
//   left = 0, right = 4, count = 0
//
// Iteration 1:
//
//   sum = -1 + 7 = 6
//
//   leftValue  = -1
//   rightValue = 7
//
//   leftCount  = 1
//   rightCount = 1
//
//   count = 0 + (1 * 1) = 1
//
//   left = 1, right = 3
//
// Iteration 2:
//
//   sum = 1 + 5 = 6
//
//   leftValue  = 1
//   rightValue = 5
//
//   leftCount  = 1
//   rightCount = 2
//
//   count = 1 + (1 * 2) = 3
//
//   left = 2, right = 1
//
// Loop ends because left < right is false.
//
// Return count = 3.
//
// ===============================================================
// RELATED PROBLEM VARIATIONS
// ===============================================================
//
// FILE 01 — 01_two_sum_sorted.dart
//           Return indices / count pairs.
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
