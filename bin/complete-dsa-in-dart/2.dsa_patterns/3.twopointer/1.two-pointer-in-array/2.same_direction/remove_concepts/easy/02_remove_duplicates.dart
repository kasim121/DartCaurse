
// ===============================================================
// FILE: remove_duplicates_sorted_array.dart
// PLATFORM: LeetCode
// PROBLEM: 26. Remove Duplicates from Sorted Array
// TOPIC: Arrays, Two Pointers
// DIFFICULTY: Easy
// PATTERN: Same Direction Two Pointers
// APPROACH: Slow / Fast Pointers (Optimal)
// ===============================================================
//
// PROBLEM STATEMENT:
//
// Given an integer array nums sorted in non-decreasing order,
// remove the duplicates in-place such that each unique element
// appears only once.
//
// The relative order of the elements must be kept the same.
//
// Return the number of unique elements in nums.
//
// IMPORTANT:
// - Modify the original array in-place.
// - Do not allocate another array.
// - The first k elements must contain the unique values.
// - Elements beyond index k-1 do not matter.
//
// ---------------------------------------------------------------
// EXAMPLE 1:
//
// Input:  nums = [1, 1, 2]
// Output: 2, nums = [1, 2, _]
//
// ---------------------------------------------------------------
// EXAMPLE 2:
//
// Input:  nums = [0,0,1,1,1,2,2,3,3,4]
// Output: 5, nums = [0,1,2,3,4,_,_,_,_,_]
//
// ---------------------------------------------------------------
// CONSTRAINTS:
//
// 1 <= nums.length <= 3 * 10^4
// -100 <= nums[i] <= 100
// nums is sorted in non-decreasing order.
//
// ---------------------------------------------------------------
// APPROACH: SLOW / FAST POINTERS
//
// slow = Tracks the last unique element.
// fast = Scans every element.
//
// 1. Initialize slow = 0.
// 2. Start fast from index 1.
// 3. Compare nums[fast] with nums[slow].
// 4. If different:
//      a. Increment slow.
//      b. Copy nums[fast] into nums[slow].
// 5. Return slow + 1.
//
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1)
// ===============================================================

void main() {
  // [1] Original input
  List<int> nums = [0, 0, 1, 1, 1, 2, 2, 3, 4];

  // [2] Call function
  int k = removeDuplicates(nums);

  // [3] Final output
  print("Unique count : $k");
  print("Unique array : ${nums.sublist(0, k)}");

  // Output:
  // Unique count : 5
  // Unique array : [0, 1, 2, 3, 4]
}

// ===============================================================
// OPTIMAL SOLUTION: SAME DIRECTION TWO POINTERS
// ===============================================================

int removeDuplicates(List<int> nums) {

  // [4] Handle empty array
  if (nums.isEmpty) {
    return 0;
  }

  // [5] Initialize slow pointer
  int slow = 0;

  // slow = 0
  // nums[slow] = 0
  // Last unique element = 0
  //
  // Input:
  // [0, 0, 1, 1, 1, 2, 2, 3, 4]

  // [6] Fast pointer scans from index 1
  for (int fast = 1; fast < nums.length; fast++) {

    // ==========================================================
    // ITERATION 1
    // ==========================================================

    // fast = 1
    // nums[fast] = 0
    // nums[slow] = 0
    //
    // Condition: 0 != 0 = FALSE
    // Duplicate found.
    // IF BLOCK SKIPPED.
    //
    // slow = 0
    // Array = [0, 0, 1, 1, 1, 2, 2, 3, 4]


    // ==========================================================
    // ITERATION 2
    // ==========================================================

    // fast = 2
    // nums[fast] = 1
    // nums[slow] = 0
    //
    // Condition: 1 != 0 = TRUE
    // New unique element found.

    if (nums[fast] != nums[slow]) {

      // [7] Move slow forward
      slow++;

      // slow = 1

      // [8] Copy new unique element
      nums[slow] = nums[fast];

      // nums[1] = nums[2] = 1
      // Array = [0, 1, 1, 1, 1, 2, 2, 3, 4]


      // ========================================================
      // ITERATION 3
      // ========================================================

      // fast = 3
      // nums[fast] = 1
      // nums[slow] = 1
      //
      // Condition: 1 != 1 = FALSE
      // Duplicate found.
      // IF BLOCK SKIPPED.
      // slow = 1


      // ========================================================
      // ITERATION 4
      // ========================================================

      // fast = 4
      // nums[fast] = 1
      // nums[slow] = 1
      //
      // Condition: 1 != 1 = FALSE
      // Duplicate found.
      // IF BLOCK SKIPPED.
      // slow = 1


      // ========================================================
      // ITERATION 5
      // ========================================================

      // fast = 5
      // nums[fast] = 2
      // nums[slow] = 1
      //
      // Condition: 2 != 1 = TRUE
      //
      // slow++ -> 2
      // nums[2] = nums[5] = 2
      //
      // Array = [0, 1, 2, 1, 1, 2, 2, 3, 4]


      // ========================================================
      // ITERATION 6
      // ========================================================

      // fast = 6
      // nums[fast] = 2
      // nums[slow] = 2
      //
      // Condition: 2 != 2 = FALSE
      // Duplicate found.
      // IF BLOCK SKIPPED.
      // slow = 2


      // ========================================================
      // ITERATION 7
      // ========================================================

      // fast = 7
      // nums[fast] = 3
      // nums[slow] = 2
      //
      // Condition: 3 != 2 = TRUE
      //
      // slow++ -> 3
      // nums[3] = nums[7] = 3
      //
      // Array = [0, 1, 2, 3, 1, 2, 2, 3, 4]


      // ========================================================
      // ITERATION 8
      // ========================================================

      // fast = 8
      // nums[fast] = 4
      // nums[slow] = 3
      //
      // Condition: 4 != 3 = TRUE
      //
      // slow++ -> 4
      // nums[4] = nums[8] = 4
      //
      // Array = [0, 1, 2, 3, 4, 2, 2, 3, 4]
    }
  }

  // ============================================================
  // [9] RETURN UNIQUE COUNT
  // ============================================================

  // Final slow = 4
  //
  // Why slow + 1?
  // slow represents an INDEX.
  // Number of unique elements = INDEX + 1.
  //
  // k = 4 + 1 = 5
  //
  // Unique prefix = [0, 1, 2, 3, 4]
  //
  // Final array:
  // [0, 1, 2, 3, 4, 2, 2, 3, 4]
  //
  // Elements after index 4 do not matter.

  return slow + 1;
}
