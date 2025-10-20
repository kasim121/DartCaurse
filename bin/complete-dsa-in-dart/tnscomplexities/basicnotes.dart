// ===============================================================
// 📘 COMPLETE REFERENCE — TIME & SPACE COMPLEXITIES
// ===============================================================
//
// 💡 Purpose:
//   To understand and quickly recall common algorithmic complexities
//   with names, meaning, examples, and real-world usage.
//
// ⚙️ Complexity is the measure of:
//   1️⃣ Time → how fast an algorithm runs
//   2️⃣ Space → how much memory it uses
//
// ===============================================================
// 🕒 TIME COMPLEXITY (from Best ➜ Worst)
// ===============================================================
//
// 🟩 O(1) → Constant Time
// ---------------------------------------------------------------
// Meaning: Time does not depend on input size.
// Example: Accessing an array/list element by index.
// Code: arr[5]
// ---------------------------------------------------------------
// Example:
// int getFirst(List<int> arr) => arr[0]; // Always 1 operation
//
// Real-life: Reading value from memory.
//
// ---------------------------------------------------------------

//
// 🟩 O(log n) → Logarithmic Time
// ---------------------------------------------------------------
// Meaning: Work reduces by half each step (Divide & Conquer).
// Example: Binary Search
// Code: while (low <= high) => halving search range each time.
//
// Example:
// Binary search in a sorted array of 1M elements → ~20 steps
//
// Real-life: Searching in a phone book.
//
// ---------------------------------------------------------------

//
// 🟨 O(n) → Linear Time
// ---------------------------------------------------------------
// Meaning: Work increases directly with input size.
// Example: Scanning a list for a max or min value.
// Code:
// int findMax(List<int> arr) {
//   int max = arr[0];
//   for (int a in arr) if (a > max) max = a;
//   return max;
// }
//
// Real-life: Checking every page in a book.
//
// ---------------------------------------------------------------

//
// 🟧 O(n log n) → Log-linear Time
// ---------------------------------------------------------------
// Meaning: Usually seen in efficient sorting algorithms.
// Example: Merge Sort, Quick Sort, Heap Sort.
// Code: Each split (log n) performs n work.
// Real-life: Sorting a large dataset efficiently.
//
// ---------------------------------------------------------------

//
// 🟧 O(n²) → Quadratic Time
// ---------------------------------------------------------------
// Meaning: Nested loops — each element compared to every other.
// Example: Bubble Sort, Selection Sort, Insertion Sort.
// Code:
// for (int i=0; i<n; i++)
//   for (int j=0; j<n; j++)
//     print(i+j);
//
// Real-life: Comparing every student with every other student.
//
// ---------------------------------------------------------------

//
// 🟥 O(n³) → Cubic Time
// ---------------------------------------------------------------
// Meaning: Triple nested loops.
// Example: Matrix multiplication (naive).
// Code:
// for (i=0; i<n; i++)
//   for (j=0; j<n; j++)
//     for (k=0; k<n; k++)
//       result += a[i][k] * b[k][j];
//
// Real-life: Checking every possible triple combination.
//
// ---------------------------------------------------------------

//
// 🟥 O(2ⁿ) → Exponential Time
// ---------------------------------------------------------------
// Meaning: Work doubles with each additional input.
// Example: Recursive Fibonacci, brute-force subset generation.
// Code:
// int fib(int n) => (n<=1) ? n : fib(n-1)+fib(n-2);
//
// Real-life: Trying every lock combination with doubling attempts.
//
// ---------------------------------------------------------------

//
// 🟥 O(n!) → Factorial Time
// ---------------------------------------------------------------
// Meaning: All permutations of input.
// Example: Traveling Salesman Problem, generating all sequences.
// Code:
// void permute(String str, int l, int r) {
//   if (l == r) print(str);
//   else {
//     for (int i = l; i <= r; i++) {
//       // Swap, recurse, swap back
//     }
//   }
// }
//
// Real-life: Checking all possible seating arrangements.
//
// ---------------------------------------------------------------
//
// 🧩 Summary Table
// ---------------------------------------------------------------
//
// | Complexity | Name           | Typical Example                 |
// |-------------|----------------|----------------------------------|
// | O(1)        | Constant        | Accessing an element            |
// | O(log n)    | Logarithmic     | Binary Search                   |
// | O(n)        | Linear          | Single loop scan                |
// | O(n log n)  | Linearithmic    | Merge Sort, Quick Sort           |
// | O(n²)       | Quadratic       | Nested loops (Bubble Sort)       |
// | O(n³)       | Cubic           | Triple nested loops              |
// | O(2ⁿ)       | Exponential     | Fibonacci recursion              |
// | O(n!)       | Factorial       | All permutations                 |
//
// ---------------------------------------------------------------


// ===============================================================
// 💾 SPACE COMPLEXITY
// ===============================================================
//
// 🟩 O(1) → Constant Space
// ---------------------------------------------------------------
// Meaning: Uses fixed memory, regardless of input size.
// Example: Tracking single max/min variable.
// Code: int max = 0; for (int n in arr) max = max > n ? max : n;
//
// ---------------------------------------------------------------
//
// 🟨 O(log n) → Logarithmic Space
// ---------------------------------------------------------------
// Meaning: Recursive algorithms like binary search or divide & conquer.
// Example: Recursive merge sort (stack depth log n).
//
// ---------------------------------------------------------------
//
// 🟨 O(n) → Linear Space
// ---------------------------------------------------------------
// Meaning: Uses memory proportional to input size.
// Example: Copying a list, storing results in new array.
//
// ---------------------------------------------------------------
//
// 🟧 O(n²) → Quadratic Space
// ---------------------------------------------------------------
// Meaning: Storing pairwise data (matrix of n×n).
// Example: Adjacency matrix in graphs.
//
// ---------------------------------------------------------------
//
// 🧩 Summary Table (Space Complexity)
// ---------------------------------------------------------------
//
// | Complexity | Name         | Typical Example                   |
// |-------------|--------------|------------------------------------|
// | O(1)        | Constant      | Variables for max/min tracking     |
// | O(log n)    | Logarithmic   | Recursive binary search stack      |
// | O(n)        | Linear        | Array, list, hash map storage      |
// | O(n²)       | Quadratic     | Matrix, 2D array                   |
// | O(2ⁿ)       | Exponential   | Storing all subsets                |
//
// ---------------------------------------------------------------


// ===============================================================
// 🎓 QUICK MEMORIZATION GUIDE
// ===============================================================
//
// 🧠 FASTEST ➜ SLOWEST (Time):
// O(1) < O(log n) < O(n) < O(n log n) < O(n²) < O(2ⁿ) < O(n!)
//
// 🧮 EASIEST RULES OF THUMB:
// - Single loop → O(n)
// - Two nested loops → O(n²)
// - Divide & Conquer → O(log n) or O(n log n)
// - Recursive branches → O(2ⁿ) or worse
// - Sorting (efficient) → O(n log n)
// - Sorting (simple) → O(n²)
// - Constant steps → O(1)
//
// 🧾 SPACE HINTS:
// - Using few variables → O(1)
// - Using recursion → O(log n)
// - Using arrays/lists → O(n)
// - Using 2D matrices → O(n²)
//
// ===============================================================
//
// ✅ Example Pairings (Most Asked in Interviews)
//
// | Problem Type             | Time     | Space | Approach                 |
// |---------------------------|----------|--------|---------------------------|
// | Find Max/Min in list      | O(n)     | O(1)  | Linear scan               |
// | Binary Search             | O(log n) | O(1)  | Divide & conquer          |
// | Bubble Sort               | O(n²)    | O(1)  | Nested loops              |
// | Merge Sort                | O(n log n)| O(n) | Divide & conquer          |
// | Fibonacci (Recursive)     | O(2ⁿ)    | O(n)  | Exponential recursion     |
// | DFS/BFS Graph             | O(V+E)   | O(V)  | Stack/Queue traversal     |
// | Hash Map Lookup           | O(1)     | O(n)  | Hashing (average case)    |
// | Matrix Multiplication     | O(n³)    | O(n²) | Triple nested loops       |
// | Generating Subsets        | O(2ⁿ)    | O(2ⁿ) | Backtracking              |
//
// ===============================================================
//
// 🧠 TIP:
// Interviewers love when you can say BOTH time and space complexity.
// Example:
// “My solution runs in O(n) time and uses O(1) space because I only track one variable.”
//
// ===============================================================
