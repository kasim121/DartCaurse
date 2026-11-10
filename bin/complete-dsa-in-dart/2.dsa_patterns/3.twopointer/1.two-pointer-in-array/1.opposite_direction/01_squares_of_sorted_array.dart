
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

  // APPROACH 1: DIRECT TWO POINTERS
  List<int> result1 = sortedSquaresTwoPointers(nums);

  // APPROACH 2: SPLIT + SQUARE + REVERSE + MERGE
  List<int> result2 = sortedSquaresMergeApproach(nums);

  print("Input                  : $nums");
  print("Direct Two Pointers    : $result1");
  print("Split + Merge          : $result2");
}

// ===============================================================
// APPROACH 1: DIRECT TWO POINTERS
// RECOMMENDED PRIMARY SOLUTION
// ===============================================================
//
// LOGIC:
//
// 1. Initialize left at the first index.
// 2. Initialize right at the last index.
// 3. Compare squares of both ends.
// 4. Place the larger square at the end of result.
// 5. Move the corresponding pointer.
// 6. Decrease write index.
// 7. Repeat until left crosses right.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// ===============================================================

List<int> sortedSquaresTwoPointers(List<int> nums) {

  // Initialize pointers
  int left = 0;
  int right = nums.length - 1;

  // Create result array with fixed length
  List<int> result = List.filled(nums.length, 0);

  // Start filling result from the last index
  int write = nums.length - 1;

  // Continue until all elements are processed
  while (left <= right) {

    // Calculate squares of both ends
    int leftSq = nums[left] * nums[left];
    int rightSq = nums[right] * nums[right];

    // Compare both squares
    if (leftSq > rightSq) {

      // Place larger square at the back
      result[write] = leftSq;

      // Move left pointer forward
      left++;

    } else {

      // Place larger (or equal) square at the back
      result[write] = rightSq;

      // Move right pointer backward
      right--;
    }

    // Move result index backward
    write--;
  }

  return result;
}

// ===============================================================
// APPROACH 2: SPLIT + SQUARE + REVERSE + MERGE
// TUTOR'S SOLUTION
// ===============================================================
//
// LOGIC:
//
// 1. Separate negative and non-negative numbers.
// 2. Square both lists.
// 3. Reverse the negative squares.
// 4. Merge both sorted lists.
// 5. Return the merged result.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
//
// ===============================================================

List<int> sortedSquaresMergeApproach(List<int> nums) {

  // Create separate lists
  List<int> neg = [];
  List<int> pos = [];

  // -------------------------------------------------------------
  // STEP 1: SEPARATE NEGATIVE AND NON-NEGATIVE NUMBERS
  // -------------------------------------------------------------

  for (int num in nums) {

    if (num < 0) {

      // Store negative number
      neg.add(num);

    } else {

      // Store zero or positive number
      pos.add(num);
    }
  }

  // -------------------------------------------------------------
  // CASE 1: ONLY NON-NEGATIVE NUMBERS
  // -------------------------------------------------------------

  if (neg.isEmpty) {

    // Square every element in pos
    for (int i = 0; i < pos.length; i++) {
      pos[i] = pos[i] * pos[i];
    }

    return pos;
  }

  // -------------------------------------------------------------
  // CASE 2: ONLY NEGATIVE NUMBERS
  // -------------------------------------------------------------

  if (pos.isEmpty) {

    // Square every element in neg
    for (int i = 0; i < neg.length; i++) {
      neg[i] = neg[i] * neg[i];
    }

    // Reverse to get ascending order
    neg = neg.reversed.toList();

    return neg;
  }

  // -------------------------------------------------------------
  // CASE 3: BOTH NEGATIVE AND NON-NEGATIVE NUMBERS EXIST
  // -------------------------------------------------------------

  // STEP 2: SQUARE NEGATIVE NUMBERS
  for (int i = 0; i < neg.length; i++) {
    neg[i] = neg[i] * neg[i];
  }

  // STEP 3: REVERSE NEGATIVE SQUARES
  // Example: [16, 1] becomes [1, 16]
  neg = neg.reversed.toList();

  // STEP 4: SQUARE NON-NEGATIVE NUMBERS
  for (int i = 0; i < pos.length; i++) {
    pos[i] = pos[i] * pos[i];
  }

  // Both lists are now sorted in ascending order.

  // STEP 5: INITIALIZE MERGE POINTERS
  int n1 = neg.length;
  int n2 = pos.length;

  int i = 0;   // Pointer for neg
  int j = 0;   // Pointer for pos
  int id = 0;  // Pointer for result

  // Create final result array
  List<int> result = List.filled(n1 + n2, 0);

  // STEP 6: MERGE BOTH SORTED LISTS
  while (i < n1 && j < n2) {

    // Compare current elements
    if (neg[i] <= pos[j]) {

      // Copy smaller element from neg
      result[id] = neg[i];

      // Move neg pointer
      i++;

    } else {

      // Copy smaller element from pos
      result[id] = pos[j];

      // Move pos pointer
      j++;
    }

    // Move result pointer
    id++;
  }

  // STEP 7: COPY REMAINING NEGATIVE SQUARES
  while (i < n1) {

    result[id] = neg[i];

    i++;
    id++;
  }

  // STEP 8: COPY REMAINING POSITIVE SQUARES
  while (j < n2) {

    result[id] = pos[j];

    j++;
    id++;
  }

  return result;
}

// ===============================================================
// END OF FILE
// ===============================================================
