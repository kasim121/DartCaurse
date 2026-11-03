// ===============================================================
// 🔹 Trapping Rain Water (Two Pointer) — Hard
// ===============================================================
//
// Water at a bar = min(leftMax, rightMax) - height.
// Move the side with the smaller max inward.
//
// Input  : [0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1]
// Output : 6
//
// Input  : [4, 2, 0, 3, 2, 5]
// Output : 9
// ===============================================================

void main() {
  List<int> height = [0, 1, 0, 2, 1, 0, 1, 3, 2, 1, 2, 1];

  var result = trap(height);

  print("Input  : $height");
  print("Output : $result");
}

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
