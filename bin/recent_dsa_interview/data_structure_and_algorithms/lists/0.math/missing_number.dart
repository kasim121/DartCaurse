void main() {
  // XOR operator in Dart = ^
  // It works on binary bits

  // -----------------------------------
  // BASIC XOR RULES
  // -----------------------------------

  // Same bits -> 0
  // 0 ^ 0 = 0
  // 1 ^ 1 = 0

  // Different bits -> 1
  // 0 ^ 1 = 1
  // 1 ^ 0 = 1

  // -----------------------------------
  // Example:
  // 5 ^ 3
  // -----------------------------------

  // 5 in binary = 101
  // 3 in binary = 011

  //   101
  // ^ 011
  // -----
  //   110

  // 110 in decimal = 6

  int ans1 = 5 ^ 3;

  // ans1 = 6

  // -----------------------------------
  // PROPERTY 1
  // Same number XOR same number = 0
  // -----------------------------------

  int ans2 = 5 ^ 5;

  // 101
  // 101
  // ---
  // 000

  // ans2 = 0

  // -----------------------------------
  // PROPERTY 2
  // Any number XOR 0 = same number
  // -----------------------------------

  int ans3 = 7 ^ 0;

  // 111
  // 000
  // ---
  // 111

  // ans3 = 7

  // -----------------------------------
  // PROPERTY 3
  // XOR removes duplicates
  // -----------------------------------

  int ans4 = 1 ^ 2 ^ 3 ^ 2 ^ 1;

  // Rearranged:

  // (1 ^ 1) ^ (2 ^ 2) ^ 3

  // 1 ^ 1 = 0
  // 2 ^ 2 = 0

  // 0 ^ 0 ^ 3

  // ans4 = 3

  // -----------------------------------
  // WHY XOR WORKS IN MISSING NUMBER
  // -----------------------------------

  // Expected numbers:
  // 1 2 3 4 5

  // Given array:
  // 1 2 4 5

  int xor1 = 1 ^ 2 ^ 3 ^ 4 ^ 5;

  // xor1 = XOR of all expected numbers

  int xor2 = 1 ^ 2 ^ 4 ^ 5;

  // xor2 = XOR of array elements

  int missing = xor1 ^ xor2;

  // (1 ^ 2 ^ 3 ^ 4 ^ 5)
  // ^
  // (1 ^ 2 ^ 4 ^ 5)

  // Same numbers cancel each other

  // 1 ^ 1 = 0
  // 2 ^ 2 = 0
  // 4 ^ 4 = 0
  // 5 ^ 5 = 0

  // Only left:
  // 3

  // missing = 3

  // -----------------------------------
  // IMPORTANT POINT
  // -----------------------------------

  // XOR keeps only the unique number
  // and removes duplicate pairs
  
  List<int> arr = [1, 2, 3, 5]; // missing = 4

  print(missingNoBrute(arr));    // 4
  print(missingNoBetter(arr));   // 4
  print(missingNoOptimal(arr));  // 4
}

/////////////////////////
// 🔴 BRUTE (Hashing)
/////////////////////////
/*
Time Complexity: O(n)
- toSet() → O(n)
- Loop 1..n → O(n)

Space Complexity: O(n) ❌
- Extra Set used

Why Brute?
- Uses extra memory
- Not space-efficient
*/
int missingNoBrute(List<int> arr) {
  int n = arr.length + 1;

  Set<int> set = arr.toSet();

  for (int i = 1; i <= n; i++) {
    if (!set.contains(i)) {
      return i;
    }
  }

  return -1;
}

/////////////////////////
// 🟡 BETTER (Sum)
/////////////////////////
/*
Time Complexity: O(n)
- Loop to calculate array sum

Space Complexity: O(1) ✅
- No extra data structure

Why Better?
- Removes extra space
- Uses math formula
*/
int missingNoBetter(List<int> arr) {
  int n = arr.length + 1;

  int totalSum = n * (n + 1) ~/ 2;

  int arrSum = 0;
  for (var num in arr) {
    arrSum += num;
  }

  return totalSum - arrSum;
}

/////////////////////////
// 🟢 OPTIMAL (XOR)
/////////////////////////
/*
Time Complexity: O(n)
- Loop for 1..n → O(n)
- Loop for array → O(n)

Space Complexity: O(1) ✅

Why Optimal?
- No extra space
- Avoids overflow (important in other languages)
- Bitwise operation is safest
*/
int missingNoOptimal(List<int> arr) {
  int n = arr.length + 1;

  int xor1 = 0;
  int xor2 = 0;

  for (int i = 1; i <= n; i++) {
    xor1 ^= i;
  }

  for (int num in arr) {
    xor2 ^= num;
  }

  return xor1 ^ xor2;
}
