// ===============================================================
// 🔹 HASHING IN DART — COMPLETE CONCEPT + CODE NOTES
// ===============================================================
//
// 🎯 Objective:
//   Understand what Hashing is, how it works, and how to use it
//   in Dart for DSA problems (Sets, Maps, Frequency Counting, etc.)
//
// 🧠 You Will Learn:
//   1️⃣ What Hashing means in programming
//   2️⃣ How Hashing works internally
//   3️⃣ When to use Set or Map (HashSet / HashMap)
//   4️⃣ Common DSA problems solved by Hashing
//   5️⃣ Time & Space complexities
// ===============================================================

/*
=================================================================
🔍 WHAT IS HASHING?
=================================================================
Hashing is a process of converting input data (a key) into a 
fixed-size integer (called a hash code) using a hash function.

The hash code decides where to store or find that data in memory.

✅ Main goal → FAST lookups, insertions, and deletions (O(1) average)

Example:
  hash("apple") → 1234 → store at index 4
  hash("banana") → 764 → store at index 3
=================================================================
*/

/*
=================================================================
⚙️ HASHING IN DART
=================================================================
Dart provides two main hash-based data structures:

1️⃣ Set (HashSet)
   - Stores unique elements.
   - Automatically removes duplicates.
   - Unordered.

2️⃣ Map (HashMap)
   - Stores key-value pairs.
   - Keys must be unique.
   - Provides O(1) lookup time on average.
=================================================================
*/

void main() {
  // =============================================================
  // 🧩 Example 1: Using Set — Detect Duplicates
  // =============================================================
  List<int> numbers = [2, 7, 1, 7, 3, 2, 9];
  Set<int> seen = {};

  bool hasDuplicate = false;
  for (int num in numbers) {
    if (seen.contains(num)) {
      hasDuplicate = true;
      break;
    }
    seen.add(num);
  }
  print('Has duplicates: $hasDuplicate'); // ✅ true

  // =============================================================
  // 🧩 Example 2: Using Map — Frequency Counting
  // =============================================================
  List<String> words = ['apple', 'banana', 'apple', 'grape', 'banana'];
  Map<String, int> frequency = {};

  for (String word in words) {
    frequency[word] = (frequency[word] ?? 0) + 1;
  }
  print('Word Frequency: $frequency');
  // ✅ {apple: 2, banana: 2, grape: 1}

  // =============================================================
  // 🧩 Example 3: Pair Sum — Using Hashing (Set)
  // =============================================================
  List<int> arr = [10, 15, 3, 7];
  int target = 17;
  Set<int> complements = {};
  bool pairFound = false;

  for (int num in arr) {
    if (complements.contains(target - num)) {
      pairFound = true;
      break;
    }
    complements.add(num);
  }
  print('Pair with sum $target exists: $pairFound'); // ✅ true

  // =============================================================
  // 🧩 Example 4: Remove Duplicates Using Set
  // =============================================================
  List<int> nums = [1, 2, 2, 3, 4, 4, 5];
  List<int> unique = nums.toSet().toList();
  print('Unique Elements: $unique'); // ✅ [1, 2, 3, 4, 5]

  // =============================================================
  // 🧩 Example 5: Grouping by Frequency (Map)
  // =============================================================
  List<int> scores = [10, 20, 10, 30, 20, 10];
  Map<int, int> freqMap = {};
  for (int score in scores) {
    freqMap[score] = (freqMap[score] ?? 0) + 1;
  }
  print('Frequency Map: $freqMap'); // ✅ {10: 3, 20: 2, 30: 1}
}

/*
=================================================================
🧩 DSA USE CASES FOR HASHING
=================================================================
| Problem Type            | Example                      | Data Structure | Pattern Used                   |
|--------------------------|------------------------------|----------------|---------------------------------|
| Detect Duplicates        | [2,7,1,7]                    | Set            | Hashing / Frequency Counting   |
| Count Occurrences        | ['a','b','a']                | Map            | Frequency Counting Pattern     |
| Find Pair Sum            | Two Sum Problem              | Set            | Complement Lookup Pattern      |
| Remove Duplicates        | [1,2,2,3]                    | Set            | Hashing / Set Pattern          |
| Grouping / Bucketing     | Group Words or Numbers       | Map<List>      | Grouping / Hashing Pattern     |
| Subarray Sum = K         | Prefix Sum HashMap           | Map            | Prefix Sum + Hashing Pattern   |
| First Unique Element     | Word Count or Stream Tracker | Map            | Frequency Map Lookup           |
=================================================================
*/

/*
=================================================================
⏱️ TIME & SPACE COMPLEXITY
=================================================================
| Operation | Average Time | Worst Time | Space  |
|------------|---------------|-------------|--------|
| Insert     | O(1)          | O(n)        | O(1)  |
| Search     | O(1)          | O(n)        | O(1)  |
| Delete     | O(1)          | O(n)        | O(1)  |
| Traversal  | O(n)          | O(n)        | O(n)  |

✅ Average case → O(1)
⚠️ Worst case (rare) → O(n) (due to hash collisions)
=================================================================
*/

/*
=================================================================
💬 INTERVIEW ANSWER TEMPLATE
=================================================================
“Hashing is a technique used to store and retrieve data efficiently.
It maps data to a unique hash code for O(1) average access time.

In Dart, hashing is implemented using Sets and Maps:
- Set → for storing unique elements.
- Map → for storing key-value pairs.

It’s widely used in problems like duplicate detection, frequency
counting, pair sum, and grouping data efficiently.”
=================================================================
*/

/*
=================================================================
✅ FINAL TAKEAWAY SUMMARY
=================================================================
| Concept                 | Data Structure | Pattern Used                 | Example Problem          |
|--------------------------|----------------|-------------------------------|--------------------------|
| Hashing Basics           | Hash Function  | —                             | —                        |
| Detect Duplicates        | Set            | Hashing / Frequency Counting  | Contains Duplicate        |
| Frequency Counting       | Map            | Counting Pattern              | Word Count               |
| Pair Sum                 | Set            | Complement Lookup Pattern     | Two Sum                  |
| Remove Duplicates        | Set            | Hashing / Set Pattern         | Remove Duplicates        |
| Grouping Data            | Map<List>      | Hashing / Grouping Pattern    | Group Anagrams           |
| Subarray Sum             | Map            | Prefix Sum + Hashing Pattern  | Subarray Sum = K         |
=================================================================
*/
