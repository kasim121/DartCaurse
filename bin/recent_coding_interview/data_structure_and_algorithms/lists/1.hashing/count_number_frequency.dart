// File: number_frequency_interview.dart

// PATTERN:
// 1. Brute Force (Nested Loop)
// 2. Hashing (Map / Frequency Count) ⭐

// PROBLEM:
// Count frequency of numbers in a list.
//
// Example:
// Input:  [1,2,2,3,3,3]
// Output: {1:1, 2:2, 3:3}

void main() {
  List<int> nums = [1, 2, 2, 3, 3, 3, 5, 5, 8];

  print("Brute Force → ${numFreqBruteForce(nums)}");
  print("Optimized   → ${numFreqOptimized(nums)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We need to count how many times each number appears."

// 2️⃣ Brute Force:
// "For each element, count occurrences using nested loop → O(n²)"

// 3️⃣ Optimal ⭐:
// "Use HashMap to store frequency → O(n) time, O(n) space"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: Nested Loop
// Time: O(n²)
// ============================================================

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


// ============================================================
// 2️⃣ OPTIMIZED ⭐
// Pattern: Hashing (Map / Frequency Count)
// Time: O(n)
// Space: O(n)
// ============================================================

Map<int, int> numFreqOptimized(List<int> nums) {
  Map<int, int> freq = {};

  for (int num in nums) {
    freq[num] = (freq[num] ?? 0) + 1;
  }

  return freq;
}