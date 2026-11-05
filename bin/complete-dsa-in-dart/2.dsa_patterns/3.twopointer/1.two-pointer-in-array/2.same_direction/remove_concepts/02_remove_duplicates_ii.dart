```dart
// ===============================================================
// REMOVE DUPLICATES II
// SAME DIRECTION TWO POINTERS — MEDIUM
// LEETCODE 80
// ===============================================================
//
// PROBLEM:
// Keep at most 2 copies of each value.
// Modify the array in-place.
//
// INPUT  : [1, 1, 1, 2, 2, 3]
// OUTPUT : k = 5, nums = [1, 1, 2, 2, 3]
//
// INPUT  : [0, 0, 1, 1, 1, 1, 2, 3, 3]
// OUTPUT : k = 7, nums = [0, 0, 1, 1, 2, 3, 3]
//
// POINTERS:
// slow = Next position to write an accepted value.
// fast = Scans the array.
//
// TIME  : O(n)
// SPACE : O(1)
//
// ===============================================================

void main() {

  List<int> nums = [1, 1, 1, 2, 2, 3];

  int k = removeDuplicates(nums);

  // k = 5
  // Valid portion: [1, 1, 2, 2, 3]
}

// ===============================================================
// OPTIMIZED SOLUTION
// ===============================================================

int removeDuplicates(List<int> nums) {

  // If array has 0, 1 or 2 elements,
  // all elements are already valid.

  if (nums.length <= 2) {
    return nums.length;
  }

  // First two elements can always be kept.
  int slow = 2;

  // Fast scans from index 2.
  for (int fast = 2; fast < nums.length; fast++) {

    // Compare current element with the element
    // two positions behind the next write position.

    if (nums[fast] != nums[slow - 2]) {

      // Accept the current element.
      nums[slow] = nums[fast];

      // Move write pointer.
      slow++;
    }
  }

  // Number of valid elements.
  return slow;
}

// ===============================================================
// DRY RUN 1
// INPUT: [1, 1, 1, 2, 2, 3]
// ===============================================================
//
// INITIAL:
// nums = [1, 1, 1, 2, 2, 3]
// slow = 2
//
// fast starts from 2.
//
// ---------------------------------------------------------------
// ITERATION 1
// ---------------------------------------------------------------
//
// fast = 2
// nums[fast] = 1
// nums[slow - 2] = nums[0] = 1
//
// Condition:
// 1 != 1 -> FALSE
//
// Skip current element.
// slow remains 2.
//
// ---------------------------------------------------------------
// ITERATION 2
// ---------------------------------------------------------------
//
// fast = 3
// nums[fast] = 2
// nums[slow - 2] = nums[0] = 1
//
// Condition:
// 2 != 1 -> TRUE
//
// EXECUTE:
// nums[slow] = nums[fast]
// nums[2] = nums[3]
//
// Array:
// [1, 1, 2, 2, 2, 3]
//
// slow++
// slow = 3
//
// ---------------------------------------------------------------
// ITERATION 3
// ---------------------------------------------------------------
//
// fast = 4
// nums[fast] = 2
// nums[slow - 2] = nums[1] = 1
//
// Condition:
// 2 != 1 -> TRUE
//
// EXECUTE:
// nums[3] = nums[4]
//
// Array remains:
// [1, 1, 2, 2, 2, 3]
//
// slow++
// slow = 4
//
// ---------------------------------------------------------------
// ITERATION 4
// ---------------------------------------------------------------
//
// fast = 5
// nums[fast] = 3
// nums[slow - 2] = nums[2] = 2
//
// Condition:
// 3 != 2 -> TRUE
//
// EXECUTE:
// nums[4] = nums[5]
//
// Array:
// [1, 1, 2, 2, 3, 3]
//
// slow++
// slow = 5
//
// ---------------------------------------------------------------
// LOOP ENDS
//
// fast = 6
// fast < nums.length -> FALSE
//
// RETURN:
// slow = 5
//
// VALID PORTION:
// [1, 1, 2, 2, 3]
//
// ===============================================================
// DRY RUN 2
// INPUT: [0, 0, 1, 1, 1, 1, 2, 3, 3]
// ===============================================================
//
// INITIAL:
// slow = 2
//
// fast = 2:
// nums[2] = 1
// nums[0] = 0
// 1 != 0 -> TRUE
// nums[2] = 1
// slow = 3
//
// fast = 3:
// nums[3] = 1
// nums[1] = 0
// 1 != 0 -> TRUE
// nums[3] = 1
// slow = 4
//
// fast = 4:
// nums[4] = 1
// nums[2] = 1
// 1 != 1 -> FALSE
// Skip third occurrence.
//
// fast = 5:
// nums[5] = 1
// nums[2] = 1
// 1 != 1 -> FALSE
// Skip fourth occurrence.
//
// fast = 6:
// nums[6] = 2
// nums[2] = 1
// 2 != 1 -> TRUE
// nums[4] = 2
// slow = 5
//
// fast = 7:
// nums[7] = 3
// nums[3] = 1
// 3 != 1 -> TRUE
// nums[5] = 3
// slow = 6
//
// fast = 8:
// nums[8] = 3
// nums[4] = 2
// 3 != 2 -> TRUE
// nums[6] = 3
// slow = 7
//
// RETURN:
// k = 7
//
// VALID PORTION:
// [0, 0, 1, 1, 2, 3, 3]
//
// ===============================================================
// INTERVIEW MEMORY TRICK
// ===============================================================
//
// KEEP AT MOST 2 COPIES:
//
// slow = 2
// fast = 2
//
// CONDITION:
// nums[fast] != nums[slow - 2]
//
// TRUE  -> Write element and increment slow.
// FALSE -> Skip element.
//
// slow = Next write position.
// fast = Scanning position.
//
// ===============================================================
// COMPLEXITY
// ===============================================================
//
// TIME  : O(n)
// SPACE : O(1)
//
// ===============================================================
```
