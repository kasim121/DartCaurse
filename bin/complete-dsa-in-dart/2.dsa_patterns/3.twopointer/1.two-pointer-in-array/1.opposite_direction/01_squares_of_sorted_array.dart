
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
  List<int> twoPointerResult = sortedSquaresTwoPointers(nums);

  // APPROACH 2: SPLIT + SQUARE + REVERSE + MERGE
  List<int> mergeResult = sortedSquaresMergeApproach(nums);

  print("Input                  : $nums");
  print("Direct Two Pointers    : $twoPointerResult");
  print("Split + Merge          : $mergeResult");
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
// 6. Decrease writeIndex.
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
  int writeIndex = nums.length - 1;

  // Continue until all elements are processed
  while (left <= right) {

    // Calculate squares of both ends
    int leftSquare = nums[left] * nums[left];
    int rightSquare = nums[right] * nums[right];

    // Compare both squares
    if (leftSquare > rightSquare) {

      // Place larger square at the back
      result[writeIndex] = leftSquare;

      // Move left pointer forward
      left++;

    } else {

      // Place larger (or equal) square at the back
      result[writeIndex] = rightSquare;

      // Move right pointer backward
      right--;
    }

    // Move result index backward
    writeIndex--;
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
  List<int> negativeSquares = [];
  List<int> nonNegativeSquares = [];

  // -------------------------------------------------------------
  // STEP 1: SEPARATE NEGATIVE AND NON-NEGATIVE NUMBERS
  // -------------------------------------------------------------

  for (int num in nums) {

    if (num < 0) {

      // Store negative number
      negativeSquares.add(num);

    } else {

      // Store zero or positive number
      nonNegativeSquares.add(num);
    }
  }

  // -------------------------------------------------------------
  // STEP 2: SQUARE NEGATIVE NUMBERS
  // -------------------------------------------------------------

  for (int negativeIndex = 0;
      negativeIndex < negativeSquares.length;
      negativeIndex++) {

    negativeSquares[negativeIndex] =
        negativeSquares[negativeIndex] * negativeSquares[negativeIndex];
  }

  // -------------------------------------------------------------
  // STEP 3: REVERSE NEGATIVE SQUARES
  // Example: [16, 1] becomes [1, 16]
  // -------------------------------------------------------------

  negativeSquares = negativeSquares.reversed.toList();

  // -------------------------------------------------------------
  // STEP 4: SQUARE NON-NEGATIVE NUMBERS
  // -------------------------------------------------------------

  for (int nonNegativeIndex = 0;
      nonNegativeIndex < nonNegativeSquares.length;
      nonNegativeIndex++) {

    nonNegativeSquares[nonNegativeIndex] =
        nonNegativeSquares[nonNegativeIndex] *
        nonNegativeSquares[nonNegativeIndex];
  }

  // Both lists are now sorted in ascending order.

  // -------------------------------------------------------------
  // STEP 5: INITIALIZE MERGE POINTERS
  // -------------------------------------------------------------

  int negativeIndex = 0;
  int nonNegativeIndex = 0;
  int writeIndex = 0;

  // Create final result array
  List<int> result = List.filled(nums.length, 0);

  // -------------------------------------------------------------
  // STEP 6: MERGE BOTH SORTED LISTS
  // -------------------------------------------------------------

  while (negativeIndex < negativeSquares.length &&
      nonNegativeIndex < nonNegativeSquares.length) {

    // Compare current elements
    if (negativeSquares[negativeIndex] <=
        nonNegativeSquares[nonNegativeIndex]) {

      // Copy smaller element from negativeSquares
      result[writeIndex] = negativeSquares[negativeIndex];

      // Move negative pointer
      negativeIndex++;

    } else {

      // Copy smaller element from nonNegativeSquares
      result[writeIndex] = nonNegativeSquares[nonNegativeIndex];

      // Move non-negative pointer
      nonNegativeIndex++;
    }

    // Move result pointer
    writeIndex++;
  }

  // -------------------------------------------------------------
  // STEP 7: COPY REMAINING NEGATIVE SQUARES
  // -------------------------------------------------------------

  while (negativeIndex < negativeSquares.length) {

    result[writeIndex] = negativeSquares[negativeIndex];

    negativeIndex++;
    writeIndex++;
  }

  // -------------------------------------------------------------
  // STEP 8: COPY REMAINING NON-NEGATIVE SQUARES
  // -------------------------------------------------------------

  while (nonNegativeIndex < nonNegativeSquares.length) {

    result[writeIndex] = nonNegativeSquares[nonNegativeIndex];

    nonNegativeIndex++;
    writeIndex++;
  }

  return result;
}

// ===============================================================
// END OF FILE
// ===============================================================
