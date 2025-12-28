// File: number_frequency.dart
//
// PROBLEM:
// Count frequency of numbers in a list.
// Example:
// Input:  [1, 2, 2, 3, 3, 3]
// Output: {1:1, 2:2, 3:3}

void main() {
  List<int> nums = [1, 2, 2, 3, 3, 3, 5, 5, 8];

  print("Optimized Number Frequency: ${numFreqOptimized(nums)}");
  print("Brute Force Number Frequency: ${numFreqBruteForce(nums)}");
}

// --------------------------------------------------------------
// OPTIMIZED APPROACH (Single loop)
// Time Complexity: O(n)
// --------------------------------------------------------------
Map<int, int> numFreqOptimized(List<int> nums) {
  Map<int, int> freq = {};

  for (int num in nums) {
    freq[num] = (freq[num] ?? 0) + 1;
  }

  return freq;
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
