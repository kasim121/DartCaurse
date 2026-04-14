// File: move_zeros_interview.dart

// ================= CORE CONCEPT =================
/*
IN-PLACE:
- Modify SAME array
- No extra memory
- Space → O(1)

OUT-OF-PLACE:
- New array created
- Space → O(n)
*/

// ================= PATTERN UNDERSTANDING =================
/*
BRUTE:
Pattern → Filtering + Extra Array
Concept → Separate zeros and non-zeros

BETTER:
Pattern → Overwrite / Compression
Concept → Shift non-zero forward, fill rest

OPTIMAL:
Pattern → Two Pointer + Swap
Concept → Maintain position and swap in-place

INTERVIEW LINE:
"Brute uses extra space,
Better improves logic,
Optimal uses two-pointer in-place swapping"
*/

// ================= PROBLEM =================
/*
Move all zeros to LEFT or RIGHT of list

Input:  [0,1,0,3,12]
Right:  [1,3,12,0,0]
Left:   [0,0,1,3,12]
*/

void main() {
  List<int> nums = [0, 1, 0, 3, 12];

  print("Brute Right  : ${moveZerosRightBrute(nums)}");
  print("Better Right : ${moveZerosRightBetter(nums)}");
  print("Optimal Right: ${moveZerosRightOptimal(nums)}");

  print("Brute Left   : ${moveZerosLeftBrute(nums)}");
  print("Better Left  : ${moveZerosLeftBetter(nums)}");
  print("Optimal Left : ${moveZerosLeftOptimal(nums)}");
}
/*
Brute Right  : [1, 3, 12, 0, 0]
Better Right : [1, 3, 12, 0, 0]
Optimal Right: [1, 3, 12, 0, 0]
Brute Left   : [0, 0, 1, 3, 12]
Better Left  : [0, 0, 1, 3, 12]
Optimal Left : [0, 0, 1, 3, 12]

*/
// ============================================================
// 1️⃣ BRUTE FORCE (RIGHT)
// Pattern: Filtering
// Concept: Separate non-zero + count zeros
// Time: O(n), Space: O(n)
// ============================================================

List<int> moveZerosRightBrute(List<int> nums) {
  List<int> nonZero = [];
  int zeroCount = 0;

  for (int n in nums) {
    if (n == 0) {
      zeroCount++;
    } else {
      nonZero.add(n);
    }
  }

  for (int i = 0; i < zeroCount; i++) {
    nonZero.add(0);
  }

  return nonZero;
}

// ============================================================
// 2️⃣ BETTER (RIGHT)
// Pattern: Overwrite / Compression
// Concept:
// - Move non-zero forward
// - Fill remaining with zero
// Time: O(n), Space: O(n) (due to copy)
// ============================================================

List<int> moveZerosRightBetter(List<int> nums) {
  List<int> arr = List.from(nums);

  int insertPos = 0;

  // shift non-zero forward
  for (int i = 0; i < arr.length; i++) {
    if (arr[i] != 0) {
      arr[insertPos] = arr[i];
      insertPos++;
    }
  }

  // fill rest with zeros
  for (int i = insertPos; i < arr.length; i++) {
    arr[i] = 0;
  }

  return arr;
}

// ============================================================
// 3️⃣ OPTIMAL (RIGHT) ⭐
// Pattern: Two Pointer + Swap
// Concept:
// - Maintain insert position
// - Swap non-zero with correct position
// Time: O(n), Space: O(1)
// ============================================================

List<int> moveZerosRightOptimal(List<int> nums) {
  List<int> arr = List.from(nums); // remove for true in-place

  int insertPos = 0;

  for (int i = 0; i < arr.length; i++) {
    if (arr[i] != 0) {
      int temp = arr[i];
      arr[i] = arr[insertPos];
      arr[insertPos] = temp;
      insertPos++;
    }
  }

  return arr;
}

// ============================================================
// 4️⃣ BRUTE FORCE (LEFT)
// Pattern: Filtering
// ============================================================

List<int> moveZerosLeftBrute(List<int> nums) {
  List<int> nonZero = [];
  int zeroCount = 0;

  for (int n in nums) {
    if (n == 0) {
      zeroCount++;
    } else {
      nonZero.add(n);
    }
  }

  List<int> result = [];

  for (int i = 0; i < zeroCount; i++) {
    result.add(0);
  }

  result.addAll(nonZero);

  return result;
}

// ============================================================
// 5️⃣ BETTER (LEFT)
// Pattern: Reverse Compression
// ============================================================

List<int> moveZerosLeftBetter(List<int> nums) {
  List<int> arr = List.from(nums);

  int insertPos = arr.length - 1;

  for (int i = arr.length - 1; i >= 0; i--) {
    if (arr[i] != 0) {
      arr[insertPos] = arr[i];
      insertPos--;
    }
  }

  for (int i = insertPos; i >= 0; i--) {
    arr[i] = 0;
  }

  return arr;
}

// ============================================================
// 6️⃣ OPTIMAL (LEFT) ⭐
// Pattern: Two Pointer (reverse)
// ============================================================

List<int> moveZerosLeftOptimal(List<int> nums) {
  List<int> arr = List.from(nums); // remove for true in-place

  int insertPos = arr.length - 1;

  for (int i = arr.length - 1; i >= 0; i--) {
    if (arr[i] != 0) {
      int temp = arr[i];
      arr[i] = arr[insertPos];
      arr[insertPos] = temp;
      insertPos--;
    }
  } 

  return arr;
}

// ============================================================
// 🧠 FINAL INTERVIEW SUMMARY
// ============================================================

/*
BRUTE:
- Pattern → Filtering
- Space → O(n)
- Easy but not optimal

BETTER:
- Pattern → Overwrite / Compression
- Cleaner logic
- Still O(n) space (copy)

OPTIMAL:
- Pattern → Two Pointer + Swap
- True in-place
- Space → O(1)

WHEN TO USE:
- Quick solution → Brute
- Cleaner logic → Better
- Interview best → Optimal

KEY IDEA:
"Shift non-zero elements and manage positions using pointer"
*/