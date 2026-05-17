// ============================================================
// TWO POINTER PATTERN - COMPLETE UNDERSTANDING
// ============================================================
//
// IMPORTANT:
//
// Many beginners think:
//
// Two Pointer means ONLY:
//
// left = 0
// right = arr.length - 1
//
// ------------------------------------------------------------
//
// THIS IS WRONG.
//
// That is only ONE type of two pointer pattern.
//
// ------------------------------------------------------------
//
// REAL DEFINITION:
//
// Two Pointer means:
//
// "Using TWO positions/indexes/pointers
// strategically to solve a problem efficiently."
//
// ============================================================
//
// WHY TWO POINTER?
//
// Used to:
//
// 1. Avoid nested loops
// 2. Reduce time complexity
// 3. Rearrange efficiently
// 4. Track ranges/windows
// 5. Compare values
//
// ============================================================
//
// MAIN TYPES:
//
// 1. Opposite Direction
// 2. Same Direction
// 3. Fast & Slow
// 4. Sliding Window
//
// ============================================================



// ============================================================
// 1️⃣ OPPOSITE DIRECTION POINTERS
// ============================================================
//
// Pattern:
//
// left  -> start
// right -> end
//
// Both move toward center.
//
// ------------------------------------------------------------
// Used In:
//
// - Reverse String
// - Palindrome
// - Two Sum Sorted
// - Container With Most Water
//
// ============================================================

void reverseString(List<String> arr) {

  int left = 0;
  int right = arr.length - 1;

  while (left < right) {

    String temp = arr[left];
    arr[left] = arr[right];
    arr[right] = temp;

    left++;
    right--;
  }
}



// ============================================================
// TRACE
// ============================================================
//
// Input:
//
// ["h","e","l","l","o"]
//
// ------------------------------------------------------------
//
// left = 0
// right = 4
//
// Swap:
// h ↔ o
//
// ["o","e","l","l","h"]
//
// left++
// right--
//
// ------------------------------------------------------------
//
// left = 1
// right = 3
//
// Swap:
// e ↔ l
//
// ["o","l","l","e","h"]
//
// ============================================================



// ============================================================
// 2️⃣ SAME DIRECTION POINTERS
// ============================================================
//
// Pattern:
//
// insertPos -> where next valid element should go
// i         -> traversal pointer
//
// Both move LEFT → RIGHT
//
// ------------------------------------------------------------
// Used In:
//
// - Move Zeroes
// - Remove Duplicates
// - Remove Elements
//
// ============================================================

void moveZeroes(List<int> arr) {

  // ----------------------------------------------------------
  // insertPos stores:
  //
  // next place where non-zero element
  // should be placed
  // ----------------------------------------------------------
  int insertPos = 0;

  for (int i = 0; i < arr.length; i++) {

    // --------------------------------------------------------
    // Only process non-zero values
    // --------------------------------------------------------
    if (arr[i] != 0) {

      // ------------------------------------------------------
      // Swap current non-zero value
      // with insertPos
      // ------------------------------------------------------
      int temp = arr[i];

      arr[i] = arr[insertPos];

      arr[insertPos] = temp;

      // ------------------------------------------------------
      // Move insertPos forward
      // ------------------------------------------------------
      insertPos++;
    }
  }
}



// ============================================================
// TRACE
// ============================================================
//
// Input:
//
// [0,1,0,3,12]
//
// ------------------------------------------------------------
//
// insertPos = 0
//
// i = 0
//
// arr[i] = 0
//
// No swap
//
// ------------------------------------------------------------
//
// i = 1
//
// arr[i] = 1
//
// Swap:
//
// arr[1] ↔ arr[0]
//
// [1,0,0,3,12]
//
// insertPos = 1
//
// ------------------------------------------------------------
//
// i = 2
//
// arr[i] = 0
//
// No swap
//
// ------------------------------------------------------------
//
// i = 3
//
// arr[i] = 3
//
// Swap:
//
// arr[3] ↔ arr[1]
//
// [1,3,0,0,12]
//
// insertPos = 2
//
// ------------------------------------------------------------
//
// i = 4
//
// arr[i] = 12
//
// Swap:
//
// arr[4] ↔ arr[2]
//
// [1,3,12,0,0]
//
// insertPos = 3
//
// ============================================================
//
// IMPORTANT UNDERSTANDING:
//
// Here:
//
// i         -> scans array
// insertPos -> tracks placement position
//
// BOTH are pointers.
//
// So this is ALSO two pointer.
//
// ============================================================



// ============================================================
// 3️⃣ FAST & SLOW POINTER
// ============================================================
//
// Pattern:
//
// slow -> moves 1 step
// fast -> moves 2 steps
//
// ------------------------------------------------------------
// Used In:
//
// - Linked List Cycle Detection
// - Find Middle Node
//
// ============================================================

/*

slow = slow.next;

fast = fast.next.next;

*/



// ============================================================
// 4️⃣ SLIDING WINDOW
// ============================================================
//
// Pattern:
//
// left  -> window start
// right -> window end
//
// ------------------------------------------------------------
// Used In:
//
// - Longest Substring
// - Subarray Problems
// - Fixed/Variable Window
//
// ============================================================

/*

while (right < n) {

  // expand window

  while (condition fails) {

    left++;
  }

  right++;
}

*/



// ============================================================
// FINAL IMPORTANT UNDERSTANDING
// ============================================================
//
// Two Pointer is NOT fixed syntax.
//
// It simply means:
//
// "Using two positions/indexes strategically"
//
// ============================================================
//
// COMMON MOVEMENTS
//
// Opposite:
//
// left → ← right
//
// ------------------------------------------------------------
//
// Same Direction:
//
// insertPos →
//
// i →
//
// ------------------------------------------------------------
//
// Fast & Slow:
//
// slow →
//
// fast →→
//
// ============================================================
//
// MEMORY TRICK
//
// Ask:
//
// "Why do I need TWO positions?"
//
// Possible answers:
//
// - compare
// - place
// - track range
// - move efficiently
//
// Then it is probably:
//
// TWO POINTER PATTERN
//
// ============================================================