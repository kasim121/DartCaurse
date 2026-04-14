// File: rotate_array_interview_final.dart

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
