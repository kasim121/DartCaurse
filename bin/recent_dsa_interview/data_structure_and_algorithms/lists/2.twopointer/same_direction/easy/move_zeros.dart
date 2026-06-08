// File: move_zeros_interview.dart

/*
60/4
283. Move Zeroes
Easy
Topics
premium lock icon
Companies
Hint
Given an integer array nums, move all 0's to the end of it while maintaining 
the relative order of the non-zero elements.

Note that you must do this in-place without making a copy of the array.

 

Example 1:

Input: nums = [0,1,0,3,12]
Output: [1,3,12,0,0]
Example 2:

Input: nums = [0]
Output: [0]
 

Constraints:

1 <= nums.length <= 104
-231 <= nums[i] <= 231 - 1

*/
void main() {

  List<int> nums = [0, 1, 0, 3, 12];

  // ========================================================
  // RIGHT
  // ========================================================

  print("Original        : $nums");

  print("Right Brute     : ${moveZerosRightBrute(nums)}");

  List<int> rightOptimal = List.from(nums);

  moveZerosRightOptimal(rightOptimal);

  print("Right Optimal   : $rightOptimal");

  print("-------------------------------------");

  // ========================================================
  // LEFT
  // ========================================================

  print("Left Brute      : ${moveZerosLeftBrute(nums)}");

  List<int> leftOptimal = List.from(nums);

  moveZerosLeftOptimal(leftOptimal);

  print("Left Optimal    : $leftOptimal");
}

///////////////////////////////////////////////////////////////
// 🔴 1. BRUTE FORCE (RIGHT)
// Pattern: Filtering + Extra Array
//
// Time  : O(n)
// Space : O(n)
///////////////////////////////////////////////////////////////

List<int> moveZerosRightBrute(List<int> nums) {

  List<int> result = [];

  int zeroCount = 0;

  // Separate zeros and non-zeros
  for (int n in nums) {

    if (n == 0) {

      zeroCount++;

    } else {

      result.add(n);
    }
  }

  // Add zeros at end
  while (zeroCount > 0) {

    result.add(0);

    zeroCount--;
  }

  return result;
}

///////////////////////////////////////////////////////////////
// 🟢 2. OPTIMIZED (RIGHT)
// Pattern: Two Pointer / In-place
//
// Time  : O(n)
// Space : O(1)
///////////////////////////////////////////////////////////////

void moveZerosRightOptimal(List<int> arr) {

  int insertPos = 0;

  for (int i = 0; i < arr.length; i++) {

    if (arr[i] != 0) {

      // Swap current element
      // with insert position

      int temp = arr[i];

      arr[i] = arr[insertPos];

      arr[insertPos] = temp;

      insertPos++;
    }
  }
}

///////////////////////////////////////////////////////////////
// 🔴 3. BRUTE FORCE (LEFT)
// Pattern: Filtering + Extra Array
//
// Time  : O(n)
// Space : O(n)
///////////////////////////////////////////////////////////////

List<int> moveZerosLeftBrute(List<int> nums) {

  List<int> result = [];

  int zeroCount = 0;

  // Separate zeros and non-zeros
  for (int n in nums) {

    if (n == 0) {

      zeroCount++;

    } else {

      result.add(n);
    }
  }

  // Add zeros at beginning
  while (zeroCount > 0) {

    result.insert(0, 0);

    zeroCount--;
  }

  return result;
}

///////////////////////////////////////////////////////////////
// 🟢 4. OPTIMIZED (LEFT)
// Pattern: Two Pointer / In-place
//
// Time  : O(n)
// Space : O(1)
///////////////////////////////////////////////////////////////

void moveZerosLeftOptimal(List<int> arr) {

  int insertPos = arr.length - 1;

  for (int i = arr.length - 1; i >= 0; i--) {

    if (arr[i] != 0) {

      // Swap current element
      // with insert position

      int temp = arr[i];

      arr[i] = arr[insertPos];

      arr[insertPos] = temp;

      insertPos--;
    }
  }
}