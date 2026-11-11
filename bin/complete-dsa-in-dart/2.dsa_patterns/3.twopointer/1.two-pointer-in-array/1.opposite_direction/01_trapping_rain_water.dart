
// ===============================================================
// FILE: trapping_rain_water.dart
// PLATFORM: LeetCode 42
// TOPIC: Arrays, Two Pointers
// DIFFICULTY: Hard
//
// APPROACH:
// 1. Brute Force (Left Max + Right Max)
// 2. Two Pointers (Optimal)
//
// Input  : [0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1]
// Output : 6
//
// Input  : [4, 2, 0, 3, 2, 5]
// Output : 9
// ===============================================================

void main() {
  List<int> height = [0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1];

  // Approach 1: Brute Force
  var bruteForceResult = trapBruteForce(height);

  // Approach 2: Two Pointers (Optimal)
  var twoPointerResult = trap(height);

  print("Input               : $height");
  print("Brute Force Output  : $bruteForceResult");
  print("Two Pointer Output  : $twoPointerResult");
}

// ===============================================================
// APPROACH 1: BRUTE FORCE
// TIME COMPLEXITY: O(n²)
// SPACE COMPLEXITY: O(1)
//
// For every index:
// 1. Find maximum height on the left.
// 2. Find maximum height on the right.
// 3. Calculate trapped water.
// ===============================================================

int trapBruteForce(List<int> height) {
  int n = height.length;
  int totalWater = 0;

  for (int i = 0; i < n; i++) {
    int leftMax = 0;
    int rightMax = 0;

    // Find left maximum (including current index).
    for (int j = 0; j <= i; j++) {
      leftMax = leftMax > height[j] ? leftMax : height[j];
    }

    // Find right maximum (including current index).
    for (int j = i; j < n; j++) {
      rightMax = rightMax > height[j] ? rightMax : height[j];
    }

    // Calculate water at current index.
    int minHeight =
        leftMax < rightMax ? leftMax : rightMax;

    totalWater += minHeight - height[i];
  }

  return totalWater;
}

// ===============================================================
// APPROACH 2: TWO POINTERS (OPTIMAL)
// TIME COMPLEXITY: O(n)
// SPACE COMPLEXITY: O(1)
//
// Move the side with the smaller current boundary inward.
// ===============================================================

int trap(List<int> height) {
  int left = 0;
  int right = height.length - 1;
  int leftMax = 0;
  int rightMax = 0;
  int water = 0;

  while (left < right) {
    if (height[left] < height[right]) {
      if (height[left] >= leftMax) {
        leftMax = height[left];
      } else {
        water += leftMax - height[left];
      }

      left++;
    } else {
      if (height[right] >= rightMax) {
        rightMax = height[right];
      } else {
        water += rightMax - height[right];
      }

      right--;
    }
  }

  return water;
}

// ===============================================================
// EXPECTED OUTPUT:
//
// Input               : [0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1]
// Brute Force Output  : 6
// Two Pointer Output  : 6
//
// Both approaches produce the same result.
// ===============================================================
