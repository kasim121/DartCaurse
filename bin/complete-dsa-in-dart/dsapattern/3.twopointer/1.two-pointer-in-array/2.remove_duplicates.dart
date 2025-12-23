/*
26. Remove Duplicates from Sorted Array
--------------------------------------

QUESTION:
Given an integer array nums sorted in non-decreasing order,
remove the duplicates IN-PLACE such that each unique element appears only once.

Return the number of unique elements k.

Rules:
- The first k elements of nums must contain the unique values
- Relative order must be preserved
- Extra elements after k can be ignored

=============================================================
EDGE CASES:
-------------------------------------------------------------
1) nums = []                    → k = 0, []
2) nums = [1]                   → k = 1, [1]
3) nums = [1,1,1,1]             → k = 1, [1]
4) nums = [1,2,3,4]             → k = 4, [1,2,3,4]
5) nums = [1,1,2]               → k = 2, [1,2]
6) nums = [0,0,1,1,1,2,2,3,4]   → k = 5, [0,1,2,3,4]
=============================================================
*/

void main() {
  // ================= TEST CASES =================

  List<List<int>> testCases = [
    [],
    [1],
    [1,1,1,1],
    [1,2,3,4],
    [1,1,2],
    [0,0,1,1,1,2,2,3,4],
  ];

  for (var nums in testCases) {
    // copy array for both approaches
    List<int> bruteInput = List.from(nums);
    List<int> optimalInput = List.from(nums);

    print('\nInput: $nums');

    int kBrute = removeDuplicatesBruteForce(bruteInput);
    print('Brute Force → k = $kBrute, nums = ${bruteInput.sublist(0, kBrute)}');

    int kOptimal = removeDuplicateOptimal(optimalInput);
    print('Optimal     → k = $kOptimal, nums = ${optimalInput.sublist(0, kOptimal)}');
  }
}

// ===========================================================
// 🟨 BRUTE FORCE APPROACH
// -----------------------------------------------------------
// Idea:
// - Use extra list to store unique values
// - Copy them back to original array
//
// Time  : O(n²)  (contains check)
// Space : O(n)
// ===========================================================
int removeDuplicatesBruteForce(List<int> nums) {
  if (nums.isEmpty) return 0;

  List<int> unique = [];

  for (int num in nums) {
    if (!unique.contains(num)) {
      unique.add(num);
    }
  }

  for (int i = 0; i < unique.length; i++) {
    nums[i] = unique[i];
  }

  return unique.length;
}

// ===========================================================
// 🟩 OPTIMAL APPROACH — TWO POINTER (YOUR STYLE)
// -----------------------------------------------------------
// officer → index of last unique element
// cm      → scanning pointer
//
// Time  : O(n)
// Space : O(1)
// ===========================================================
int removeDuplicateOptimal(List<int> nums) {
  int n = nums.length;
  if (n == 0) return 0;

  int officer = 0; // last unique index
  int count = 1;   // number of unique elements
  int cm = 1;      // scanning pointer

  while (cm < n) {
    if (nums[cm] == nums[cm - 1]) {
      cm++;            // duplicate → skip
      continue;
    }

    nums[officer + 1] = nums[cm]; // place new unique
    officer++;
    count++;
    cm++;
  }

  return count;
}

/*
=============================================================
🧠 DRY RUN — Example
-------------------------------------------------------------
nums = [1,1,2]

officer = 0
cm = 1

cm=1 → nums[1] == nums[0] → skip
cm=2 → nums[2] != nums[1]
        nums[1] = 2
        officer = 1
        count = 2

return 2
Result → [1,2]
=============================================================

=============================================================
🧠 INTERVIEW ONE-LINER
-------------------------------------------------------------
"Since the array is sorted, duplicates are adjacent.
I use two pointers to overwrite duplicates in-place,
achieving O(n) time and O(1) space."
=============================================================
*/
