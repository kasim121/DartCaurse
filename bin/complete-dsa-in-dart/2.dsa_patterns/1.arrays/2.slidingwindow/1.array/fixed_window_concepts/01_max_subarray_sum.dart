
void main() {
  List<int> arr = [100, 200, 300, 400];
  int k = 2;
  int bruteResult = maxSubarraySumBruteForce(arr, k);
  print("Brute Force Output: $bruteResult");
  int optimalResult = minSubarrayLengthOptimal(arr, k);
  print("Optimal Output: $optimalResult");
  }
// ===============================================================
// 1. BRUTE FORCE APPROACH
// Time Complexity: O(n * k)
// Space Complexity: O(1)
// ===============================================================
int maxSubarraySumBruteForce(List<int> arr, int k) {
  int n = arr.length;
  int maxAns = arr[0];
  for (int i = 0; i <= n - k; i++) {
    int sum = 0;
    for (int j = i; j < i + k; j++) {
      sum += arr[j];
    }
    maxAns = maxAns > sum ? maxAns : sum;
  }
  return maxAns;
}
// ===============================================================
// 2. OPTIMAL APPROACH - SLIDING WINDOW
// Time Complexity: O(n)
// Space Complexity: O(1)
// ===============================================================
int minSubarrayLengthOptimal(List<int> nums, int target) {

  // Initialize variables
  int windowSum = 0;
  int left = 0;
  int minLength = nums.length + 1;

  // Traverse the array
  for (int right = 0; right < nums.length; right++) {

    // Expand the window
    windowSum += nums[right];

    // Check the condition
    while (windowSum >= target) {

      // Calculate length
      int len = right - left + 1;

      // Update minimum
      if (len < minLength) {
        minLength = len;
      }

      // Shrink the window
      windowSum -= nums[left];
      left++;
    }
  }

  // Return the answer
  return minLength == nums.length + 1 ? 0 : minLength;
}
