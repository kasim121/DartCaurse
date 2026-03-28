// File: second_max_interview.dart

// PATTERN:
// 1. Brute Force (Sorting + Set)
// 2. Greedy (Single Pass Tracking) ⭐

// PROBLEM:
// Find the second maximum value in a list.
// Return null if it does not exist.

void main() {
  List<List<int>> tests = [
    [10, 20, 4, 45, 99],
    [5, 5, 5],
    [2],
    [],
    [1, 2, 3, 4, 5],
    [9, 7, 5, 3, 1],
    [-10, -3, -20, -1],
    [-5, 10, 3, -2, 8],
    [10, 10, 5, 5, 5],
    [10, 10, 9, 8],
    [10, 20],
    [5, 5],
    [1000000000, 999999999, 999999998],
  ];

  for (var list in tests) {
    print("List: $list");
    print("Brute Force → ${secondMaxBruteForce(list)}");
    print("Optimized   → ${secondMaxOptimized(list)}");
    print("----------------------------------");
  }
}

// ============================================================
// 🎯 INTERVIEW FLOW (WHAT TO SAY)
// ============================================================

// 1️⃣ Understanding:
// "We need to find second largest distinct element."

// 2️⃣ Brute Force:
// "Remove duplicates, sort, pick second last → O(n log n)"

// 3️⃣ Optimal ⭐:
// "Track first and second max in one pass → O(n), O(1)"


// ============================================================
// 1️⃣ BRUTE FORCE
// Pattern: Sorting + Set
// Time: O(n log n)
// Space: O(n)
// ============================================================

int? secondMaxBruteForce(List<int> nums) {
  if (nums.length < 2) return null;

  // remove duplicates
  List<int> unique = nums.toSet().toList();

  if (unique.length < 2) return null;

  unique.sort(); // ascending

  return unique[unique.length - 2];
}


// ============================================================
// 2️⃣ OPTIMAL ⭐
// Pattern: Greedy (Single Pass Tracking)
// Time: O(n)
// Space: O(1)
// ============================================================

int? secondMaxOptimized(List<int> nums) {
  if (nums.length < 2) return null;

  int? firstMax;
  int? secondMax;

  for (int num in nums) {

    // Case 1: new maximum found
    if (firstMax == null || num > firstMax) {
      secondMax = firstMax;
      firstMax = num;
    }

    // Case 2: update second max
    else if (num != firstMax &&
        (secondMax == null || num > secondMax)) {
      secondMax = num;
    }
  }

  return secondMax;
}