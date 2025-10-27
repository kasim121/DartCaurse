// ===========================================================
// 🟨 BRUTE FORCE SOLUTION — TWO SUM II (Sorted Array)
// -----------------------------------------------------------
// ⏱️ Time Complexity: O(n²)
// 💾 Space Complexity: O(1)
// Works for any array (sorted or unsorted), but slow for large n.
// ===========================================================

void main() {
  List<int> numbers = [2, 7, 11, 15];
  int target = 9;

  print('🟨 Brute Force Solution: ${twoSumBruteForce(numbers, target)}');
  print('🟩 Two Pointer Solution: ${twoSumTwoPointer(numbers, target)}');
}

// 🟨 BRUTE FORCE — O(n²)
List<int> twoSumBruteForce(List<int> numbers, int target) {
  for (int i = 0; i < numbers.length; i++) {
    for (int j = i + 1; j < numbers.length; j++) {
      if (numbers[i] + numbers[j] == target) {
        return [i + 1, j + 1]; // 1-based indices
      }
    }
  }
  return [];
}

// ===========================================================
// 🟩 OPTIMIZED SOLUTION — TWO POINTER (Best Approach)
// -----------------------------------------------------------
// ⚡ Works because array is sorted in non-decreasing order.
// ⏱️ Time Complexity: O(n)
// 💾 Space Complexity: O(1)
// ===========================================================
List<int> twoSumTwoPointer(List<int> numbers, int target) {
  int left = 0;
  int right = numbers.length - 1;

  while (left < right) {
    int sum = numbers[left] + numbers[right];

    if (sum == target) {
      return [left + 1, right + 1]; // 1-based indices
    } else if (sum < target) {
      left++; // Move left forward for larger sum
    } else {
      right--; // Move right backward for smaller sum
    }
  }

  return [];
} 
