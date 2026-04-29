void main() {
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
