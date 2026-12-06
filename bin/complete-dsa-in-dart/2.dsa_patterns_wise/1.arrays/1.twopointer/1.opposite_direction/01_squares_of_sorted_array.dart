
// ===============================================================
// FILE: squares_of_sorted_array.dart
// PLATFORM: LeetCode
// PROBLEM: 977. Squares of a Sorted Array
// TOPIC: Arrays, Two Pointers, Merge
// DIFFICULTY: Easy
// APPROACH:
// 1. Direct Two Pointers (Optimal)
// 2. Split + Square + Reverse + Merge (Tutor's Approach)
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Given an integer array nums sorted in non-decreasing order,
// return an array of the squares of each number,
// also sorted in non-decreasing order.
//
// IMPORTANT:
// - The input array is already sorted.
// - It can contain negative numbers, zero and positive numbers.
// - The output must also be sorted.
//
// ---------------------------------------------------------------
// EXAMPLE 1:
//
// Input:  nums = [-4, -1, 0, 3, 10]
// Output: [0, 1, 9, 16, 100]
//
// ---------------------------------------------------------------
// EXAMPLE 2:
//
// Input:  nums = [-7, -3, 2, 3, 11]
// Output: [4, 9, 9, 49, 121]
//
// ---------------------------------------------------------------
// CONSTRAINTS:
//
// 1 <= nums.length <= 10^4
// -10^4 <= nums[i] <= 10^4
// nums is sorted in non-decreasing order.
//
// ===============================================================


void main() {
  List<int> nums = [-4, -1, 0, 3, 10];

  List<int> res1 = sortedSquaresTwoPointers(nums);
  List<int> res2 = sortedSquaresMergeApproach(nums);

  print("Input               : $nums");
  print("Two Pointers        : $res1");
  print("Split + Merge       : $res2");
}

// ===============================================================
// APPROACH 1: TWO POINTERS
// TIME: O(n) | SPACE: O(n)
// ===============================================================

List<int> sortedSquaresTwoPointers(List<int> nums) {
  int left = 0;
  int right = nums.length - 1;

  List<int> res = List.filled(nums.length, 0);

  int k = nums.length - 1;

  while (left <= right) {
    int lSq = nums[left] * nums[left];
    int rSq = nums[right] * nums[right];

    if (lSq > rSq) {
      res[k] = lSq;
      left++;
    } else {
      res[k] = rSq;
      right--;
    }

    k--;
  }

  return res;
}

// ===============================================================
// APPROACH 2: SPLIT + SQUARE + REVERSE + MERGE
// TIME: O(n) | SPACE: O(n)
// ===============================================================

List<int> sortedSquaresMergeApproach(List<int> nums) {
  List<int> neg = [];
  List<int> pos = [];

  // STEP 1: SPLIT
  for (int num in nums) {
    if (num < 0) {
      neg.add(num);
    } else {
      pos.add(num);
    }
  }

  // STEP 2: SQUARE NEGATIVE NUMBERS
  for (int i = 0; i < neg.length; i++) {
    neg[i] = neg[i] * neg[i];
  }

  // STEP 3: REVERSE NEGATIVE SQUARES
  neg = neg.reversed.toList();

  // STEP 4: SQUARE NON-NEGATIVE NUMBERS
  for (int i = 0; i < pos.length; i++) {
    pos[i] = pos[i] * pos[i];
  }

  // STEP 5: INITIALIZE POINTERS
  int i = 0;
  int j = 0;
  int k = 0;

  List<int> res = List.filled(nums.length, 0);

  // STEP 6: MERGE
  while (i < neg.length && j < pos.length) {
    if (neg[i] <= pos[j]) {
      res[k] = neg[i];
      i++;
    } else {
      res[k] = pos[j];
      j++;
    }

    k++;
  }

  // STEP 7: COPY REMAINING NEGATIVE SQUARES
  while (i < neg.length) {
    res[k] = neg[i];
    i++;
    k++;
  }

  // STEP 8: COPY REMAINING NON-NEGATIVE SQUARES
  while (j < pos.length) {
    res[k] = pos[j];
    j++;
    k++;
  }

  return res;
}
