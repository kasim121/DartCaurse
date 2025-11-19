// File: rotate_array.dart
// PATTERN: Reverse Pattern
//
// PROBLEM:
// Rotate array by K steps.

void main() {
  List<int> nums = [1, 2, 3, 4, 5];
  print("Brute Force:  ${rotateBruteForce(nums, 2)}");
  print("Optimized:    ${rotateOptimized(nums, 2)}");
}

// --------------------------------------------------------------
// BRUTE FORCE (Rotate K times)
// Time Complexity: O(n * k)
// --------------------------------------------------------------
List<int> rotateBruteForce(List<int> nums, int k) {
  k = k % nums.length;
  List<int> list = [...nums];

  for (int i = 0; i < k; i++) {
    int last = list.removeLast();
    list.insert(0, last);
  }
  return list;
}

// --------------------------------------------------------------
// OPTIMIZED (Reverse pattern)
// Time Complexity: O(n)
// --------------------------------------------------------------
List<int> rotateOptimized(List<int> nums, int k) {
  List<int> list = [...nums];
  int n = list.length;
  k = k % n;

  reverse(list, 0, n - 1);
  reverse(list, 0, k - 1);
  reverse(list, k, n - 1);

  return list;
}

void reverse(List<int> list, int left, int right) {
  while (left < right) {
    int temp = list[left];
    list[left] = list[right];
    list[right] = temp;
    left++;
    right--;
  }
}
