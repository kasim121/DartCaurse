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
(Not a real improvement over optimal in this problem)
Pattern → Overwrite / Compression
Concept → Shift non-zero forward, fill rest
Note → Same complexity as optimal, just different style

OPTIMAL:
Pattern → Two Pointer (in-place)
Concept → Maintain position and move non-zero elements

INTERVIEW LINE:
"Brute uses extra space,
Optimal uses two-pointer in-place solution"
*/

// ================= PROBLEM =================
/*
Move all zeros to LEFT or RIGHT of list

Input:  [0,1,0,3,12]
Right:  [1,3,12,0,0]
Left:   [0,0,1,3,12]
*/

// ============================================================
// 🧠 PROBLEM: Move Zeros (Left & Right)
// ============================================================

/*
Move all zeros to LEFT or RIGHT while maintaining order of non-zero elements.

Input:  [0,1,0,3,12]

Right:  [1,3,12,0,0]
Left:   [0,0,1,3,12]
*/

// ============================================================
// MAIN (for testing / usage)
// ============================================================

void main() {
  List<int> nums = [0, 1, 0, 3, 12];

  // RIGHT
  List<int> rightBrute = moveZerosRightBrute(nums);

  List<int> rightOptimal = List.from(nums);
  moveZerosRightOptimal(rightOptimal);

  // LEFT
  List<int> leftBrute = moveZerosLeftBrute(nums);

  List<int> leftOptimal = List.from(nums);
  moveZerosLeftOptimal(leftOptimal);
}

// ============================================================
// 1️⃣ BRUTE (RIGHT)
// Time: O(n), Space: O(n)
// ============================================================

List<int> moveZerosRightBrute(List<int> nums) {
  List<int> result = [];
  int zeroCount = 0;

  for (int n in nums) {
    if (n == 0) {
      zeroCount++;
    } else {
      result.add(n);
    }
  }

  while (zeroCount-- > 0) {
    result.add(0);
  }

  return result;
}

// ============================================================
// 2️⃣ OPTIMAL (RIGHT) ⭐
// Time: O(n), Space: O(1)
// ============================================================

void moveZerosRightOptimal(List<int> arr) {
  int insertPos = 0;

  for (int i = 0; i < arr.length; i++) {
    if (arr[i] != 0) {
      int temp = arr[i];
      arr[i] = arr[insertPos];
      arr[insertPos] = temp;
      insertPos++;
    }
  }
}

// ============================================================
// 3️⃣ BRUTE (LEFT)
// Time: O(n), Space: O(n)
// ============================================================

List<int> moveZerosLeftBrute(List<int> nums) {
  List<int> result = [];
  int zeroCount = 0;

  for (int n in nums) {
    if (n == 0) {
      zeroCount++;
    } else {
      result.add(n);
    }
  }

  List<int> finalList = [];

  while (zeroCount-- > 0) {
    finalList.add(0);
  }

  finalList.addAll(result);

  return finalList;
}

// ============================================================
// 4️⃣ OPTIMAL (LEFT) ⭐
// Time: O(n), Space: O(1)
// ============================================================

void moveZerosLeftOptimal(List<int> arr) {
  int insertPos = arr.length - 1;

  for (int i = arr.length - 1; i >= 0; i--) {
    if (arr[i] != 0) {
      int temp = arr[i];
      arr[i] = arr[insertPos];
      arr[insertPos] = temp;
      insertPos--;
    }
  }
}

// ============================================================
// 🎯 SUMMARY
// ============================================================

/*
BRUTE:
- Uses extra array
- O(n) space

OPTIMAL:
- Two-pointer
- In-place (O(1) space)

RIGHT:
- i → 0 → n-1
- insertPos = 0

LEFT:
- i → n-1 → 0
- insertPos = n-1
*/"Shift non-zero elements and manage positions using pointer"
*/
