// ===============================================================
// 🔹 Min Size Subarray Sum (Variable Window) — Medium
// ===============================================================
//
// Smallest window whose sum >= target.
//
// Input  : [2, 3, 1, 2, 4, 3] , target = 7
// Output : 2   ([4, 3])
//
// Input  : [1, 4, 4] , target = 4
// Output : 1
// ===============================================================

void main() {
  List<int> nums = [2, 3, 1, 2, 4, 3];
  int target = 7;

  var result = minSubArrayLen(target, nums);

  print("Input  : $nums");
  print("Target : $target");
  print("Output : $result");

  var res = minLength(list, target);
  print(res);
}

int minLength(List<int> nums, int target) {
  int ans = nums.length + 1;
  for (int i = 0; i < nums.length; i++) {
    int sum = 0;
    for (int j = i; j < nums.length; j++) {
      sum = sum + nums[j];
      if (sum > target) {
        int len = j - i + 1;
        ans = ans > len ? ans : len;
      }
    }
  }
  return ans;
}
int minSubArrayLen(int target, List<int> nums) {
  int left = 0;
  int sum = 0;
  int minLen = nums.length + 1;

  for (int right = 0; right < nums.length; right++) {
    sum += nums[right];

    while (sum >= target) {
      int len = right - left + 1;
      if (len < minLen) {
        minLen = len;
      }
      sum -= nums[left];
      left++;
    }
  }

  return minLen == nums.length + 1 ? 0 : minLen;
}
