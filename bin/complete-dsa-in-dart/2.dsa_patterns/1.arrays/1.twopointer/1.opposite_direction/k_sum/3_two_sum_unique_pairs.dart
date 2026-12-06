// ===============================================================
// FILE 04 — TWO SUM: ALL UNIQUE PAIRS
// Pattern: Sorting + Two Pointers
// ===============================================================
//
// PROBLEM:
// Find all unique number pairs whose sum equals target.
//
// Input  : [1, 1, 1, 2, 2, 3, 3, 3]
// Target : 4
// Output : [[1, 3], [2, 2]]
//
// [1, 3] and [3, 1] are the same pair.
// Duplicate pairs must be skipped.
//
// TIME  : O(n log n)
// SPACE : O(n) for copied array, excluding output
//
// ===============================================================

void main() {
  List<List<dynamic>> tests = [
    [[1, 1, 1, 2, 2, 3, 3, 3], 4],
    [[1, 5, 7, -1, 5], 6],
    [[1, 9, -1, 8, 6], 4],
    [[2, 2, 2, 2], 4],
    [[1, 2, 3, 4], 10],
    [[], 5],
    [[5], 5],
  ];

  for (var test in tests) {
    List<int> arr = List<int>.from(test[0] as List);
    int target = test[1] as int;

    print("Input  : $arr");
    print("Target : $target");
    print("Output : ${uniquePairsWithSum(arr, target)}");
    print("");
  }
}

// ===============================================================
// OPTIMIZED — SORTING + TWO POINTERS
// ===============================================================

List<List<int>> uniquePairsWithSum(List<int> arr, int target) {
  if (arr.length < 2) {
    return [];
  }

  // Copy to preserve original array.
  List<int> nums = [...arr];

  // Sort in ascending order.
  nums.sort();

  int left = 0;
  int right = nums.length - 1;

  List<List<int>> result = [];

  while (left < right) {
    int sum = nums[left] + nums[right];

    if (sum == target) {
      // Valid pair found.
      result.add([nums[left], nums[right]]);

      // Move both pointers.
      left++;
      right--;

      // Skip duplicate left values.
      while (left < right && nums[left] == nums[left - 1]) {
        left++;
      }

      // Skip duplicate right values.
      while (left < right && nums[right] == nums[right + 1]) {
        right--;
      }
    } else if (sum < target) {
      // Need a larger sum.
      left++;
    } else {
      // Need a smaller sum.
      right--;
    }
  }

  return result;
}

// ===============================================================
// DRY RUN
// ===============================================================
//
// Input  : [1, 1, 1, 2, 2, 3, 3, 3]
// Target : 4
//
// Sorted : [1, 1, 1, 2, 2, 3, 3, 3]
//
// Step 1:
// left = 0, right = 7
// nums[left]  = 1
// nums[right] = 3
// sum = 4
// Add [1, 3]
//
// Move both pointers and skip duplicate 1s and 3s.
//
// Step 2:
// left = 3, right = 4
// nums[left]  = 2
// nums[right] = 2
// sum = 4
// Add [2, 2]
//
// Move both pointers.
// left >= right -> STOP
//
// Final Output: [[1, 3], [2, 2]]
//
// ===============================================================
// MEMORY TRICK
// ===============================================================
//
// sum == target -> Add pair, move BOTH, skip duplicates
// sum < target  -> Move LEFT  (increase sum)
// sum > target  -> Move RIGHT (decrease sum)
//
// ===============================================================