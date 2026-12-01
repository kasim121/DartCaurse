
void main() {
  List<int> arr = [100, 200, 300, 400];
  int k = 2;

  // ============================================================
  // 1. BRUTE FORCE APPROACH
  // ============================================================

  int bruteResult = maxSubarraySumBruteForce(arr, k);

  // Method returns 700.
  // bruteResult = 700.

  print("Brute Force Output: $bruteResult");

  // ============================================================
  // 2. OPTIMAL APPROACH - SLIDING WINDOW
  // ============================================================

  int optimalResult = maxSubarraySumOptimal(arr, k);

  // Method returns 700.
  // optimalResult = 700.

  print("Optimal Output: $optimalResult");
}

// ===============================================================
// 1. BRUTE FORCE APPROACH
// Time Complexity: O(n * k)
// Space Complexity: O(1)
// ===============================================================

int maxSubarraySumBruteForce(List<int> arr, int k) {

  int n = arr.length;
  // n = 4.

  int maxAns = arr[0];
  // arr[0] = 100.
  // Initial maxAns = 100.

  // Outer loop selects the starting index of each window.
  for (int i = 0; i <= n - k; i++) {

    // Condition: i <= 4 - 2
    // Condition: i <= 2
    // Outer loop executes for i = 0, 1, 2.

    int sum = 0;
    // Reset sum = 0 for every new window.

    // Inner loop calculates the sum of k elements.
    for (int j = i; j < i + k; j++) {

      // --------------------------------------------------------
      // ITERATION 1: i = 0
      // --------------------------------------------------------
      //
      // j = 0:
      // Condition: 0 < 0 + 2 = true.
      // Current index = 0.
      // Current element = arr[0] = 100.
      // Previous sum = 0.
      // sum = 0 + 100 = 100.
      //
      // j = 1:
      // Condition: 1 < 0 + 2 = true.
      // Current index = 1.
      // Current element = arr[1] = 200.
      // Previous sum = 100.
      // sum = 100 + 200 = 300.
      //
      // j = 2:
      // Condition: 2 < 0 + 2 = false.
      // Inner loop stops.
      //
      // Window = [100, 200].
      // Final sum = 300.

      // --------------------------------------------------------
      // ITERATION 2: i = 1
      // --------------------------------------------------------
      //
      // sum is reset to 0.
      //
      // j = 1:
      // Condition: 1 < 1 + 2 = true.
      // Current index = 1.
      // Current element = arr[1] = 200.
      // Previous sum = 0.
      // sum = 0 + 200 = 200.
      //
      // j = 2:
      // Condition: 2 < 1 + 2 = true.
      // Current index = 2.
      // Current element = arr[2] = 300.
      // Previous sum = 200.
      // sum = 200 + 300 = 500.
      //
      // j = 3:
      // Condition: 3 < 1 + 2 = false.
      // Inner loop stops.
      //
      // Window = [200, 300].
      // Final sum = 500.

      // --------------------------------------------------------
      // ITERATION 3: i = 2
      // --------------------------------------------------------
      //
      // sum is reset to 0.
      //
      // j = 2:
      // Condition: 2 < 2 + 2 = true.
      // Current index = 2.
      // Current element = arr[2] = 300.
      // Previous sum = 0.
      // sum = 0 + 300 = 300.
      //
      // j = 3:
      // Condition: 3 < 2 + 2 = true.
      // Current index = 3.
      // Current element = arr[3] = 400.
      // Previous sum = 300.
      // sum = 300 + 400 = 700.
      //
      // j = 4:
      // Condition: 4 < 2 + 2 = false.
      // Inner loop stops.
      //
      // Window = [300, 400].
      // Final sum = 700.

      sum += arr[j];
      // Adds the current array element to sum.
    }

    // Update maximum sum.

    // i = 0:
    // Previous maxAns = 100.
    // Current sum = 300.
    // 100 > 300 = false.
    // Updated maxAns = 300.
    //
    // i = 1:
    // Previous maxAns = 300.
    // Current sum = 500.
    // 300 > 500 = false.
    // Updated maxAns = 500.
    //
    // i = 2:
    // Previous maxAns = 500.
    // Current sum = 700.
    // 500 > 700 = false.
    // Updated maxAns = 700.

    maxAns = maxAns > sum ? maxAns : sum;
  }

  // Outer loop checks i = 3.
  // Condition: 3 <= 2 = false.
  // Outer loop stops.

  // Final maxAns = 700.
  // Return 700 to main().

  return maxAns;
}

// ===============================================================
// 2. OPTIMAL APPROACH - SLIDING WINDOW
// Time Complexity: O(n)
// Space Complexity: O(1)
// ===============================================================

int maxSubarraySumOptimal(List<int> nums, int k) {

  int windowSum = 0;
  // Initialize windowSum = 0.
  // Stores the sum of the current window.

  // ------------------------------------------------------------
  // STEP 1: CALCULATE INITIAL WINDOW SUM
  // ------------------------------------------------------------

  for (int i = 0; i < k; i++) {

    // ITERATION 1:
    //
    // i = 0.
    // Condition: 0 < 2 = true.
    // Current index = 0.
    // Current element = nums[0] = 100.
    // Previous windowSum = 0.
    // Calculation: 0 + 100 = 100.
    // Updated windowSum = 100.
    //
    // ITERATION 2:
    //
    // i = 1.
    // Condition: 1 < 2 = true.
    // Current index = 1.
    // Current element = nums[1] = 200.
    // Previous windowSum = 100.
    // Calculation: 100 + 200 = 300.
    // Updated windowSum = 300.
    //
    // ITERATION 3:
    //
    // i = 2.
    // Condition: 2 < 2 = false.
    // First loop stops.
    //
    // Initial window = [100, 200].
    // Initial windowSum = 300.

    windowSum += nums[i];
  }

  int maxSum = windowSum;
  // Previous windowSum = 300.
  // Initialize maxSum = 300.
  // Stores the maximum window sum found so far.

  // ------------------------------------------------------------
  // STEP 2: SLIDE THE WINDOW
  // ------------------------------------------------------------

  for (int i = k; i < nums.length; i++) {

    // ITERATION 1:
    //
    // i = 2.
    // Condition: 2 < 4 = true.
    //
    // Incoming element:
    // nums[2] = 300.
    //
    // Outgoing index:
    // i - k = 2 - 2 = 0.
    //
    // Outgoing element:
    // nums[0] = 100.
    //
    // Previous windowSum = 300.
    // Calculation: 300 + 300 - 100 = 500.
    // Updated windowSum = 500.
    //
    // Previous window = [100, 200].
    // Current window = [200, 300].
    //
    // ITERATION 2:
    //
    // i = 3.
    // Condition: 3 < 4 = true.
    //
    // Incoming element:
    // nums[3] = 400.
    //
    // Outgoing index:
    // i - k = 3 - 2 = 1.
    //
    // Outgoing element:
    // nums[1] = 200.
    //
    // Previous windowSum = 500.
    // Calculation: 500 + 400 - 200 = 700.
    // Updated windowSum = 700.
    //
    // Previous window = [200, 300].
    // Current window = [300, 400].
    //
    // ITERATION 3:
    //
    // i = 4.
    // Condition: 4 < 4 = false.
    // Second loop stops.

    windowSum += nums[i] - nums[i - k];

    // Update maximum sum.

    if (windowSum > maxSum) {

      // ITERATION 1:
      // windowSum = 500.
      // Previous maxSum = 300.
      // Condition: 500 > 300 = true.
      // if branch executes.
      // Updated maxSum = 500.
      //
      // ITERATION 2:
      // windowSum = 700.
      // Previous maxSum = 500.
      // Condition: 700 > 500 = true.
      // if branch executes.
      // Updated maxSum = 700.

      maxSum = windowSum;
    }
  }

  // Final maxSum = 700.
  // Return 700 to main().

  return maxSum;
}
