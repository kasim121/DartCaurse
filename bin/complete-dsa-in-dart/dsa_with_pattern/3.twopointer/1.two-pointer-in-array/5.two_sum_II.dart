// ===========================================================
// 🔹 TWO SUM II — SORTED ARRAY (SINGLE FILE + DRY RUN)
// ===========================================================
//
// Problem:
// Given a sorted array of integers, find two numbers such that
// they add up to a specific target number.
// Return their indices (1-based indexing).
//
// ===========================================================
//
// 🧪 INPUTS
// -----------------------------------------------------------
// Case 1:
//   numbers = [2, 7, 11, 15]
//   target  = 9
//
// Case 2:
//   numbers = [1, 3, 4, 6, 10]
//   target  = 7
//
// 🧾 OUTPUTS
// -----------------------------------------------------------
// Case 1 → [1, 2]
// Case 2 → [2, 4]
//
// ===========================================================

void main() {
  // ======================= CASE 1 =======================
  List<int> numbers1 = [2, 7, 11, 15];
  int target1 = 9;

  print('--- CASE 1 ---');
  print('Input  : $numbers1, target = $target1');
  print('Brute Force Output : ${twoSumBruteForce(numbers1, target1)}');
  print('Two Pointer Output : ${twoSumTwoPointer(numbers1, target1)}');

  // ======================= CASE 2 =======================
  List<int> numbers2 = [1, 3, 4, 6, 10];
  int target2 = 7;

  print('\n--- CASE 2 ---');
  print('Input  : $numbers2, target = $target2');
  print('Brute Force Output : ${twoSumBruteForce(numbers2, target2)}');
  print('Two Pointer Output : ${twoSumTwoPointer(numbers2, target2)}');
}

// ===========================================================
// 🟨 BRUTE FORCE SOLUTION
// -----------------------------------------------------------
// Input  : Sorted (or unsorted) array
// Output : 1-based indices
// Time   : O(n²)
// Space  : O(1)
//
// DRY RUN — CASE 1
// numbers = [2, 7, 11, 15], target = 9
//
// i=0, j=1 → 2+7 = 9 ✅
// return [1, 2]
//
// DRY RUN — CASE 2
// numbers = [1, 3, 4, 6, 10], target = 7
//
// i=0, j=1 → 1+3 = 4 ❌
// i=0, j=2 → 1+4 = 5 ❌
// i=0, j=3 → 1+6 = 7 ✅
// return [1, 4]
//
// ===========================================================
List<int> twoSumBruteForce(List<int> numbers, int target) {
  for (int i = 0; i < numbers.length; i++) {
    for (int j = i + 1; j < numbers.length; j++) {
      if (numbers[i] + numbers[j] == target) {
        return [i + 1, j + 1]; // 1-based indexing
      }
    }
  }
  return [];
}

// ===========================================================
// 🟩 TWO POINTER SOLUTION (OPTIMAL)
// -----------------------------------------------------------
// Input  : Sorted array ONLY
// Output : 1-based indices
// Time   : O(n)
// Space  : O(1)
//
// DRY RUN — CASE 1
// numbers = [2, 7, 11, 15], target = 9
//
// left=0(2), right=3(15) → sum=17 > 9 → right--
// left=0(2), right=2(11) → sum=13 > 9 → right--
// left=0(2), right=1(7)  → sum=9  ✅
// return [1, 2]
//
// DRY RUN — CASE 2
// numbers = [1, 3, 4, 6, 10], target = 7
//
// left=0(1), right=4(10) → sum=11 > 7 → right--
// left=0(1), right=3(6)  → sum=7  ❌ move further for unique solution
// left=1(3), right=3(6)  → sum=9  > 7 → right--
// left=1(3), right=2(4)  → sum=7  ✅
// return [2, 4]
//
// ===========================================================
List<int> twoSumTwoPointer(List<int> numbers, int target) {
  int left = 0;
  int right = numbers.length - 1;

  while (left < right) {
    int sum = numbers[left] + numbers[right];

    if (sum == target) {
      return [left + 1, right + 1]; // 1-based indexing
    } else if (sum < target) {
      left++;   // need bigger sum
    } else {
      right--;  // need smaller sum
    }
  }
  return [];
}
