// File: rotate_array_interview_final.dart

//60/6
// ============================================================
// 🔥 ROTATION (k = 2) SIDE-BY-SIDE
// ============================================================

// Base Shelf:
// [1][2][3][4][5]

// ============================================================
// RIGHT ROTATION (→) k = 2
// ============================================================

// Rule:
// push → →
// items fall from RIGHT → come to FRONT

// Step 1:
// [1][2][3][4][5] →
// 5 falls 🔴 → goes to FRONT
// [5][1][2][3][4]

// Step 2:
// [5][1][2][3][4] →
// 4 falls 🔴 → goes to FRONT
// [4][5][1][2][3]

// Final RIGHT:
// [4][5][1][2][3]

// ------------------------------------------------------------
// 🔥 What happened:
// Falling items: 5 → 4 (from RIGHT)
// Came to FRONT



// ============================================================
// LEFT ROTATION (←) k = 2
// ============================================================

// Rule:
// push ← ←
// items fall from LEFT → go to END

// Step 1:
// [1][2][3][4][5]
// 1 falls 🔴 → goes to END
// [2][3][4][5][1]

// Step 2:
// [2][3][4][5][1]
// 2 falls 🔴 → goes to END
// [3][4][5][1][2]

// Final LEFT:
// [3][4][5][1][2]

// ------------------------------------------------------------
// 🔥 What happened:
// Falling items: 1 → 2 (from LEFT)
// Went to END



// ============================================================
// 🔥 FINAL COMPARISON (LOCK THIS)
// ============================================================

// RIGHT (k=2):
// [1,2,3,4,5] → [4,5,1,2,3]
// last 2 (4,5) → FRONT

// LEFT (k=2):
// [1,2,3,4,5] → [3,4,5,1,2]
// first 2 (1,2) → END

// ------------------------------------------------------------
// 🔥 MEMORY
// ------------------------------------------------------------

// RIGHT → last k → FRONT
// LEFT  → first k → END
// ============================================================
// 🔥 ROTATION FUNDAMENTALS (READ THIS FIRST)
// ============================================================

// 1. ARRAY IS CIRCULAR (MOST IMPORTANT)
// [1,2,3,4,5]
//  0 1 2 3 4
// Think like:
// 0 → 1 → 2 → 3 → 4 → (back to 0)

// When index goes beyond last → it wraps to start using %

// Example:
// (4 + 1) % 5 = 0
// (4 + 2) % 5 = 1

// ============================================================
// 2. WHAT IS ROTATION ACTUALLY?
// ============================================================

// Rotation is NOT about moving values randomly
// It is about shifting INDEX positions

// For each element at index i:

// RIGHT ROTATION:
// newIndex = (i + k) % n
// → move forward (right)

// LEFT ROTATION:
// newIndex = (i - k + n) % n
// → move backward (left)

// ============================================================
// 3. WHY ELEMENT APPEARS ON "OTHER SIDE"
// ============================================================

// Example RIGHT ROTATION k=1:
// [1,2,3,4,5]

// 5 moves from index 4 → (4+1)%5 = 0

// It looks like:
// "5 moved to LEFT"

// ❌ WRONG THINKING
// ✔️ Actually it moved RIGHT and wrapped around

// ============================================================
// 4. BRUTE FORCE = SIMULATING THIS MOVEMENT
// ============================================================

// RIGHT ROTATION:
// removeLast() + insert(0)
// → manually shifting each element right

// LEFT ROTATION:
// removeAt(0) + add()
// → manually shifting each element left

// This is just step-by-step simulation of index movement

// ============================================================
// 5. OPTIMAL (REVERSE) = SMART REARRANGEMENT
// ============================================================

// Instead of shifting one by one,
// we rearrange blocks using reverse

// RIGHT ROTATION IDEA:
// [1,2,3,4,5], k=2

// Target:
// [4,5,1,2,3]

// Split into parts:
// [1,2,3] | [4,5]

// Bring second part to front

// Reverse trick:
// Step1: reverse whole → [5,4,3,2,1]
// Step2: reverse first k → [4,5,3,2,1]
// Step3: reverse rest → [4,5,1,2,3]

// ============================================================
// 6. KEY PATTERN (MUST REMEMBER)
// ============================================================

// RIGHT ROTATION:
// last k elements → front

// LEFT ROTATION:
// first k elements → end

// ============================================================
// 7. IMPORTANT RELATION
// ============================================================

// Right k == Left (n - k)

// Example:
// Right 2 → [4,5,1,2,3]
// Left  3 → [4,5,1,2,3]

// ============================================================
// 8. WHY k % n IS REQUIRED
// ============================================================

// Rotations repeat in cycles

// Example:
// n = 5, k = 7
// 7 % 5 = 2

// So rotating 7 times == rotating 2 times

// ============================================================
// 9. FINAL MENTAL MODEL (LOCK THIS)
// ============================================================

// ❌ Don’t think:
// "element moved left/right visually"

// ✔️ Think:
// "index increased or decreased?"

// RIGHT → +k
// LEFT  → -k
// wrap → % n

// ============================================================
// END OF FUNDAMENTALS
// ============================================================
// INTERVIEW FLOW:
// 1. Explain Brute Force
// 2. Implement Optimal (Reverse Technique) ⭐

// PROBLEM:
// Rotate array by K steps (LEFT & RIGHT)

void main() {
  List<int> nums = [1, 2, 3, 4, 5];

  // Brute (for understanding)
  print("Brute Right:    ${rotateRightBrute(nums, 2)}");
  // Output: [4, 5, 1, 2, 3]
  // Explanation: last 2 elements (4,5) moved to front

  print("Brute Left:     ${rotateLeftBrute(nums, 2)}");
  // Output: [3, 4, 5, 1, 2]
  // Explanation: first 2 elements (1,2) moved to end


  // Optimal ⭐ (what interviewer expects)
  print("Optimal Right:  ${rotateRightOptimal(nums, 2)}");
  // Output: [4, 5, 1, 2, 3]
  // Explanation:
  // Step1: reverse whole → [5,4,3,2,1]
  // Step2: reverse first k → [4,5,3,2,1]
  // Step3: reverse rest → [4,5,1,2,3]

  print("Optimal Left:   ${rotateLeftOptimal(nums, 2)}");
  // Output: [3, 4, 5, 1, 2]
  // Explanation:
  // Step1: reverse first k → [2,1,3,4,5]
  // Step2: reverse rest → [2,1,5,4,3]
  // Step3: reverse whole → [3,4,5,1,2]
}

// ============================================================
// 1️⃣ BRUTE FORCE
// Time: O(n * k)
// ============================================================

// RIGHT ROTATION
List<int> rotateRightBrute(List<int> nums, int k) {
  List<int> list = List.from(nums);
  int n = list.length;

  k = k % n;

  for (int i = 0; i < k; i++) {
    int last = list.removeLast(); // take last
    list.insert(0, last); // move to front
  }

  return list;
}

// LEFT ROTATION
List<int> rotateLeftBrute(List<int> nums, int k) {
  List<int> list = List.from(nums);
  int n = list.length;

  k = k % n;

  for (int i = 0; i < k; i++) {
    int first = list.removeAt(0); // take first
    list.add(first); // move to end
  }

  return list;
}

// ============================================================
// 2️⃣ OPTIMAL ⭐ (REVERSE TECHNIQUE)
// Time: O(n), Space: O(1)
// ============================================================

// RIGHT ROTATION
List<int> rotateRightOptimal(List<int> nums, int k) {
  List<int> list = List.from(nums);
  int n = list.length;

  k = k % n;

  // Step 1: Reverse whole array
  reverse(list, 0, n - 1);

  // Step 2: Reverse first k elements
  reverse(list, 0, k - 1);

  // Step 3: Reverse remaining elements
  reverse(list, k, n - 1);

  return list;
}

// LEFT ROTATION
List<int> rotateLeftOptimal(List<int> nums, int k) {
  List<int> list = List.from(nums);
  int n = list.length;

  k = k % n;

  // Step 1: Reverse first k elements
  reverse(list, 0, k - 1);

  // Step 2: Reverse remaining elements
  reverse(list, k, n - 1);

  // Step 3: Reverse whole array
  reverse(list, 0, n - 1);

  return list;
}

// ============================================================
// HELPER: REVERSE (Two Pointer)
// ============================================================

void reverse(List<int> list, int left, int right) {
  while (left < right) {
    int temp = list[left];
    list[left] = list[right];
    list[right] = temp;

    left++;
    right--;
  }
}
