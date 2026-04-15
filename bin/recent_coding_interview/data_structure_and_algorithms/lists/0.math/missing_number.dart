// File: missing_number_interview.dart

// PROBLEM:
// Find the missing number from 1 to N
// Example: [1, 2, 4, 5] → Output: 3

void main() {
  List<int> nums = [1, 2, 4, 5];

  print("Missing Number: ${missingNumber(nums)}");
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We are given numbers from 1 to N with one missing number."

// 2️⃣ Key Insight:
// "Array size is N-1, so N = nums.length + 1"

// 3️⃣ Optimal Approach:
// "Use sum formula n*(n+1)/2 and subtract array sum"

// ============================================================
// ✅ OPTIMAL SOLUTION (NO n PASSED)
// ============================================================

int missingNumber(List<int> nums) {
  int n = nums.length + 1; // 🔥 derive N here

  // Step 1: Expected sum of 1..N
  int totalSum = n * (n + 1) ~/ 2;

  // Step 2: Actual sum
  int arrSum = 0;
  for (int num in nums) {
    arrSum += num;
  }

  // Step 3: Missing number
  return totalSum - arrSum;
}

// ============================================================
// 🟡 OPTIONAL: XOR METHOD
// ============================================================

int missingNumberXOR(List<int> nums) {
  int n = nums.length + 1;

  int xor = 0;

  // XOR from 1 to N
  for (int i = 1; i <= n; i++) {
    xor ^= i;
  }

  // XOR array
  for (int num in nums) {
    xor ^= num;
  }

  return xor;
}

// ============================================================
// 🟡 OPTIONAL: HASHING (SET)
// ============================================================

int missingNumberHashing(List<int> nums) {
  int n = nums.length + 1;

  Set<int> set = nums.toSet();

  for (int i = 1; i <= n; i++) {
    if (!set.contains(i)) {
      return i;
    }
  }

  return -1;
}
