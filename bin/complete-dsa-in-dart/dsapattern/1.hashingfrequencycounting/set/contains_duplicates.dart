// ===============================================================
// 🔹 Problem: Check if a List Contains Duplicate Elements
// ===============================================================
//
// 🎯 Objective:
//   Determine if the given list has any duplicate elements.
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
//   Input  → [6, 5, 6, 5, 6, 8]
//   Output → true
//
// Example 2:
//   Input  → [1, 2, 3, 4, 5]
//   Output → false
// ===============================================================

/// 🟥 Brute Force Approach
/// ---------------------------------------------------------------
/// Logic:
///   - Use two nested loops.
///   - Compare each element with every other element.
///   - If any pair matches, return true.
///
/// ✅ Simple but inefficient for large lists.
/// 🕒 Time Complexity: O(n²)
/// 💾 Space Complexity: O(1)
bool containsDuplicatesBruteForce(List<int> list) {
  for (int i = 0; i < list.length; i++) {
    for (int j = i + 1; j < list.length; j++) {
      if (list[i] == list[j]) {
        return true;
      }
    }
  }
  return false;
}

/// 🧮 Dry Run (Brute Force)
/// ---------------------------------------------------------------
/// Input: [6, 5, 6, 5, 6, 8]
/// Step-by-step:
///   i=0 (6): compare with [5, 6, 5, 6, 8]
///     j=2 → list[0] == list[2] → 6 == 6 ✅ return true
/// ✅ Output: true
///
/// Input: [1, 2, 3, 4, 5]
///   i=0..4: no matches found
/// ✅ Output: false

//----------------------------------------------------------------

/// 🟩 Optimized Approach
/// ---------------------------------------------------------------
/// Logic:
///   - Use a HashSet to store seen elements.
///   - For each number:
///       - If it's already in the set → duplicate found → return true.
///       - Otherwise, add it to the set.
///   - Return false if no duplicates found.
///
/// ✅ Fast, simple, and memory-efficient for moderate list sizes.
/// 🕒 Time Complexity: O(n)
/// 💾 Space Complexity: O(n)
bool containsDuplicatesOptimized(List<int> list) {
  Set<int> seen = {};
  for (int num in list) {
    if (seen.contains(num)) return true;
    seen.add(num);
  }
  return false;
}

/// 🧮 Dry Run (Optimized)
/// ---------------------------------------------------------------
/// Input: [6, 5, 6, 5, 6, 8]
/// seen = {}
/// num = 6 → add → seen = {6}
/// num = 5 → add → seen = {6, 5}
/// num = 6 → already in seen ✅ return true
///
/// Input: [1, 2, 3, 4, 5]
/// seen = {}
/// all unique → no duplicates found
/// ✅ Output: false

//----------------------------------------------------------------

void main() {
  // 🔹 Test Data
  List<List<int>> testCases = [
    [6, 5, 6, 5, 6, 8],   // ✅ Duplicates
    [1, 2, 3, 4, 5],      // ❌ No duplicates
    [],                   // ❌ Empty list
    [5],                  // ❌ Single element
    [9, 9, 9],            // ✅ All duplicates
    [-1, -2, -3, -1],     // ✅ Negative duplicates
    [10, 20, 30, 10, 40], // ✅ Duplicate at start and later
  ];

  for (var list in testCases) {
    print('🔹 Input: $list');
    print('🟥 Brute Force → ${containsDuplicatesBruteForce([...list])}');
    print('🟩 Optimized   → ${containsDuplicatesOptimized(list)}\n');
  }
}

/*
=================================================================
🧠 INTERVIEW SUMMARY
=================================================================

🔹 Brute Force Approach
------------------------
✔ Logic:
   - Compare every pair using nested loops.
✔ Example:
   [6, 5, 6] → compare (6,5), (6,6) → found duplicate.
✔ Time Complexity: O(n²)
✔ Space Complexity: O(1)
✔ Pros: Easy to write.
✔ Cons: Very slow for large lists.

🔹 Optimized Approach
------------------------
✔ Logic:
   - Use a Set to track seen elements.
✔ Example:
   [6, 5, 6] → Add 6, Add 5, See 6 again → return true.
✔ Time Complexity: O(n)
✔ Space Complexity: O(n)
✔ Pros: Fast and simple.
✔ Cons: Uses extra space (Set).

=================================================================
🧩 EDGE CASES
=================================================================
| Case                        | Input             | Output | Reason                       |
|-----------------------------|------------------|---------|--------------------------------|
| Empty List                  | []               | false  | No elements to compare.        |
| Single Element              | [5]              | false  | Only one element.              |
| All Duplicates              | [9, 9, 9]        | true   | Repeated values.               |
| Unique Elements             | [1, 2, 3, 4, 5]  | false  | All distinct.                  |
| Negative Numbers Duplicates | [-1, -2, -1]     | true   | Works with negatives.          |
| Mixed Duplicates            | [10, 20, 30, 10] | true   | Duplicate at both ends.        |

=================================================================
💬 INTERVIEW ANSWER TEMPLATE
=================================================================
“The brute-force method compares every pair using nested loops (O(n²)).
The optimized approach uses a Set to track seen numbers, checking for 
duplicates in O(1) per element, making total time O(n).  
This follows the Hashing / Frequency Counting pattern.”

=================================================================
✅ FINAL TAKEAWAY
=================================================================
| Approach     | Time Complexity | Space | Efficient? |
|---------------|----------------|--------|-------------|
| Brute Force   | O(n²)          | O(1)  | ❌ Slow     |
| Optimized     | ✅ O(n)        | O(n)  | ✅ Best     |
=================================================================

🔹 DSA Pattern Used:
   → Hashing / Frequency Counting Pattern
   (also related: Brute Force Comparison Pattern for O(n²) version)
=================================================================
*/
