// File: number_frequency.dart
//
// PROBLEM:
// Count frequency of numbers in a list.
// Example:
// Input:  [1, 2, 2, 3, 3, 3]
// Output: {1:1, 2:2, 3:3}

void main() {
  List<int> nums = [1, 2, 2, 3, 3, 3, 5, 5, 8];
  // nums = [1,2,2,3,3,3,5,5,8]

  print("Optimized Number Frequency: ${numFreqOptimized(nums)}");
}

// --------------------------------------------------------------
// OPTIMIZED APPROACH (Single loop)
// Time Complexity: O(n)
// --------------------------------------------------------------
Map<int, int> numFreqOptimized(List<int> nums) {
  Map<int, int> freq = {};
  // freq = {}

  for (int num in nums) {
    // ITERATION 1: num = 1
    // freq[1] -> null
    // (freq[1] ?? 0) -> 0
    // 0 + 1 -> 1
    // freq = {1:1}

    // ITERATION 2: num = 2
    // freq[2] -> null
    // (freq[2] ?? 0) -> 0
    // 0 + 1 -> 1
    // freq = {1:1,2:1}

    // ITERATION 3: num = 2
    // freq[2] -> 1
    // (freq[2] ?? 0) -> 1
    // 1 + 1 -> 2
    // freq = {1:1,2:2}

    // ITERATION 4: num = 3
    // freq[3] -> null
    // (freq[3] ?? 0) -> 0
    // 0 + 1 -> 1
    // freq = {1:1,2:2,3:1}

    // ITERATION 5: num = 3
    // freq[3] -> 1
    // 1 + 1 -> 2
    // freq = {1:1,2:2,3:2}

    // ITERATION 6: num = 3
    // freq[3] -> 2
    // 2 + 1 -> 3
    // freq = {1:1,2:2,3:3}

    // ITERATION 7: num = 5
    // freq[5] -> null
    // 0 + 1 -> 1
    // freq = {1:1,2:2,3:3,5:1}

    // ITERATION 8: num = 5
    // freq[5] -> 1
    // 1 + 1 -> 2
    // freq = {1:1,2:2,3:3,5:2}

    // ITERATION 9: num = 8
    // freq[8] -> null
    // 0 + 1 -> 1
    // freq = {1:1,2:2,3:3,5:2,8:1}

    freq[num] = (freq[num] ?? 0) + 1;
  }

  return freq;
  // final output:
  // {1:1,2:2,3:3,5:2,8:1}
}


// --------------------------------------------------------------
// BRUTE FORCE APPROACH (Nested loops)
// Time Complexity: O(n²)
// --------------------------------------------------------------
Map<int, int> numFreqBruteForce(List<int> nums) {
  Map<int, int> freq = {};

  for (int i = 0; i < nums.length; i++) {
    int count = 0;

    for (int j = 0; j < nums.length; j++) {
      if (nums[i] == nums[j]) {
        count++;
      }
    }

    freq[nums[i]] = count;
  }

  return freq;
}
