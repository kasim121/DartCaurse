void main() {
  List<int> nums = [-1, 2, 1, -4];
  int target = 1;

  int result = threeSumClosest(nums, target);

  print("Input: $nums");
  print("Target: $target");
  print("Closest Sum: $result");
}

int threeSumClosest(List<int> nums, int target) {
  nums.sort(); // Step 1: Sort array
  int closestSum = nums[0] + nums[1] + nums[2]; // Step 2: Initial sum

  // Step 3: Iterate each number
  for (int i = 0; i < nums.length - 2; i++) {
    int left = i + 1;
    int right = nums.length - 1;

    // Step 4: Two-pointer search
    while (left < right) {
      int sum = nums[i] + nums[left] + nums[right];

      // Step 5: Update closest sum
      if ((sum - target).abs() < (closestSum - target).abs()) {
        closestSum = sum;
      }

      // Step 6: Move pointers based on sum
      if (sum < target) {
        left++; // need bigger sum
      } else if (sum > target) {
        right--; // need smaller sum
      } else {
        // Step 7: Exact match
        return sum;
      }
    }
  }

  return closestSum;
}
