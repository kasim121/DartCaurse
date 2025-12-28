// ===============================================================
// 🔹 Problem: Display Duplicate Elements in a List
// ===============================================================
//
// 🎯 Objective:
//   Return all the duplicate elements present in a list.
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
//   Input  → [2, 7, 1, 5, 7, 2, 3, 1]
//   Output → [7, 2, 1]
//
// Example 2:
//   Input  → [1, 2, 3, 4, 5]
//   Output → []
// ===============================================================

/// 🟥 Brute Force Approach — Comparison / Nested Loop Pattern
/// ---------------------------------------------------------------
/// Logic:
///   - Use two nested loops.
///   - Compare each element with all others that follow it.
///   - If a match is found and not already in duplicates list → add it.
///
/// ✅ Simple but inefficient (O(n²)).
/// 🕒 Time Complexity: O(n²)
/// 💾 Space Complexity: O(n)
List<int> displayDuplicatesBruteForce(List<int> nums) {
  List<int> duplicates = [];
  for (int i = 0; i < nums.length; i++) {
    for (int j = i + 1; j < nums.length; j++) {
      if (nums[i] == nums[j] && !duplicates.contains(nums[i])) {
        duplicates.add(nums[i]);
      }
    }
  }
  return duplicates;
}

/// 🧮 Dry Run (Brute Force)
/// ---------------------------------------------------------------
/// Input: [2, 7, 1, 5, 7, 2, 3, 1]
/// i=0 → 2: compare with rest → 2 matches nums[5] → add [2]
/// i=1 → 7: compare → matches nums[4] → add [2, 7]
/// i=2 → 1: compare → matches nums[7] → add [2, 7, 1]
/// ✅ Output: [2, 7, 1]

//----------------------------------------------------------------

/// 🟩 Optimized Approach — Hashing / Frequency Counting Pattern
/// ---------------------------------------------------------------
/// Logic:
///   - Use a Set to track unique and duplicate elements.
///   - For each number:
///       - If not in unique set → add to unique set.
///       - Else → add to duplicates set.
///   - Return duplicates as a list.
///
/// ✅ Efficient and concise using hashing.
/// 🕒 Time Complexity: O(n)
/// 💾 Space Complexity: O(n)
List<int> displayDuplicatesOptimized(List<int> nums) {
  Set<int> uniqueSet = {};
  Set<int> duplicatesSet = {};

  for (int num in nums) {
    if (!uniqueSet.add(num)) {
      duplicatesSet.add(num);
    }
  }

  return duplicatesSet.toList();
}

/// 🧮 Dry Run (Optimized)
/// ---------------------------------------------------------------
/// Input: [2, 7, 1, 5, 7, 2, 3, 1]
/// Step-by-step:
///   unique = {}, duplicates = {}
///   num=2 → add → unique={2}
///   num=7 → add → unique={2,7}
///   num=1 → add → unique={2,7,1}
///   num=5 → add → unique={2,7,1,5}
///   num=7 → already in unique → duplicates={7}
///   num=2 → already in unique → duplicates={7,2}
///   num=3 → add → unique={2,7,1,5,3}
///   num=1 → already in unique → duplicates={7,2,1}
/// ✅ Output: [7, 2, 1]

//----------------------------------------------------------------

void main() {
  // 🔹 Test Data
  List<List<int>> testCases = [
    [2, 7, 1, 5, 7, 2, 3, 1], // Duplicates → [7, 2, 1]
    [1, 2, 3, 4, 5],          // No duplicates
    [9, 9, 9, 9],             // All same element
    [5, -1, -1, 2, 5, 3],     // With negatives
    [1],                      // Single element
    [],                       // Empty list
  ];

  for (var nums in testCases) {
    print('🔹 Input: $nums');
    print('🟥 Brute Force → ${displayDuplicatesBruteForce([...nums])}');
    print('🟩 Optimized   → ${displayDuplicatesOptimized(nums)}\n');
  }
}

/*
=================================================================
🧠 INTERVIEW SUMMARY
=================================================================

🔹 Brute Force Approach — Comparison / Nested Loop Pattern
------------------------------------------------------------
✔ Logic:
   - Compare each element with all others using nested loops.
   - Add element to duplicates list only once.
✔ Example:
   [2,7,1,5,7,2,3,1] → duplicates = [2,7,1]
✔ Time Complexity: O(n²)
✔ Space Complexity: O(n)
✔ Pros: Easy to understand.
✔ Cons: Inefficient for large lists.

🔹 Optimized Approach — Hashing / Frequency Counting Pattern
------------------------------------------------------------
✔ Logic:
   - Use a Set to track unique and duplicate values.
✔ Example:
   [2,7,1,5,7,2,3,1] → duplicates = [7,2,1]
✔ Time Complexity: O(n)
✔ Space Complexity: O(n)
✔ Pros: Fast and elegant.
✔ Cons: Uses extra space.

=================================================================
🧩 EDGE CASES
=================================================================
| Case                   | Input                | Output       | Explanation                     |
|-------------------------|----------------------|---------------|----------------------------------|
| Empty List             | []                   | []           | No elements.                    |
| Single Element         | [5]                  | []           | No duplicates.                  |
| All Duplicates         | [9,9,9,9]            | [9]          | Same value repeated.            |
| Unique Elements        | [1,2,3,4,5]          | []           | All distinct.                   |
| Mixed with Negatives   | [5,-1,-1,2,5,3]      | [5,-1]       | Works with negatives.           |

=================================================================
💬 INTERVIEW ANSWER TEMPLATE
=================================================================
“The brute-force method checks every pair using nested loops (O(n²)).
The optimized solution uses Sets to track seen and repeated elements,
giving O(n) time with O(n) space. It follows the Hashing / Frequency
Counting pattern, while the brute force version uses the Comparison /
Nested Loop pattern.”

=================================================================
✅ FINAL TAKEAWAY
=================================================================
| Approach     | Time Complexity | Space | Efficient? | Pattern Used |
|---------------|----------------|--------|-------------|---------------|
| Brute Force   | O(n²)          | O(n)  | ❌ Slow     | Comparison / Nested Loop |
| Optimized     | ✅ O(n)        | O(n)  | ✅ Best     | Hashing / Frequency Counting |
=================================================================
*/
