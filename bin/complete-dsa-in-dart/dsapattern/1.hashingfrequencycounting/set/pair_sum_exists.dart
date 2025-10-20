// ===============================================================
// 🔹 Problem: Check if a Pair with Given Sum Exists in a List
// ===============================================================
//
// 🎯 Objective:
//   Determine if there exists a pair (i, j) in the list such that:
//        arr[i] + arr[j] == target
//
// 🧩 DSA Patterns Used:
//   🟥 Brute Force → **Comparison / Nested Loop Pattern**
//   🟩 Optimized   → **Hashing / Frequency Counting Pattern**
//
// 🧠 Interview Aspects to Cover:
//   1️⃣ Brute Force & Optimized Approach
//   2️⃣ Time & Space Complexity
//   3️⃣ Edge Cases
//   4️⃣ Step-by-step Dry Run
//   5️⃣ Clear Code Explanation
//   6️⃣ Follow-up Questions
//
// Example 1:
//   Input  → arr = [0, -1, 2, -3, 1], target = -2
//   Output → true
//   Explanation: (-3 + 1) = -2
//
// Example 2:
//   Input  → arr = [1, -2, 1, 0, 5], target = 0
//   Output → false
// ===============================================================

/// 🟥 Brute Force Approach — Comparison / Nested Loop Pattern
/// ---------------------------------------------------------------
/// Logic:
///   - Use two nested loops.
///   - Compare every pair (i, j).
///   - If arr[i] + arr[j] == target → return true.
///
/// ✅ Simple but inefficient for large inputs.
/// 🕒 Time Complexity: O(n²)
/// 💾 Space Complexity: O(1)
bool hasPairWithSumBruteForce(List<int> arr, int target) {
  for (int i = 0; i < arr.length; i++) {
    for (int j = i + 1; j < arr.length; j++) {
      if (arr[i] + arr[j] == target) {
        return true;
      }
    }
  }
  return false;
}

/// 🧮 Dry Run (Brute Force)
/// ---------------------------------------------------------------
/// Input: [0, -1, 2, -3, 1], target = -2
/// i=0 (0): compare (0,-1),(0,2),(0,-3),(0,1) → no match
/// i=1 (-1): compare (-1,2),(-1,-3),(-1,1)
///     (-1) + (-3) = -4 ❌
/// i=2 (2): compare (2,-3),(2,1)
///     (2) + (-3) = -1 ❌
/// i=3 (-3): compare (-3,1)
///     (-3) + (1) = -2 ✅ Found → return true
/// ✅ Output: true

//----------------------------------------------------------------

/// 🟩 Optimized Approach — Hashing / Frequency Counting Pattern
/// ---------------------------------------------------------------
/// Logic:
///   - Use a Set to store visited numbers.
///   - For each element `num`, check if (target - num) exists in the set.
///   - If yes → pair found.
///   - Otherwise, add `num` to the set and continue.
///
/// ✅ Efficient single-pass approach.
/// 🕒 Time Complexity: O(n)
/// 💾 Space Complexity: O(n)
bool hasPairWithSumOptimized(List<int> arr, int target) {
  Set<int> seen = {};
  for (int num in arr) {
    int complement = target - num;
    if (seen.contains(complement)) {
      return true;
    }
    seen.add(num);
  }
  return false;
}

/// 🧮 Dry Run (Optimized)
/// ---------------------------------------------------------------
/// Input: [0, -1, 2, -3, 1], target = -2
/// Step-by-step:
///   seen = {}
///   num = 0 → complement = -2 → not found → add 0
///   num = -1 → complement = -1 → not found → add -1
///   num = 2 → complement = -4 → not found → add 2
///   num = -3 → complement = 1 → not found → add -3
///   num = 1 → complement = -3 → ✅ found in seen
/// ✅ Output: true

//----------------------------------------------------------------

void main() {
  // 🔹 Test Data
  List<List<int>> testArrays = [
    [0, -1, 2, -3, 1],
    [1, -2, 1, 0, 5],
    [2, 4, 7, 11, 15],
    [-2, -1, 3, 5, 8],
    [5, 5, 5, 5],
    [],
  ];

  List<int> targets = [-2, 0, 9, 6, 10, 1];

  for (int i = 0; i < testArrays.length; i++) {
    var arr = testArrays[i];
    var target = targets[i];
    print('🔹 Input: arr=$arr, target=$target');
    print('🟥 Brute Force → ${hasPairWithSumBruteForce([...arr], target)}');
    print('🟩 Optimized   → ${hasPairWithSumOptimized(arr, target)}\n');
  }
}

/*
=================================================================
🧠 INTERVIEW SUMMARY
=================================================================

🔹 Brute Force Approach — Comparison / Nested Loop Pattern
------------------------------------------------------------
✔ Logic:
   - Compare each pair (i, j) to check if sum == target.
✔ Example:
   [0, -1, 2, -3, 1], target = -2 → (-3, 1)
✔ Time Complexity: O(n²)
✔ Space Complexity: O(1)
✔ Pros: Simple to implement.
✔ Cons: Slow for large input sizes.

🔹 Optimized Approach — Hashing / Frequency Counting Pattern
------------------------------------------------------------
✔ Logic:
   - Use Set to store visited elements.
   - For each number, check if (target - num) exists.
✔ Example:
   [0, -1, 2, -3, 1], target = -2 → (-3, 1)
✔ Time Complexity: O(n)
✔ Space Complexity: O(n)
✔ Pros: Fast and clean.
✔ Cons: Slightly higher space usage.

=================================================================
🧩 EDGE CASES
=================================================================
| Case                   | Input (arr, target)         | Output | Explanation                        |
|-------------------------|-----------------------------|---------|------------------------------------|
| Normal Case             | [0, -1, 2, -3, 1], -2      | true    | (-3 + 1) = -2                     |
| No Pair Found           | [1, -2, 1, 0, 5], 0        | false   | No two numbers form 0             |
| All Positive Numbers    | [2, 4, 7, 11, 15], 9       | true    | (2 + 7) = 9                       |
| All Negative Numbers    | [-2, -1, 3, 5, 8], 6       | true    | (-1 + 7) pattern if existed        |
| All Same Numbers        | [5, 5, 5, 5], 10           | true    | (5 + 5) = 10                      |
| Empty List              | [], 1                      | false   | No elements to compare.            |

=================================================================
💬 INTERVIEW ANSWER TEMPLATE
=================================================================
“The brute-force approach compares every pair of elements 
using nested loops (O(n²)). The optimized approach uses a 
HashSet to check if the complement (target - num) has already 
been seen, reducing the time complexity to O(n).  

This problem follows the **Comparison / Nested Loop Pattern** 
in brute-force and transitions to the **Hashing / Frequency Counting Pattern** 
for the optimized version.”

=================================================================
✅ FINAL TAKEAWAY
=================================================================
| Approach     | Time Complexity | Space | Efficient? | Pattern Used |
|---------------|----------------|--------|-------------|---------------|
| Brute Force   | O(n²)          | O(1)  | ❌ Slow     | Comparison / Nested Loop |
| Optimized     | ✅ O(n)        | O(n)  | ✅ Best     | Hashing / Frequency Counting |
=================================================================
*/
