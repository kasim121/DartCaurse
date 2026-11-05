```dart
// ===============================================================
// MOVE ZEROES
// SAME DIRECTION TWO POINTERS — EASY
// LEETCODE 283
// ===============================================================
//
// PROBLEM:
// Move all zeroes to the end of the array.
// Maintain the relative order of non-zero elements.
// Modify the array in-place.
//
// INPUT  : [0, 1, 0, 3, 12]
// OUTPUT : [1, 3, 12, 0, 0]
//
// INPUT  : [0, 0, 1]
// OUTPUT : [1, 0, 0]
//
// POINTERS:
// slow = Next position to place a non-zero value.
// fast = Scans every element.
//
// TIME  : O(n)
// SPACE : O(1)
//
// ===============================================================

void main() {

  List<int> nums = [0, 1, 0, 3, 12];

  moveZeros(nums);

  // OUTPUT:
  // [1, 3, 12, 0, 0]
}

// ===============================================================
// OPTIMIZED SOLUTION — SAME DIRECTION TWO POINTERS
// ===============================================================

List<int> moveZeros(List<int> nums) {

  // slow tracks the next position for a non-zero value.
  int slow = 0;

  // fast scans every element.
  for (int fast = 0; fast < nums.length; fast++) {

    // CASE 1: NON-ZERO ELEMENT FOUND.
    if (nums[fast] != 0) {

      // Move non-zero value to the slow position.
      nums[slow] = nums[fast];

      // Move slow to the next available position.
      slow++;
    }
  }

  // Fill all remaining positions with zeroes.
  while (slow < nums.length) {

    nums[slow] = 0;

    slow++;
  }

  return nums;
}

// ===============================================================
// DRY RUN 1
// INPUT: [0, 1, 0, 3, 12]
// ===============================================================
//
// INITIAL:
// nums = [0, 1, 0, 3, 12]
// slow = 0
//
// fast starts from 0.
//
// ---------------------------------------------------------------
// ITERATION 1
// ---------------------------------------------------------------
//
// fast = 0
// nums[0] = 0
//
// Condition:
// nums[fast] != 0
// 0 != 0 -> FALSE
//
// Skip.
// slow remains 0.
//
// ARRAY:
// [0, 1, 0, 3, 12]
//
// ---------------------------------------------------------------
// ITERATION 2
// ---------------------------------------------------------------
//
// fast = 1
// nums[1] = 1
//
// Condition:
// 1 != 0 -> TRUE
//
// EXECUTE:
// nums[slow] = nums[fast]
// nums[0] = nums[1]
//
// ARRAY:
// [1, 1, 0, 3, 12]
//
// slow++
// slow = 1
//
// ---------------------------------------------------------------
// ITERATION 3
// ---------------------------------------------------------------
//
// fast = 2
// nums[2] = 0
//
// Condition:
// 0 != 0 -> FALSE
//
// Skip.
// slow remains 1.
//
// ARRAY:
// [1, 1, 0, 3, 12]
//
// ---------------------------------------------------------------
// ITERATION 4
// ---------------------------------------------------------------
//
// fast = 3
// nums[3] = 3
//
// Condition:
// 3 != 0 -> TRUE
//
// EXECUTE:
// nums[1] = nums[3]
//
// ARRAY:
// [1, 3, 0, 3, 12]
//
// slow++
// slow = 2
//
// ---------------------------------------------------------------
// ITERATION 5
// ---------------------------------------------------------------
//
// fast = 4
// nums[4] = 12
//
// Condition:
// 12 != 0 -> TRUE
//
// EXECUTE:
// nums[2] = nums[4]
//
// ARRAY:
// [1, 3, 12, 3, 12]
//
// slow++
// slow = 3
//
// ---------------------------------------------------------------
// FOR LOOP ENDS
// ---------------------------------------------------------------
//
// fast = 5
// fast < nums.length -> FALSE
//
// CURRENT ARRAY:
// [1, 3, 12, 3, 12]
//
// slow = 3
//
// ===============================================================
// SECOND LOOP — FILL REMAINING ZEROES
// ===============================================================
//
// CONDITION:
// while (slow < nums.length)
//
// CHECK 1:
// slow = 3
// 3 < 5 -> TRUE
// nums[3] = 0
// slow++ -> 4
//
// ARRAY:
// [1, 3, 12, 0, 12]
//
// CHECK 2:
// slow = 4
// 4 < 5 -> TRUE
// nums[4] = 0
// slow++ -> 5
//
// ARRAY:
// [1, 3, 12, 0, 0]
//
// CHECK 3:
// slow = 5
// 5 < 5 -> FALSE
//
// STOP.
//
// FINAL OUTPUT:
// [1, 3, 12, 0, 0]
//
// ===============================================================
// DRY RUN 2
// INPUT: [0, 0, 1]
// ===============================================================
//
// INITIAL:
// slow = 0
//
// fast = 0:
// nums[0] = 0
// 0 != 0 -> FALSE
// Skip.
//
// fast = 1:
// nums[1] = 0
// 0 != 0 -> FALSE
// Skip.
//
// fast = 2:
// nums[2] = 1
// 1 != 0 -> TRUE
// nums[0] = nums[2]
// slow++ -> 1
//
// ARRAY:
// [1, 0, 1]
//
// FOR LOOP ENDS.
//
// FILL ZEROES:
//
// slow = 1:
// nums[1] = 0
// slow = 2
//
// slow = 2:
// nums[2] = 0
// slow = 3
//
// STOP:
//
// FINAL OUTPUT:
// [1, 0, 0]
//
// ===============================================================
// INTERVIEW MEMORY TRICK
// ===============================================================
//
// slow = Position to place the next non-zero element.
// fast = Scanner.
//
// nums[fast] != 0:
//   Copy element to nums[slow].
//   Increment slow.
//
// nums[fast] == 0:
//   Skip.
//
// After scanning:
//   Fill remaining positions with zero.
//
// ===============================================================
// COMPLEXITY
// ===============================================================
//
// First loop  : O(n)
// Second loop : O(n)
// Total time  : O(n)
// Extra space : O(1)
//
// ===============================================================
```
