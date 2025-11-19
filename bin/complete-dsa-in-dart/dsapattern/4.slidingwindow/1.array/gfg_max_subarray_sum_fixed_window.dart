import 'dart:math';

/// ===============================================================
/// 🧩 FIXED-SIZE SLIDING WINDOW — Maximum Subarray Sum of Size k
/// ===============================================================
///
/// Given an array and integer `k`, find the **maximum sum**
/// of any contiguous subarray of size `k`.
///
/// 🧠 Core Sliding Window Concept
/// 🕒 Time: O(n)
/// 💾 Space: O(1)
///
/// Example:
///   Input  → [100, 200, 300, 400], k = 2
///   Output → 700 (from subarray [300, 400])
/// ===============================================================

/// ----------------------------------------------------------------
/// 🧩 METHOD 1: POINTER APPROACH — Using `low` and `high`
/// ----------------------------------------------------------------
/// ✅ Intuitive and clear
/// ✅ Best for understanding “window movement”
/// ✅ Excellent visualization for learning
/// ----------------------------------------------------------------
int maxSubarraySumWithPointers(List<int> arr, int k) {
  int n = arr.length;
  if (n < k) return 0;

  int low = 0;
  int high = k - 1;
  int sum = 0;
  int res = 0;

  // Step 1️⃣: Calculate sum of the first window
  for (int i = low; i <= high; i++) {
    sum += arr[i];
    // Example: [100,200,300,400], k=2
    // i=0 → sum=100
    // i=1 → sum=300
  }

  res = sum; // res = 300

  // Step 2️⃣: Slide window
  while (high < n - 1) {
    high++; // move right end
    sum = sum + arr[high] - arr[low]; // add new, remove old
    low++; // move left end

    // Example trace:
    // 1️⃣ sum = 300 + 300 - 100 = 500
    // 2️⃣ sum = 500 + 400 - 200 = 700 ✅
    res = max(res, sum);
  }

  // Step 3️⃣: Return final result
  return res; // ✅ 700
}

/// ----------------------------------------------------------------
/// 🧩 METHOD 2: CLASSIC — Initialize maxSum = -1 << 31
/// ----------------------------------------------------------------
/// ✅ Handles negative numbers safely
/// ✅ Standard coding interview version
/// ----------------------------------------------------------------
int maxSubarraySumClassic(List<int> arr, int k) {
  int n = arr.length;
  if (n < k) return 0;

  int windowSum = 0;
  int maxSum = -1 << 31; // equivalent to Integer.MIN_VALUE

  // Step 1️⃣: Compute first 'k' elements
  for (int i = 0; i < k; i++) {
    windowSum += arr[i];
  }

  // Step 2️⃣: Initialize max
  maxSum = windowSum;

  // Step 3️⃣: Slide the window
  for (int i = k; i < n; i++) {
    windowSum = windowSum + arr[i] - arr[i - k];
    maxSum = max(maxSum, windowSum);
  }

  return maxSum; // ✅ 700 for [100,200,300,400], k=2
}

/// ----------------------------------------------------------------
/// 🧩 METHOD 3: ASSIGN ZERO — Initialize maxSum = 0
/// ----------------------------------------------------------------
/// ❌ Fails for all-negative arrays
/// ✅ Works fine for positives
/// ----------------------------------------------------------------
int maxSubarraySumAssignZero(List<int> arr, int k) {
  int n = arr.length;
  if (n < k) return 0;

  int windowSum = 0;
  int maxSum = 0; // ❌ wrong for negatives

  // Step 1️⃣: Sum first window
  for (int i = 0; i < k; i++) {
    windowSum += arr[i];
  }

  // Step 2️⃣: Compare with 0
  maxSum = max(maxSum, windowSum);

  // Step 3️⃣: Slide window
  for (int i = k; i < n; i++) {
    windowSum = windowSum + arr[i] - arr[i - k];
    maxSum = max(maxSum, windowSum);
  }

  return maxSum; // ✅ correct for positives
}

/// ----------------------------------------------------------------
/// 🧩 METHOD 4: MODERN — Initialize maxSum = windowSum
/// ----------------------------------------------------------------
/// ✅ Cleanest and most reliable
/// ✅ Handles negatives safely
/// ✅ **Recommended for interviews**
/// ----------------------------------------------------------------
int maxSubarraySumAssignWindow(List<int> arr, int k) {
  int n = arr.length;
  if (n < k) return 0;

  int windowSum = 0;

  // Step 1️⃣: Compute first window
  for (int i = 0; i < k; i++) {
    windowSum += arr[i];
  }

  // Step 2️⃣: Initialize maxSum
  int maxSum = windowSum;

  // Step 3️⃣: Slide window
  for (int i = k; i < n; i++) {
    windowSum = windowSum + arr[i] - arr[i - k];
    maxSum = max(maxSum, windowSum);
  }

  return maxSum; // ✅ works for all inputs
}

/// ----------------------------------------------------------------
/// 🧪 MAIN — Compare All Implementations
/// ----------------------------------------------------------------
void main() {
  List<int> positiveArr = [100, 200, 300, 400];
  List<int> negativeArr = [-5, -2, -7, -3];
  int k = 2;

  // ✅ Positive Array Test
  int pointerPos = maxSubarraySumWithPointers(positiveArr, k);
  int classicPos = maxSubarraySumClassic(positiveArr, k);
  int zeroPos = maxSubarraySumAssignZero(positiveArr, k);
  int modernPos = maxSubarraySumAssignWindow(positiveArr, k);

  // ✅ Negative Array Test
  int pointerNeg = maxSubarraySumWithPointers(negativeArr, k);
  int classicNeg = maxSubarraySumClassic(negativeArr, k);
  int zeroNeg = maxSubarraySumAssignZero(negativeArr, k);
  int modernNeg = maxSubarraySumAssignWindow(negativeArr, k);

  print("🟩 POSITIVE ARRAY: $positiveArr (k=$k)");
  print("Pointer → $pointerPos | Classic → $classicPos | Zero → $zeroPos | Modern → $modernPos\n");

  print("🟥 NEGATIVE ARRAY: $negativeArr (k=$k)");
  print("Pointer → $pointerNeg | Classic → $classicNeg | Zero → $zeroNeg | Modern → $modernNeg\n");
}

/// ===============================================================
/// 📊 COMPLEXITY ANALYSIS — ALL METHODS
/// ---------------------------------------------------------------
/// 🕒 Time Complexity: O(n)
///    - Each element is added and removed exactly once per window.
/// 💾 Space Complexity: O(1)
///    - Uses constant variables: `sum`, `windowSum`, `maxSum`.
/// ===============================================================

/// ===============================================================
/// ✅ VISUAL WALKTHROUGH — (Example: [100,200,300,400], k=2)
/// ===============================================================
///
/// Array: [100] [200] [300] [400]
/// Index:   0     1     2     3
///
/// Step-by-Step Simulation (Pointer Approach)
///
/// Variables tracked: low, high, sum, res
///
/// ┌────────┬────────┬────────┬────────────┬────────────┐
/// │ Window │  low   │  high  │   sum      │    res     │
/// ├────────┼────────┼────────┼────────────┼────────────┤
/// │ [100,200]     │   0    │   1    │   300     │   300     │
/// │ Slide →        │   1    │   2    │   500     │   500     │
/// │ Slide →        │   2    │   3    │   700 ✅  │   700 ✅  │
/// └────────┴────────┴────────┴────────────┴────────────┘
///
/// 💬 Visualization of Window Movement:
///
///   Array: [100] [200] [300] [400]
///
///   Step 1️⃣ → Window = [100,200]
///              sum = 300, res = 300
///
///   Step 2️⃣ → Slide window right → [200,300]
///              sum = 500, res = 500
///
///   Step 3️⃣ → Slide window right → [300,400]
///              sum = 700 ✅ max
///
/// ✅ Final Output = 700
/// ✅ Maximum sum subarray = [300,400]
/// ===============================================================
