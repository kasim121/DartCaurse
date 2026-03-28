// File: missing_number_interview.dart

// PROBLEM:
// Find the missing number from 1 to N
// Example: [1, 2, 4, 5], N = 5 → Output: 3

void main() {
  List<int> nums = [1, 2, 4, 5];
  int n = 5;

  print("Missing Number: ${missingNumber(nums, n)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We are given numbers from 1 to N with one missing number."

// 2️⃣ Brute Force (just idea):
// "Check each number from 1 to N in array → O(n²)"

// 3️⃣ Better (optional):
// "Use Set for O(1) lookup → O(n) time, O(n) space"

// 4️⃣ Optimal (MAIN):
// "Use sum formula n*(n+1)/2 and subtract array sum"

// 5️⃣ Complexity:
// Time: O(n)
// Space: O(1)

// 6️⃣ Bonus:
// "We can also solve using XOR"


// ============================================================
// ✅ OPTIMAL SOLUTION (WRITE THIS IN INTERVIEW)
// Pattern: Mathematical Formula
// ============================================================

int missingNumber(List<int> nums, int n) {
  // Step 1: Expected sum of 1..N
  int totalSum = n * (n + 1) ~/ 2;

  // Step 2: Actual array sum
  int arrSum = 0;
  for (int num in nums) {
    arrSum += num;
  }

  // Step 3: Missing number
  return totalSum - arrSum;
}


// ============================================================
// 🟡 OPTIONAL (ONLY IF ASKED)
// XOR METHOD
// Pattern: Bit Manipulation
// ============================================================

int missingNumberXOR(List<int> nums, int n) {
  int xor = 0;

  for (int i = 1; i <= n; i++) {
    xor ^= i;
  }

  for (int num in nums) {
    xor ^= num;
  }

  return xor;
}


// ============================================================
// 🟡 OPTIONAL (BETTER APPROACH)
// HASHING (SET)
// ============================================================

int missingNumberHashing(List<int> nums, int n) {
  Set<int> set = nums.toSet();

  for (int i = 1; i <= n; i++) {
    if (!set.contains(i)) {
      return i;
    }
  }

  return -1;
}