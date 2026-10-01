/*
60/3
Second Largest
Difficulty: EasyAccuracy: 26.72%Submissions: 1.5MPoints: 2Average Time: 15m
Given an array of positive integers arr[], return the second largest element from the array. If the second largest element doesn't exist then return -1.

Note: The second largest element should not be equal to the largest element.

Examples:

Input: arr[] = [12, 35, 1, 10, 34, 1]
Output: 34
Explanation: The largest element of the array is 35 and the second largest element is 34.
Input: arr[] = [10, 5, 10]
Output: 5
Explanation: The largest element of the array is 10 and the second largest element is 5.
Input: arr[] = [10, 10, 10]
Output: -1
Explanation: The largest element of the array is 10 and the second largest element does not exist.
Constraints:
2 ≤ arr.size() ≤ 105
1 ≤ arr[i] ≤ 105
*/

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