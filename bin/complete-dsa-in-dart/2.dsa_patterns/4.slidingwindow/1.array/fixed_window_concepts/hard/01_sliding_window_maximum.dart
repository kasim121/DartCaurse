// ===============================================================
// 🔹 Sliding Window Maximum (Fixed Window + Deque) — Hard
// ===============================================================
//
// Input  : [1, 3, -1, -3, 5, 3, 6, 7] , k = 3
// Output : [3, 3, 5, 5, 6, 7]
//
// Input  : [1] , k = 1
// Output : [1]
// ===============================================================

void main() {
  List<int> nums = [1, 3, -1, -3, 5, 3, 6, 7];
  int k = 3;

  var result = maxSlidingWindow(nums, k);

  print("Input  : $nums");
  print("K      : $k");
  print("Output : $result");
}

List<int> maxSlidingWindow(List<int> nums, int k) {
  List<int> result = [];
  List<int> deque = [];

  for (int i = 0; i < nums.length; i++) {
    if (deque.isNotEmpty && deque.first <= i - k) {
      deque.removeAt(0);
    }

    while (deque.isNotEmpty && nums[deque.last] <= nums[i]) {
      deque.removeLast();
    }

    deque.add(i);

    if (i >= k - 1) {
      result.add(nums[deque.first]);
    }
  }

  return result;
}
