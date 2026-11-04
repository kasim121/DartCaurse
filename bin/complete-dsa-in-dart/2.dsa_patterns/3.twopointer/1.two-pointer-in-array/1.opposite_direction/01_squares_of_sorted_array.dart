
// ===============================================================
// FILE: squares_of_sorted_array.dart
// PLATFORM: LeetCode
// PROBLEM: 977. Squares of a Sorted Array
// TOPIC: Arrays, Two Pointers
// DIFFICULTY: Easy
// APPROACH: Two Pointers (Optimal)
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
// Explanation:
// Squares = [16, 1, 0, 9, 100]
// Sorted   = [0, 1, 9, 16, 100]
//
// ---------------------------------------------------------------
// EXAMPLE 2:
//
// Input:  nums = [-7, -3, 2, 3, 11]
// Output: [4, 9, 9, 49, 121]
//
// Explanation:
// Squares = [49, 9, 4, 9, 121]
// Sorted   = [4, 9, 9, 49, 121]
//
// ---------------------------------------------------------------
// EXAMPLE 3:
//
// Input:  nums = [-5, -3, -2, -1]
// Output: [1, 4, 9, 25]
//
// ---------------------------------------------------------------
// CONSTRAINTS:
//
// 1 <= nums.length <= 10^4
// -10^4 <= nums[i] <= 10^4
// nums is sorted in non-decreasing order.
//
// ---------------------------------------------------------------
// APPROACH: TWO POINTERS
//
// 1. Initialize left at the first index.
// 2. Initialize right at the last index.
// 3. Compare the squares of both elements.
// 4. Place the larger square at the end of result.
// 5. Move the corresponding pointer.
// 6. Decrease write index.
// 7. Repeat until left crosses right.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(n)
// ===============================================================

void main() {
  List<int> nums = [-4, -1, 0, 3, 10];

  var result = sortedSquares(nums);

  print("Input  : $nums");
  print("Output : $result");
}

// ===============================================================
// OPTIMAL SOLUTION: TWO POINTERS
// ===============================================================

List<int> sortedSquares(List<int> nums) {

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
