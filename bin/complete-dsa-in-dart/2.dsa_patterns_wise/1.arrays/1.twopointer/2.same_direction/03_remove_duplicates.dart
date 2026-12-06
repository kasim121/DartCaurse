// ===============================================================
// FILE: remove_duplicates_sorted_array.dart
// PROBLEM: Remove Duplicates from Sorted Array
// APPROACH: Same Direction Two Pointers
// LOOP: WHILE
// ===============================================================

void main() {
  List<int> nums = [0, 0, 1, 1, 1, 2, 2, 3, 4];
  // INPUT:
  // index:  0  1  2  3  4  5  6  7  8
  // nums:  [0, 0, 1, 1, 1, 2, 2, 3, 4]

  int k = removeDuplicates(nums);
  // METHOD CALL
  // removeDuplicates(nums)
  // Execution enters removeDuplicates method.

  print("k = $k");
  // k = 5

  print("Unique elements = ${nums.sublist(0, k)}");
  // Unique elements = [0, 1, 2, 3, 4]
}

// ===============================================================
// OPTIMIZED: SLOW / FAST — WHILE LOOP
// ===============================================================

int removeDuplicates(List<int> nums) {

  // EXECUTION 1
  if (nums.isEmpty) {
    return 0;
  }
  // nums = [0, 0, 1, 1, 1, 2, 2, 3, 4]
  // nums.isEmpty = false
  // CONDITION FALSE
  // return 0; SKIPPED
  // Continue to next line.


  // EXECUTION 2
  int slow = 0;
  // slow = 0
  // nums[slow] = nums[0] = 0
  //
  // slow points to the first unique element.


  // EXECUTION 3
  int fast = 1;
  // fast = 1
  // Starts scanning from index 1.


  // EXECUTION 4
  while (fast < nums.length) {

    // ==========================================================
    // ITERATION 1
    // ==========================================================
    //
    // fast = 1
    // slow = 0
    //
    // INPUT:
    // nums[fast] = nums[1] = 0
    // nums[slow] = nums[0] = 0
    //
    // CONDITION:
    // 0 != 0 → FALSE
    //
    // IF BLOCK SKIPPED.
    // slow++                  SKIPPED
    // nums[slow] = nums[fast] SKIPPED
    //
    // ARRAY UNCHANGED:
    // [0, 0, 1, 1, 1, 2, 2, 3, 4]

    if (nums[fast] != nums[slow]) {
      // CONDITION TRUE → ENTER IF BLOCK

      slow++;
      // slow = 1

      nums[slow] = nums[fast];
      // nums[1] = nums[1] = 0 or current fast value
    }

    // fast++ EXECUTION:
    fast++;
    // fast = 2
    // Move to next iteration.


    // ==========================================================
    // ITERATION 2
    // ==========================================================
    //
    // fast = 2
    // slow = 0
    //
    // INPUT:
    // nums[fast] = nums[2] = 1
    // nums[slow] = nums[0] = 0
    //
    // CONDITION:
    // 1 != 0 → TRUE
    //
    // ENTER IF BLOCK.

    // IF CONDITION IS TRUE:
    if (nums[fast] != nums[slow]) {

      slow++;
      // slow = 1

      nums[slow] = nums[fast];
      // nums[1] = nums[2] = 1
      //
      // ARRAY UPDATED:
      // [0, 1, 1, 1, 1, 2, 2, 3, 4]
    }

    // fast++ EXECUTION:
    fast++;
    // fast = 3


    // ==========================================================
    // ITERATION 3
    // ==========================================================
    //
    // fast = 3
    // slow = 1
    //
    // INPUT:
    // nums[fast] = nums[3] = 1
    // nums[slow] = nums[1] = 1
    //
    // CONDITION:
    // 1 != 1 → FALSE
    //
    // IF BLOCK SKIPPED.
    // slow++                  SKIPPED
    // nums[slow] = nums[fast] SKIPPED
    //
    // ARRAY UNCHANGED:
    // [0, 1, 1, 1, 1, 2, 2, 3, 4]

    if (nums[fast] != nums[slow]) {
      slow++;
      nums[slow] = nums[fast];
    }

    // fast++ EXECUTION:
    fast++;
    // fast = 4


    // ==========================================================
    // ITERATION 4
    // ==========================================================
    //
    // fast = 4
    // slow = 1
    //
    // INPUT:
    // nums[fast] = nums[4] = 1
    // nums[slow] = nums[1] = 1
    //
    // CONDITION:
    // 1 != 1 → FALSE
    //
    // IF BLOCK SKIPPED.
    // slow++                  SKIPPED
    // nums[slow] = nums[fast] SKIPPED
    //
    // ARRAY UNCHANGED:
    // [0, 1, 1, 1, 1, 2, 2, 3, 4]

    if (nums[fast] != nums[slow]) {
      slow++;
      nums[slow] = nums[fast];
    }

    // fast++ EXECUTION:
    fast++;
    // fast = 5


    // ==========================================================
    // ITERATION 5
    // ==========================================================
    //
    // fast = 5
    // slow = 1
    //
    // INPUT:
    // nums[fast] = nums[5] = 2
    // nums[slow] = nums[1] = 1
    //
    // CONDITION:
    // 2 != 1 → TRUE
    //
    // ENTER IF BLOCK.

    if (nums[fast] != nums[slow]) {

      slow++;
      // slow = 2

      nums[slow] = nums[fast];
      // nums[2] = nums[5] = 2
      //
      // ARRAY UPDATED:
      // [0, 1, 2, 1, 1, 2, 2, 3, 4]
    }

    // fast++ EXECUTION:
    fast++;
    // fast = 6


    // ==========================================================
    // ITERATION 6
    // ==========================================================
    //
    // fast = 6
    // slow = 2
    //
    // INPUT:
    // nums[fast] = nums[6] = 2
    // nums[slow] = nums[2] = 2
    //
    // CONDITION:
    // 2 != 2 → FALSE
    //
    // IF BLOCK SKIPPED.
    // slow++                  SKIPPED
    // nums[slow] = nums[fast] SKIPPED
    //
    // ARRAY UNCHANGED:
    // [0, 1, 2, 1, 1, 2, 2, 3, 4]

    if (nums[fast] != nums[slow]) {
      slow++;
      nums[slow] = nums[fast];
    }

    // fast++ EXECUTION:
    fast++;
    // fast = 7


    // ==========================================================
    // ITERATION 7
    // ==========================================================
    //
    // fast = 7
    // slow = 2
    //
    // INPUT:
    // nums[fast] = nums[7] = 3
    // nums[slow] = nums[2] = 2
    //
    // CONDITION:
    // 3 != 2 → TRUE
    //
    // ENTER IF BLOCK.

    if (nums[fast] != nums[slow]) {

      slow++;
      // slow = 3

      nums[slow] = nums[fast];
      // nums[3] = nums[7] = 3
      //
      // ARRAY UPDATED:
      // [0, 1, 2, 3, 1, 2, 2, 3, 4]
    }

    // fast++ EXECUTION:
    fast++;
    // fast = 8


    // ==========================================================
    // ITERATION 8
    // ==========================================================
    //
    // fast = 8
    // slow = 3
    //
    // INPUT:
    // nums[fast] = nums[8] = 4
    // nums[slow] = nums[3] = 3
    //
    // CONDITION:
    // 4 != 3 → TRUE
    //
    // ENTER IF BLOCK.

    if (nums[fast] != nums[slow]) {

      slow++;
      // slow = 4

      nums[slow] = nums[fast];
      // nums[4] = nums[8] = 4
      //
      // ARRAY UPDATED:
      // [0, 1, 2, 3, 4, 2, 2, 3, 4]
    }

    // fast++ EXECUTION:
    fast++;
    // fast = 9

    // WHILE CONDITION CHECK:
    // fast < nums.length
    // 9 < 9 → FALSE
    //
    // LOOP TERMINATED.
  }

  // EXECUTION AFTER LOOP

  return slow + 1;
  // slow = 4
  // slow + 1 = 5
  //
  // k = 5
  //
  // VALID ARRAY PREFIX:
  // [0, 1, 2, 3, 4]
  //
  // ORIGINAL ARRAY LENGTH = 9
  // VALID UNIQUE LENGTH = 5
}