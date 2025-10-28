// ===============================================================
// 🔹 MUST-KNOW ARRAY PATTERNS FOR DSA INTERVIEWS
// ===============================================================
//
// 🎯 Objective:
//   These are the essential patterns used to solve most array problems.
//   Learn how, when, and why to use each pattern.
//
// ===============================================================
// 🧠 1️⃣ SINGLE POINTER (Traversal Pattern)
// ===============================================================
// 🔹 Concept:
//   - Traverse array once using one index or for-in loop.
//   - Perform calculation, comparison, or update.
//
// 🔸 When to Use:
//   - Need to process each element once (sum, min, max, count).
//
// 🔹 Common Problems:
//   ✅ Find Max / Min in Array
//   ✅ Find Second Max / Min
//   ✅ Calculate Sum / Average
//   ✅ Count Even or Odd Numbers
//   ✅ Linear Search
//   ✅ Move Zeroes to End
//
// ===============================================================
// 🧠 2️⃣ COMPARISON / NESTED LOOP PATTERN
// ===============================================================
// 🔹 Concept:
//   - Compare every pair of elements using two loops.
//   - Used for pair, triplet, or duplicate checks.
//
// 🔸 When to Use:
//   - You need all pairwise combinations.
//
// 🔹 Common Problems:
//   ✅ Find Duplicates in Array
//   ✅ Pair Sum Problem (Unsorted Array)
//   ✅ Triplet Sum Problem
//   ✅ Count Pairs with Given Difference
//   ✅ Subarray with Given Sum (Brute Force)
//
// ===============================================================
// 🧠 3️⃣ TWO POINTER PATTERN
// ===============================================================
// 🔹 Concept:
//   - Use two indices (pointers): one starts from the left, one from the right.
//   - Move them inward or outward based on a condition.
//   - Often used when array is **sorted** or when you need **pair relationships**.
//
// 🔸 When to Use:
//   - Array is sorted or can be sorted.
//   - You need to find or modify pairs/subarrays efficiently.
//   - You want to solve problems **in-place without extra space**.
//
// 🔹 Clues to Identify Two Pointer Problems:
//   ✅ Problem mentions “sorted array” or “in-place modification”.
//   ✅ You need to find a “pair” or “subarray” satisfying some condition.
//   ✅ You are allowed to move from both ends toward the center.
//   ✅ You are required to do it with **O(1)** extra space.
//   ✅ Keywords: *in-place*, *pair sum*, *remove duplicates*, *reverse*, *sorted*.
//
// 🔹 Common Movements:
//   ▶ Move `left++` → when sum/value is too small.
//   ▶ Move `right--` → when sum/value is too large.
//   ▶ Swap elements at left/right → for reversal or partition.
//
// 🔹 Common Problems:
//   ✅ Pair Sum in Sorted Array  → (left + right == target)
//   ✅ Reverse an Array In-Place → (swap(left, right))
//   ✅ Remove Duplicates from Sorted Array → (slow & fast pointer)
//   ✅ Container With Most Water → (area = min(h[left], h[right]))
//   ✅ Move Zeroes / Partition Array → (swap non-zero and zero)
//   ✅ Palindrome Check → (compare chars at start & end)
//   ✅ Sort 0s, 1s, and 2s (Dutch National Flag) → (low, mid, high pointers)
//
// ===============================================================
// 🧠 4️⃣ SLIDING WINDOW PATTERN
// ===============================================================
// 🔹 Concept:
//   - Maintain a “window” (subarray) that slides across the array.
//   - Useful for contiguous subarray problems.
//
// 🔸 When to Use:
//   - You need subarray sum, length, or max/min calculations.
//
// 🔹 Common Problems:
//   ✅ Maximum Sum Subarray (Fixed size K)
//   ✅ Minimum Subarray Length ≥ Target
//   ✅ Longest Substring Without Repeating Characters
//   ✅ Average of Subarray of Size K
//   ✅ Longest Ones After Replacing Zeroes
//
// ===============================================================
// 🧠 5️⃣ PREFIX SUM / CUMULATIVE SUM PATTERN
// ===============================================================
// 🔹 Concept:
//   - Precompute cumulative sums to answer range queries efficiently.
//
// 🔸 When to Use:
//   - Multiple subarray sum or range queries.
//
// 🔹 Common Problems:
//   ✅ Subarray Sum Equals K
//   ✅ Range Sum Query
//   ✅ Equilibrium Index
//   ✅ Count Subarrays with Given Sum
//
// ===============================================================
// 🧠 6️⃣ HASHING / FREQUENCY COUNTING PATTERN
// ===============================================================
// 🔹 Concept:
//   - Use HashMap or Set to track seen values or element frequencies.
//
// 🔸 When to Use:
//   - Need to check duplicates, existence, or counts quickly.
//
// 🔹 Common Problems:
//   ✅ Two Sum (Leetcode #1)
//   ✅ Contains Duplicate
//   ✅ Majority Element (> n/2 times)
//   ✅ Count Element Frequencies
//   ✅ Longest Consecutive Sequence
//   ✅ Find First Repeating Element
//
// ===============================================================
// 🧠 7️⃣ SORTING + SEARCHING PATTERN
// ===============================================================
// 🔹 Concept:
//   - Sort the array first, then use Binary Search or Two Pointer logic.
//
// 🔸 When to Use:
//   - You need ordered data or efficient lookups.
//
// 🔹 Common Problems:
//   ✅ Binary Search
//   ✅ Find Pair with Target Sum (Sorted)
//   ✅ Find Missing Number
//   ✅ Merge Intervals
//   ✅ Minimum Difference Pair
//   ✅ Kth Smallest / Largest Element
//
// ===============================================================
// 🧠 8️⃣ KADANE’S ALGORITHM (Dynamic Window)
// ===============================================================
// 🔹 Concept:
//   - Maintain a running sum to find the max sum subarray dynamically.
//
// 🔸 When to Use:
//   - Max subarray or max profit style problems.
//
// 🔹 Common Problems:
//   ✅ Maximum Subarray Sum
//   ✅ Circular Subarray Sum
//   ✅ Best Time to Buy and Sell Stock
//
// ===============================================================
// 🧠 9️⃣ CYCLIC / INDEX MAPPING PATTERN
// ===============================================================
// 🔹 Concept:
//   - Use element values as indices to rearrange or detect missing/duplicate.
//
// 🔸 When to Use:
//   - Array elements in range [1..N].
  
// 🔹 Common Problems:
//   ✅ Find Missing Number
//   ✅ Find Duplicate Number
//   ✅ Cyclic Sort
//   ✅ Rearrange Positive & Negative Numbers Alternately
//
// ===============================================================
// 🧠 🔟 MATRIX / 2D ARRAY PATTERN
// ===============================================================
// 🔹 Concept:
//   - Use nested loops to traverse matrix in 2D directions.
//
// 🔸 When to Use:
//   - Dealing with grids, tables, or image matrix.
//
// 🔹 Common Problems:
//   ✅ Transpose of Matrix
//   ✅ Rotate Matrix by 90°
//   ✅ Spiral Matrix Traversal
//   ✅ Search in Sorted Matrix
//   ✅ Set Matrix Zeroes
//
// ===============================================================
// ✅ FINAL TAKEAWAY
// ===============================================================
//
// Master these 10 patterns — they cover nearly every array problem:
// ---------------------------------------------------------------
// 1️⃣ Single Pointer (Linear Scan)
// 2️⃣ Comparison / Nested Loop
// 3️⃣ Two Pointer  ← 💡 KEY for Sorted / In-place problems
// 4️⃣ Sliding Window
// 5️⃣ Prefix Sum
// 6️⃣ Hashing / Frequency Counting
// 7️⃣ Sorting + Searching
// 8️⃣ Kadane’s Algorithm
// 9️⃣ Cyclic Sort / Index Mapping
// 🔟 Matrix / 2D Traversal
//
// 🧠 Mastering these ensures 90% of array-based DSA questions
// can be solved efficiently in interviews.
//
// ===============================================================
