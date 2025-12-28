// ===============================================================
// 🔹 DSA PATTERN: Comparison / Nested Loop Pattern
// ===============================================================
//
// 🧠 Definition:
//   A brute-force pattern where we use **two nested loops**
//   to compare every element with every other element.
//
// 🎯 Core Idea:
//   - Outer loop picks one element.
//   - Inner loop compares it with the remaining ones.
//   - Often used when checking all possible pairs.
//
// 🕒 Time Complexity: O(n²)
// 💾 Space Complexity: O(1)
//
// ⚙️ Commonly optimized later using:
//   - Hashing / Frequency Counting Pattern
//   - Sorting + Two Pointer Pattern
//
// ===============================================================
// 🔹 REAL-WORLD SCENARIOS & PROBLEMS
// ===============================================================
//
// ✅ Category 1: Duplicate & Frequency Checking
// ---------------------------------------------------------------
// 1️⃣ Check if a list contains duplicates
//     Example: [1, 2, 3, 1] → true
//
// 2️⃣ Display all duplicate elements in a list
//     Example: [2, 7, 1, 7, 2] → [2, 7]
//
// 3️⃣ Count total number of duplicate pairs
//     Example: [1, 1, 1] → 3 pairs ((0,1), (0,2), (1,2))
//
// 4️⃣ Find element occurring more than once (first duplicate)
//     Example: [5, 1, 5, 2, 3] → 5
//
// 5️⃣ Find element with maximum frequency
//     Example: [2, 2, 1, 3, 2] → 2
//
// ===============================================================
//
// ✅ Category 2: Searching and Comparison
// ---------------------------------------------------------------
// 6️⃣ Linear Search using double comparison
//     (Find a number appearing next to another specific number)
//
// 7️⃣ Check if two lists have any common element
//     Example: [1,2,3], [4,5,3] → true (3 is common)
//
// 8️⃣ Check if a pair with a given sum exists (Brute Force)
//     Example: [1,4,6,2], target=8 → (6,2)
//
// 9️⃣ Find all pairs with a given sum
//     Example: [1,5,7,1], target=6 → (1,5) & (5,1)
//
// 🔸 Optimized version uses: Two Pointer Pattern.
//
// ===============================================================
//
// ✅ Category 3: Sorting & Comparison Logic
// ---------------------------------------------------------------
// 10️⃣ Implement Bubble Sort
//      → Compare each element with next, swap if needed.
//      Time: O(n²)
//
// 11️⃣ Implement Selection Sort
//      → Compare current with all others to find min.
//      Time: O(n²)
//
// 12️⃣ Implement Insertion Sort (Nested Comparison inside loop)
//
// ===============================================================
//
// ✅ Category 4: String / Character Problems
// ---------------------------------------------------------------
// 13️⃣ Check if a string has duplicate characters
//      Example: "hello" → true
//
// 14️⃣ Find the first repeating character in a string
//      Example: "programming" → 'r'
//
// 15️⃣ Find all duplicate characters in a string
//      Example: "banana" → ['a', 'n']
//
// 16️⃣ Check if two strings are anagrams (Brute Force)
//      Example: "listen", "silent" → true
//
// ===============================================================
//
// ✅ Category 5: Array Relationship Problems
// ---------------------------------------------------------------
// 17️⃣ Find intersection of two arrays (Brute Force)
//      Example: [1,2,3], [2,4,5] → [2]
//
// 18️⃣ Find union of two arrays (Brute Force)
//      Example: [1,2], [2,3] → [1,2,3]
//
// 19️⃣ Find pairs (i, j) where A[i] > B[j]
//      Example: A=[3,5], B=[2,4] → (3,2), (3,4), (5,2), (5,4)
//
// 20️⃣ Find all unique pairs (i, j) in same array
//      Example: [1,2,3] → (1,2), (1,3), (2,3)
//
// ===============================================================
//
// ✅ Category 6: Matrix (2D Array) Based
// ---------------------------------------------------------------
// 21️⃣ Search for an element in 2D matrix (Brute Force)
//      → Check every cell.
//
// 22️⃣ Count matching elements in two matrices
//
// 23️⃣ Compare two matrices are identical or not
//      → Compare each element pairwise.
//
// ===============================================================
//
// ✅ Category 7: Geometry / Coordinate Problems
// ---------------------------------------------------------------
// 24️⃣ Check if any two points overlap
//      Example: [(1,2), (3,4), (1,2)] → true
//
// 25️⃣ Find all pairs of points with same X or Y coordinate
//      Example: [(1,2), (1,3), (4,2)] → Overlaps at x=1, y=2
//
// ===============================================================
//
// ✅ Category 8: Miscellaneous Brute Force
// ---------------------------------------------------------------
// 26️⃣ Find triplets (i, j, k) that satisfy a + b + c = target
//      Example: [1,2,3,4,5], target=9 → (2,3,4)
//      (Triple nested loop → O(n³))
//
// 27️⃣ Find if array has any element equal to sum of others.
//
// 28️⃣ Compare all pairs to find minimum absolute difference.
//
// ===============================================================
// 🔹 PATTERN SUMMARY
// ===============================================================
//
// 🧩 Pattern Name: Comparison / Nested Loop Pattern
//
// 💡 Core Use:
//    - Used when problem demands checking **every possible pair**
//      or **every combination of two elements**.
//
// 🧩 Common Clues in Problem Statements:
//    - “Compare every element with others”
//    - “Find duplicates”
//    - “Find pairs”
//    - “Find all combinations”
//    - “Without using extra space”
//    - “Brute force solution”
//
// 🔁 Common Optimization Paths:
//    - Replace nested loops with Sets or Maps → Hashing / Frequency Counting Pattern
//    - Replace nested loops with sorted array + two pointers → Two Pointer Pattern
//
// ===============================================================
//
// 🧠 Example Template Code
// ---------------------------------------------------------------
void exampleNestedLoopPattern(List<int> arr) {
  for (int i = 0; i < arr.length; i++) {
    for (int j = i + 1; j < arr.length; j++) {
      // Comparison logic here
      if (arr[i] == arr[j]) {
        print('Duplicate found: ${arr[i]}');
      }
    }
  }
}
//
// ===============================================================
//
// ✅ Pattern Summary Table
// ---------------------------------------------------------------
// | Pattern Name                | Category        | Time   | Space | Optimizable To |
// |-----------------------------|----------------|--------|--------|----------------|
// | Comparison / Nested Loop    | Brute Force     | O(n²)  | O(1)  | Hashing / Two Pointer |
// | Triple Nested Loop Variant  | Extended Brute  | O(n³)  | O(1)  | Sorting + Map |
// ===============================================================
