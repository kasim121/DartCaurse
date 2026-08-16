// ===============================================================
// 🔹 Container With Most Water (Two Pointer) — Medium
// ===============================================================
//
// Move the smaller height inward to try a bigger area.
//
// Input  : [1, 8, 6, 2, 5, 4, 8, 3, 7]
// Output : 49
//
// Input  : [1, 1]
// Output : 1
// ===============================================================

void main() {
  List<int> height = [1, 8, 6, 2, 5, 4, 8, 3, 7];

  var result = maxArea(height);

  print("Input  : $height");
  print("Output : $result");
}

int maxArea(List<int> height) {
  int left = 0;
  int right = height.length - 1;
  int maxWater = 0;

  while (left < right) {
    int width = right - left;
    int minHeight = height[left] < height[right] ? height[left] : height[right];
    int area = width * minHeight;

    if (area > maxWater) {
      maxWater = area;
    }

    if (height[left] < height[right]) {
      left++;
    } else {
      right--;
    }
  }

  return maxWater;
}
