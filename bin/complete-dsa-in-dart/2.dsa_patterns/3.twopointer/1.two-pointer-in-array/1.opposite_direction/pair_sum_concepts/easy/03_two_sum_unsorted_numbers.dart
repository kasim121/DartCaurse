// ===============================================================
// 🔹 FILE 03 — 03_two_sum_unsorted_numbers.dart
//     unsorted Two Sum  →  returns NUMBERS  (not indices)
// ===============================================================
//
// Understand NUMBERS vs INDICES vs BOOL with one example:
//
//   arr           :  [  2,  7, 11, 15 ]
//   target        :  9
//
//   NUMBERS  (values)     =  2 and 7     ← THIS FILE
//   INDICES  (positions)  =  1 and 2     ← file 01
//   BOOL     (exists?)    =  true        ← file 02
//
//   This file output : [2, 7]
//
//   GFG: 2 Sum - Find a pair with given sum
//
//   Array is NOT sorted.
//   Return any one pair of numbers that add up to target.
//   No pair → []
//
//   We sort a copy, then two pointer. Sorting is OK because
//   this question asks for VALUES, not original indices.
//
// Related, but NOT this file:
//   FILE 01  01_two_sum_sorted_indices.dart
//            already sorted, return 1-based INDICES
//   FILE 02  02_two_sum_unsorted_bool.dart
//            unsorted, return BOOL  (true/false)
//   HashMap  6.hashmap/.../01_two_sum_unsorted_indices.dart
//            LeetCode 1 → original 0-based indices
//
// ===============================================================
//
// Statement (GFG):
//   Given an array of integers arr[] and an integer target,
//   find a pair of two numbers such that they add up to target.
//   You cannot use the same element twice.
//   If no such pair exists, return an empty array.
//
// ===============================================================
//
// Example 1:
//   Input  : arr[] = [2, 9, 10, 4, 15] , target = 12
//   Output : [2, 10]
//   Explanation: 2 + 10 = 12
//
// Example 2:
//   Input  : arr[] = [3, 2, 4] , target = 8
//   Output : []
//   Explanation: no pair sums to 8
//
// ===============================================================
//
// Array is NOT sorted.
// We need the NUMBERS, so we CAN sort, then two pointer.
// Sorting is OK here because original indices are not required.
//
// If the question asked for original indices → do NOT sort,
// use HashMap (LeetCode 1 Two Sum).
//
// ===============================================================

void main() {
  List<List<dynamic>> tests = [
    [
      [2, 9, 10, 4, 15],
      12,
    ],
    [
      [3, 2, 4],
      8,
    ],
    [
      [0, -1, 2, -3, 1],
      -2,
    ],
  ];

  for (var test in tests) {
    List<int> arr = List<int>.from(test[0] as List);
    int target = test[1] as int;
    print("Input  : $arr , target = $target");
    print("Output : ${findPairWithSum(arr, target)}\n");
  }
}

List<int> findPairWithSum(List<int> arr, int target) {
  if (arr.length < 2) {
    return [];
  }

  List<int> nums = [...arr];
  nums.sort();

  int left = 0;
  int right = nums.length - 1;

  while (left < right) {
    int sum = nums[left] + nums[right];

    if (sum == target) {
      return [nums[left], nums[right]];
    } else if (sum < target) {
      left++;
    } else {
      right--;
    }
  }

  return [];
}
